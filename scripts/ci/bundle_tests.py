#!/usr/bin/env python3
"""Run the app's test files in a few bundles so flutter test compiles less.

flutter test compiles every test file into its own program, and most test
files pull in a large part of the app, so compiling is most of a test run.
A bundle imports several test files and runs each one's main() in a group
named after the file, so the app is compiled once per bundle rather than once
per file. flutter test still runs the bundles in parallel.

Each file used to have a process to itself. A bundle puts back what files
commonly leave behind (see PRELUDE), but a file can still depend on a static
another file set first. The test binding can't be put back, so files that set
it up and files that don't go in separate bundles, and a file that uses the
binding without setting it up fails as it would on its own. So a bundled file that fails runs again on its own,
and that run's result is the one that counts:

    mapfile -t paths < <(python3 scripts/ci/bundle_tests.py write test/a_test.dart ...)
    flutter test "${paths[@]}" --reporter json > out.jsonl; rc=$?
    flutter test $(cat test/_bundles/solo.txt)                  # when any
    mapfile -t again < <(python3 scripts/ci/bundle_tests.py failed out.jsonl)
    flutter test "${again[@]}" --reporter json > own.jsonl     # when any
    python3 scripts/ci/bundle_tests.py settle out.jsonl "$rc" "${again[@]}"

write puts the bundles in test/_bundles/ (ignored by git), or in the folder
under it that --dir names, and prints their paths. The files that aren't
bundled are listed in solo.txt there,
for a flutter test of their own. A file isn't bundled when needs_own_process in
changed_lines_coverage.py says so (it bundles the coverage run the same way),
which includes a file with a line starting "// Needs its own test process",
or when it is given with --alone, as CI does for the files a pull request
adds or changes, so a new file can't pass only because of another's state.

failed prints the bundled files to run again: a file with a failing test,
and a file that never got to its own tearDownAll, because its bundle didn't
load or stopped before or during it.

settle drops those files' results from the bundled run's JSON, so a summary
of the run counts their own run instead, and exits 1 when a failure is left.
"""

import argparse
import json
import os
import re
import shutil
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from changed_lines_coverage import needs_own_process  # noqa: E402

BUNDLES_DIR = 'test/_bundles'
OUT_DIR = BUNDLES_DIR
# A file that starts a local server and never sets up the test binding itself
# (see _withoutTestHttp).
LOCAL_SERVER = re.compile(r'HttpServer\.bind|shelf_io|\bio\.serve\(')
BINDING = re.compile(r'\btestWidgets\b|Binding\.ensureInitialized\(')
COMPLETE = ' (tearDownAll)'


def main():
    global OUT_DIR
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--dir', default=BUNDLES_DIR,
                        help=f'where the bundles go, {BUNDLES_DIR} or a folder in it, '
                             'so runs at the same time keep apart')
    sub = parser.add_subparsers(dest='command', required=True)
    w = sub.add_parser('write', help='write the bundles and print what to run')
    w.add_argument('--bundles', type=int, default=os.cpu_count() or 1,
                   help='how many bundles to write (default: the CPU count)')
    w.add_argument('--alone', action='append', default=[], metavar='FILE',
                   help='a test file to run on its own rather than in a bundle')
    w.add_argument('files', nargs='+', help='test files, relative to the repo root')
    f = sub.add_parser('failed', help='print the bundled files to run again')
    f.add_argument('jsonl', help="the bundled run's flutter test --reporter json output")
    s = sub.add_parser('settle', help="drop the rerun files' results and gate the rest")
    s.add_argument('jsonl')
    s.add_argument('exit_code', type=int, help="the bundled run's exit code")
    s.add_argument('files', nargs='*', help='the files that ran again on their own')
    args = parser.parse_args()
    OUT_DIR = os.path.normpath(args.dir).replace(os.sep, '/')
    if OUT_DIR != BUNDLES_DIR and not OUT_DIR.startswith(BUNDLES_DIR + '/'):
        sys.exit(f'--dir must be {BUNDLES_DIR} or a folder in it: {args.dir}')

    if args.command == 'write':
        write(args.files, args.bundles, args.alone)
    elif args.command == 'failed':
        again = failed_files(args.jsonl)
        if again:
            print('\n'.join(sorted(again)))
    else:
        sys.exit(settle(args.jsonl, args.exit_code, set(args.files)))


