#!/usr/bin/env python3
"""Run the app's test files in a few bundles so flutter test compiles less.

flutter test compiles every test file into its own program, and most test
files pull in a large part of the app, so compiling is most of a test run.
A bundle imports several test files and runs each one's main() in a group
named after the file, so the app is compiled once per bundle rather than once
per file. flutter test still runs the bundles in parallel.

A bundle's files share one process. The bundle puts back what files commonly
leave behind (see PRELUDE), but a file can still depend on a static another
file set first. The test binding can't be put back, so files that set
it up and files that don't go in separate bundles, and a file that uses the
binding without setting it up fails as it would on its own. So a bundled file
that fails, or never gets to its own tearDownAll because its bundle didn't
load or stopped part way, runs again on its own, and that run's result is the
one that counts.

A file isn't bundled when needs_own_process in changed_lines_coverage.py says
so (it bundles the coverage run the same way), which includes a file with a
line starting "// Needs its own test process", or when it was added or changed
since the --alone-since ref, as CI does for a pull request's test files, so a
new file can't pass only because of another's state.

    scripts/ci/bundle_tests.py                      every test file under test/
    scripts/ci/bundle_tests.py test/ui/a_test.dart  just these files

With --json DIR NAME, as CI runs it, flutter test's reports go to
DIR/NAME.jsonl (the bundled run, without the files that ran again),
DIR/NAME-solo.jsonl (the files that are never bundled) and DIR/NAME-own.jsonl
(the files that ran again) instead of the console, and the files that ran
again are named in a CI warning.

Exits 0 when every test passed, in a bundle or on its own.
"""

import argparse
import glob
import json
import os
import re
import shutil
import signal
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from changed_lines_coverage import needs_own_process  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
BUNDLES_DIR = 'test/_bundles'
# A file that starts a local server and never sets up the test binding itself
# (see _withoutTestHttp).
LOCAL_SERVER = re.compile(r'HttpServer\.bind|shelf_io|\bio\.serve\(')
BINDING = re.compile(r'\btestWidgets\b|Binding\.ensureInitialized\(')
COMPLETE = ' (tearDownAll)'


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--alone-since', metavar='REF',
                        help='run the test files added or changed since REF, committed or not, '
                             'on their own')
    parser.add_argument('--json', nargs=2, metavar=('DIR', 'NAME'),
                        help='write the JSON reports to DIR/NAME*.jsonl, as CI does')
    parser.add_argument('files', nargs='*', help='test files (default: every one under test/)')
    args = parser.parse_args()
    for f in args.files:
        if not os.path.isfile(f):
            parser.error(f'No such file: {f}')
    files = [os.path.relpath(os.path.abspath(f), ROOT).replace(os.sep, '/') for f in args.files]
    reports = os.path.abspath(args.json[0]) if args.json else None
    os.chdir(ROOT)
    if not files:
        found = (p.replace(os.sep, '/') for p in glob.glob('test/**/*_test.dart', recursive=True))
        files = [f for f in found if not f.startswith(BUNDLES_DIR + '/')]
    alone = set()
    if args.alone_since:
        for cmd in (['git', 'diff', '-z', '--name-only', '--diff-filter=AMR', args.alone_since],
                    ['git', 'ls-files', '-z', '--others', '--exclude-standard']):
            out = subprocess.check_output(cmd + ['--', 'test/*_test.dart'])
            alone.update(os.fsdecode(f) for f in out.split(b'\0') if f)

    # A folder of this run's own, so runs at the same time in one checkout
    # don't remove each other's bundles.
    os.makedirs(BUNDLES_DIR, exist_ok=True)
    work = tempfile.mkdtemp(prefix='run.', dir=BUNDLES_DIR).replace(os.sep, '/')
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(143))
    try:
        sys.exit(run(files, alone, work, reports, args.json[1] if args.json else 'tests'))
    finally:
        shutil.rmtree(work, ignore_errors=True)


def run(files, alone, work, reports, name):
    bundles, solo = write(files, alone, work)
    quiet = reports is not None
    reports = reports or work
    report = f'{reports}/{name}.jsonl'
    status = 0
    code = flutter(list(bundles), report, quiet) if bundles else 0
    if solo and flutter(solo, f'{reports}/{name}-solo.jsonl', quiet):
        status = 1
    if not bundles:
        return status
    tests = read_run(report)
    again = failed_files(tests, bundles)
    if again:
        listed = sorted(again)
        if quiet:
            print(f'::warning title=Ran again on their own::{len(listed)} test file(s) failed '
                  f'in a bundle: {" ".join(listed)}', flush=True)
        else:
            print(f'{len(listed)} test file(s) failed in a bundle, running them again on their own:',
                  *(f'  {f}' for f in listed), sep='\n', file=sys.stderr)
        if flutter(listed, f'{reports}/{name}-own.jsonl', quiet):
            status = 1
    return settle(report, tests, code, again, bundles) or status


