#!/usr/bin/env bash
# Runs the app's tests in bundles, which is much faster than flutter test on
# its own because the app is compiled once per bundle rather than once per
# test file. A file that fails in a bundle runs again on its own, and that
# run's result is the one that counts. scripts/ci/bundle_tests.py has the
# details.
#
#   scripts/test-bundled.sh                      every test file under test/
#   scripts/test-bundled.sh test/ui/a_test.dart  just these files
#
# With --alone-since REF, the test files added or changed since REF (git ref,
# working tree and new files included) run on their own rather than in a bundle, so a new
# test can't pass only because another file set something up first.
#
# With --json DIR NAME, as CI runs it, the JSON reports go to
# DIR/NAME.jsonl (the bundled run, without the files that ran again),
# DIR/NAME-solo.jsonl (the files that are never bundled) and
# DIR/NAME-own.jsonl (the files that ran again), and nothing is printed but
# a warning naming the files that ran again.
#
# Exits 0 when every test passed, in a bundle or on its own.
set -euo pipefail

usage() {
  echo "usage: $0 [--alone-since REF] [--json DIR NAME] [test files...]" >&2
  exit 2
}

json_dir=""
name="tests"
since=""
while [ $# -gt 0 ]; do
  case "$1" in
    --json)
      [ $# -ge 3 ] || usage
      json_dir=$(cd "$2" && pwd)
      name=$3
      shift 3
      ;;
    --alone-since)
      [ $# -ge 2 ] || usage
      since=$2
      shift 2
      ;;
    --*) usage ;;
    *) break ;;
  esac
done

root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
# A folder of this run's own, so runs at the same time in one checkout don't
# remove each other's bundles.
mkdir -p "$root/test/_bundles"
bundles=$(mktemp -d "$root/test/_bundles/run.XXXXXX")
trap 'rm -rf "$work" "$bundles"; rmdir "$root/test/_bundles" 2>/dev/null || true' EXIT
bundles_rel=test/_bundles/$(basename "$bundles")

# Paths given relative to where the script was run from, made relative to
# the repo root.
: > "$work/files.txt"
for arg in "$@"; do
  [ -f "$arg" ] || { echo "No such file: $arg" >&2; exit 2; }
  abs="$(cd "$(dirname "$arg")" && pwd)/$(basename "$arg")"
  echo "${abs#"$root"/}" >> "$work/files.txt"
done
cd "$root"
if [ $# -eq 0 ]; then
  find test -name '*_test.dart' -not -path 'test/_bundles/*' | LC_ALL=C sort > "$work/files.txt"
fi

# Lists go through files, so a failing step stops the script instead of
# leaving a list empty (and an empty list makes flutter test run everything).
read_list() {
  local line
  list=()
  while IFS= read -r line; do list+=("$line"); done < "$1"
}

# The same for a NUL-separated list (git -z), so file names come through
# unquoted.
read_list0() {
  local line
  list=()
  while IFS= read -r -d '' line; do list+=("$line"); done < "$1"
}

alone=()
if [ -n "$since" ]; then
  { git diff -z --name-only --diff-filter=AMR "$since" -- 'test/*_test.dart'
    git ls-files -z --others --exclude-standard -- 'test/*_test.dart'; } > "$work/alone.txt"
  read_list0 "$work/alone.txt"
  for f in ${list[@]+"${list[@]}"}; do alone+=(--alone "$f"); done
fi

read_list "$work/files.txt"
python3 scripts/ci/bundle_tests.py --dir "$bundles_rel" write ${alone[@]+"${alone[@]}"} "${list[@]}" > "$work/paths.txt"
read_list "$work/paths.txt"
paths=(${list[@]+"${list[@]}"})
read_list "$bundles_rel/solo.txt"
solo=(${list[@]+"${list[@]}"})

if [ -n "$json_dir" ]; then
  out="$json_dir/$name.jsonl"
else
  out="$work/bundled.jsonl"
fi

# Runs flutter test, writing JSON to $1 and showing the usual output unless
# --json was given.
run_tests() {
  local report=$1
  shift
  if [ -n "$json_dir" ]; then
    flutter test "$@" --reporter json > "$report"
  else
    flutter test "$@" --file-reporter "json:$report"
  fi
}

status=0
bundled=0
: > "$out"
if [ ${#paths[@]} -gt 0 ]; then
  run_tests "$out" "${paths[@]}" || bundled=$?
fi
if [ ${#solo[@]} -gt 0 ]; then
  run_tests "${json_dir:-$work}/$name-solo.jsonl" "${solo[@]}" || status=1
fi

again=()
if [ ${#paths[@]} -gt 0 ]; then
  python3 scripts/ci/bundle_tests.py --dir "$bundles_rel" failed "$out" > "$work/again.txt"
  read_list "$work/again.txt"
  again=(${list[@]+"${list[@]}"})
fi

if [ ${#again[@]} -gt 0 ]; then
  if [ -n "$json_dir" ]; then
    echo "::warning title=Ran again on their own::${#again[@]} test file(s) failed in a bundle: ${again[*]}"
  else
    echo "${#again[@]} test file(s) failed in a bundle, running them again on their own:" >&2
    printf '  %s\n' "${again[@]}" >&2
  fi
  run_tests "${json_dir:-$work}/$name-own.jsonl" "${again[@]}" || status=1
fi

if [ ${#paths[@]} -gt 0 ]; then
  python3 scripts/ci/bundle_tests.py --dir "$bundles_rel" settle "$out" "$bundled" ${again[@]+"${again[@]}"} >&2 || status=1
fi
exit $status