def write(files, bundles, alone=()):
    files = sorted({os.path.normpath(f).replace(os.sep, '/') for f in files})
    alone = {os.path.normpath(f).replace(os.sep, '/') for f in alone}
    for f in files:
        if not (f.startswith('test/') and f.endswith('_test.dart')):
            sys.exit(f'Not a test file under test/: {f}')
        if f.startswith(BUNDLES_DIR + '/'):
            sys.exit(f'Refusing to bundle a bundle: {f}')
        if not os.path.isfile(f):
            sys.exit(f'No such file: {f}')

    texts = {f: open(f, encoding='utf-8').read() for f in files}
    solo = [f for f in files if f in alone or needs_own_process(texts[f])]
    bundled = [f for f in files if f not in solo]
    binding = [f for f in bundled if BINDING.search(texts[f])]
    plain = [f for f in bundled if f not in binding]

    shutil.rmtree(OUT_DIR, ignore_errors=True)
    os.makedirs(OUT_DIR)
    manifest = {}
    # The bundles shared by file count, at least one for each kind there is.
    count = max(1, min(bundles, len(bundled)))
    plain_count = min(len(plain), max(1, round(count * len(plain) / len(bundled)))) if plain else 0
    if binding and count > 1:
        plain_count = min(plain_count, count - 1)
    for kind, group_files, n_groups in (('plain', plain, plain_count),
                                        ('widgets', binding, max(1, count - plain_count))):
        for n in range(n_groups if group_files else 0):
            # Every n_groups-th file, so each bundle gets a mix of folders
            # rather than one bundle getting all of a slow folder.
            group = group_files[n::n_groups]
            path = f'{OUT_DIR}/{kind}_{n}_test.dart'
            with open(path, 'w', encoding='utf-8') as out:
                out.write(render(group, texts))
            manifest[path] = group
    with open(f'{OUT_DIR}/manifest.json', 'w', encoding='utf-8') as out:
        json.dump(manifest, out, indent=1)
    with open(f'{OUT_DIR}/solo.txt', 'w', encoding='utf-8') as out:
        out.write(''.join(f + '\n' for f in solo))
    if manifest:
        print('\n'.join(manifest))


def render(group, texts):
    lines = [
        '// Written by scripts/ci/bundle_tests.py. Not committed.',
        '// ignore_for_file: directives_ordering, library_prefixes, '
        'invalid_use_of_visible_for_testing_member',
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
        lines.append(f"import '{os.path.relpath(f, OUT_DIR)}' as t{i};")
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
    """Each test of the run: id -> [name, suite path, outcome], the outcome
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


def bundle_of(suite, manifest):
    return next((b for b in manifest if suite.endswith('/' + b) or suite == b), None)


def owners(name, suite, manifest):
    """The test files a test belongs to: its own file in a bundle, all of the
    bundle's files for the bundle's loading test, or None outside bundles."""
    bundle = bundle_of(suite, manifest)
    if bundle is None:
        return None
    first = name.split(' ', 1)[0]
    return {first} if first in manifest[bundle] else set(manifest[bundle])


def failed_files(jsonl):
    manifest = json.load(open(f'{OUT_DIR}/manifest.json', encoding='utf-8'))
    again, complete = set(), set()
    for name, suite, outcome in read_run(jsonl).values():
        files = owners(name, suite, manifest)
        if files is None:
            continue
        if outcome != 'success':
            again.update(files)
        elif name.endswith(COMPLETE) and name[:-len(COMPLETE)] in files:
            complete.add(name[:-len(COMPLETE)])
    # A file that never finished its tearDownAll didn't run all its tests,
    # whether its bundle failed to load, crashed or timed out.
    for files in manifest.values():
        again.update(f for f in files if f not in complete)
    return again


def settle(jsonl, exit_code, rerun):
    manifest = json.load(open(f'{OUT_DIR}/manifest.json', encoding='utf-8'))
    tests = read_run(jsonl)
    drop = set()
    for tid, (name, suite, _) in tests.items():
        files = owners(name, suite, manifest)
        if files is not None and files <= rerun:
            drop.add(tid)
    kept = []
    for line in open(jsonl, encoding='utf-8', errors='replace'):
        if line.startswith('{'):
            try:
                event = json.loads(line)
            except ValueError:
                event = {}
            tid = event.get('testID', (event.get('test') or {}).get('id'))
            if tid in drop:
                continue
        kept.append(line)
    with open(jsonl, 'w', encoding='utf-8') as out:
        out.writelines(kept)

    left = [name for tid, (name, _, outcome) in tests.items()
            if tid not in drop and outcome != 'success']
    for name in left:
        print(f'Still failing: {name}')
    # Every failing test or unfinished file in a bundle is run again, so a
    # failing exit code is explained when something ran again. Otherwise (a
    # crash before any event, say) it still fails.
    explained = bool(rerun)
    return 1 if left or (exit_code and not explained) else 0


if __name__ == '__main__':
    main()