def flutter(files, report, quiet):
    """Returns flutter test's exit code. The report is created first, so a run
    that dies before reporting still leaves one."""
    cmd = ['flutter', 'test', *files]
    with open(report, 'w', encoding='utf-8') as out:
        if quiet:
            return subprocess.run(cmd + ['--reporter', 'json'], stdout=out).returncode
    return subprocess.run(cmd + ['--file-reporter', f'json:{report}']).returncode


def write(files, alone, work):
    """Writes the bundles into work. Returns {bundle: its test files} and the
    files that run on their own."""
    files = sorted(set(files))
    for f in files:
        if not (f.startswith('test/') and f.endswith('_test.dart')):
            sys.exit(f'Not a test file under test/: {f}')
        if f.startswith(BUNDLES_DIR + '/'):
            sys.exit(f'Refusing to bundle a bundle: {f}')

    texts = {f: open(f, encoding='utf-8').read() for f in files}
    solo = [f for f in files if f in alone or needs_own_process(texts[f])]
    bundled = [f for f in files if f not in solo]
    binding = [f for f in bundled if BINDING.search(texts[f])]
    plain = [f for f in bundled if f not in binding]

    bundles = {}
    # Splits the bundles between plain and widget files by file count, with at
    # least one for each kind there is.
    count = max(1, min(os.cpu_count() or 1, len(bundled)))
    plain_count = min(len(plain), max(1, round(count * len(plain) / len(bundled)))) if plain else 0
    if binding and count > 1:
        plain_count = min(plain_count, count - 1)
    for kind, group_files, n_groups in (('plain', plain, plain_count),
                                        ('widgets', binding, max(1, count - plain_count))):
        for n in range(n_groups if group_files else 0):
            # Every n_groups-th file, so each bundle gets a mix of folders
            # rather than one bundle getting all of a slow folder.
            group = group_files[n::n_groups]
            path = f'{work}/{kind}_{n}_test.dart'
            with open(path, 'w', encoding='utf-8') as out:
                out.write(render(group, texts, work))
            bundles[path] = group
    return bundles, solo


def render(group, texts, work):
    lines = [
        '// Written by scripts/ci/bundle_tests.py. Not committed.',
        "import 'dart:io';",
        '',
        "import 'package:flutter/foundation.dart';",
        "import 'package:flutter/scheduler.dart';",
        "import 'package:flutter_test/flutter_test.dart';",
        "import 'package:get_it/get_it.dart';",
        "import 'package:moonfin/util/platform_detection.dart';",
        "import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';",
        "import 'package:shared_preferences/shared_preferences.dart';",
        "import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';",
        '',
    ]
    for i, f in enumerate(group):
        lines.append(f"import '{os.path.relpath(f, work)}' as t{i};")
    lines += [PRELUDE, 'void main() {', '  _keepDefaults();']
    for i, f in enumerate(group):
        lines += [
            f"  group('{f}', () {{",
            # Declared first so it runs last, after the file's own
            # tearDownAll, which may still use what it set up.
            '    tearDownAll(_afterFile);',
            '    setUpAll(_beforeFile);',
        ]
        if LOCAL_SERVER.search(texts[f]) and not BINDING.search(texts[f]):
            lines.append('    setUpAll(_withoutTestHttp);')
        lines += [f'    t{i}.main();', '  });']
    lines.append('}')
    return '\n'.join(lines) + '\n'


# What a file leaves in process-wide state, put back after it the way a
# fresh process would have it.
PRELUDE = '''
late final PathProviderPlatform _pathProvider;
late final SharedPreferencesStorePlatform _prefsStore;
HttpOverrides? _httpOverrides;

void _keepDefaults() {
  _pathProvider = PathProviderPlatform.instance;
  _prefsStore = SharedPreferencesStorePlatform.instance;
}

void _beforeFile() {
  _httpOverrides = HttpOverrides.current;
}

/// The first testWidgets sets up the test binding for the whole process, and
/// the binding answers every HttpClient request with a 400. A file that
/// starts a local server and never sets up the binding had real HTTP on its
/// own.
void _withoutTestHttp() {
  HttpOverrides.global = null;
}

Future<void> _afterFile() async {
  // A post-frame callback the file scheduled would otherwise run in the next
  // file's first frame, after the services it reads are gone.
  if (BindingBase.debugBindingType() != null &&
      SchedulerBinding.instance.schedulerPhase == SchedulerPhase.idle) {
    SchedulerBinding.instance
      ..handleBeginFrame(null)
      ..handleDrawFrame();
  }
  await GetIt.instance.reset();
  // The layout statics most tests set, back to how the app starts.
  PlatformDetection.setTvMode(false);
  PlatformDetection.setSupportsTouchLayout(true);
  PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
  SharedPreferences.resetStatic();
  SharedPreferencesStorePlatform.instance = _prefsStore;
  PathProviderPlatform.instance = _pathProvider;
  // Cleared by _withoutTestHttp or by the file itself. The next file would
  // otherwise make real requests where the binding answers them.
  if (HttpOverrides.current == null && _httpOverrides != null) {
    HttpOverrides.global = _httpOverrides;
  }
}
'''


def read_run(jsonl):
    """Each test of the run by id, as [name, suite path, outcome], the outcome
    being 'success', 'failure' or 'unfinished'."""
    suites, tests = {}, {}
    for line in open(jsonl, encoding='utf-8', errors='replace'):
        if not line.startswith('{'):
            continue
        try:
            event = json.loads(line)
        except ValueError:
            continue
        kind = event.get('type')
        if kind == 'suite':
            suites[event['suite']['id']] = (event['suite'].get('path') or '').replace(os.sep, '/')
        elif kind == 'testStart':
            test = event['test']
            tests[test['id']] = [test.get('name', ''), suites.get(test.get('suiteID'), ''),
                                 'unfinished']
        elif kind == 'testDone' and event.get('testID') in tests:
            entry = tests[event['testID']]
            if entry[2] != 'failure':
                entry[2] = 'success' if event.get('result') == 'success' else 'failure'
        elif kind == 'error' and event.get('testID') in tests:
            # A test can fail after it reported success, from a timer or its
            # teardown.
            tests[event['testID']][2] = 'failure'
    return tests


def owners(name, suite, bundles):
    """The test files a test belongs to: its own file in a bundle, all of the
    bundle's files for the bundle's loading test, or None outside bundles."""
    bundle = next((b for b in bundles if suite.endswith('/' + b) or suite == b), None)
    if bundle is None:
        return None
    first = name.split(' ', 1)[0]
    return {first} if first in bundles[bundle] else set(bundles[bundle])


def failed_files(tests, bundles):
    """The bundled files to run again: a file with a failing test, and a file
    that never got to its own tearDownAll, because its bundle didn't load or
    stopped before or during it."""
    again, complete = set(), set()
    for name, suite, outcome in tests.values():
        files = owners(name, suite, bundles)
        if files is None:
            continue
        if outcome != 'success':
            again.update(files)
        elif name.endswith(COMPLETE) and name[:-len(COMPLETE)] in files:
            complete.add(name[:-len(COMPLETE)])
    for files in bundles.values():
        again.update(f for f in files if f not in complete)
    return again


def settle(report, tests, exit_code, again, bundles):
    """Drops the results of the files that ran again from the bundled run's
    report, so a summary of the run counts their own run instead. Returns 1
    when a failure is left."""
    drop = {tid for tid, (name, suite, _) in tests.items()
            if (files := owners(name, suite, bundles)) is not None and files <= again}
    kept = []
    for line in open(report, encoding='utf-8', errors='replace'):
        if line.startswith('{'):
            try:
                event = json.loads(line)
            except ValueError:
                event = {}
            if event.get('testID', (event.get('test') or {}).get('id')) in drop:
                continue
        kept.append(line)
    with open(report, 'w', encoding='utf-8') as out:
        out.writelines(kept)

    left = [name for tid, (name, _, outcome) in tests.items()
            if tid not in drop and outcome != 'success']
    for name in left:
        print(f'Still failing: {name}', file=sys.stderr)
    # Every failing test or unfinished file in a bundle runs again, so a
    # failing exit code is explained when something ran again. Otherwise (a
    # crash before any event, say) it still fails.
    return 1 if left or (exit_code and not again) else 0


if __name__ == '__main__':
    main()
