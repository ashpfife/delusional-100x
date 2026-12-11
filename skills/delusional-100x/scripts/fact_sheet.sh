#!/usr/bin/env bash
# Baseline fact sheet for a codebase. Read-only. Works with or without git.
# Usage: bash fact_sheet.sh [path]   (default: current directory)
set -u
dir="${1:-.}"
cd "$dir" 2>/dev/null || { echo "cannot enter $dir" >&2; exit 1; }

top="${TOP:-15}"
is_git=0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 && is_git=1

list_files() {
  if [ "$is_git" = 1 ]; then
    git ls-files -z -co --exclude-standard
  else
    find . -type f \
      -not -path '*/.git/*' -not -path '*/node_modules/*' -not -path '*/vendor/*' \
      -not -path '*/dist/*' -not -path '*/build/*' -not -path '*/target/*' \
      -not -path '*/out/*' -not -path '*/coverage/*' -not -path '*/.next/*' \
      -not -path '*/.venv/*' -not -path '*/__pycache__/*' -print0
  fi
}

# Generated or bookkeeping files that would distort the numbers
skip_re='(^|/)\.delusional/|(^|/)(package-lock\.json|npm-shrinkwrap\.json|yarn\.lock|pnpm-lock\.yaml|Cargo\.lock|poetry\.lock|uv\.lock|Pipfile\.lock|Gemfile\.lock|composer\.lock|go\.sum)$|\.min\.(js|css)$'

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
tab="$(printf '\t')"

# path<TAB>lines<TAB>bytes<TAB>kind for text files only (binary files skipped).
# kind is the extension, or the shebang interpreter for extensionless scripts.
list_files | while IFS= read -r -d '' f; do
  f="${f#./}"
  [ -f "$f" ] || continue
  printf '%s\n' "$f" | grep -Eq "$skip_re" && continue
  grep -Iq . "$f" 2>/dev/null || continue
  base="${f##*/}"
  case "$base" in
    ?*.*) kind=".${base##*.}" ;;
    *)
      kind="(none)"
      first="$(head -n 1 "$f" 2>/dev/null | tr -d '\0')"
      case "$first" in
        '#!'*) kind="$(printf '%s' "$first" | sed -E 's|^#! *||; s|^/usr/bin/env +(-S +)?||; s|^.*/||; s| .*$||') script" ;;
      esac
      ;;
  esac
  printf '%s\t%s\t%s\t%s\n' "$f" "$(wc -l < "$f" | tr -d ' ')" "$(wc -c < "$f" | tr -d ' ')" "$kind"
done > "$tmp"

echo "# Fact sheet: $(pwd)"
echo "(sizes and history are [measured]; the test and marker counts are heuristics - verify before relying on them)"
echo "(lockfiles, minified files, binaries and .delusional/ are excluded)"
echo
echo "## Size"
echo "text files: $(wc -l < "$tmp" | tr -d ' ')"
echo "total lines: $(awk -F'\t' '{s+=$2} END {print s+0}' "$tmp")"
echo "total bytes: $(awk -F'\t' '{s+=$3} END {print s+0}' "$tmp")"
echo
echo "## Lines by kind"
awk -F'\t' '{l[$4]+=$2; c[$4]++} END { for (e in l) printf "%8d lines %6d files  %s\n", l[e], c[e], e }' "$tmp" | sort -rn | head -n "$top"
echo
echo "## Largest files by lines"
sort -t "$tab" -k2,2nr "$tmp" | head -n "$top" | awk -F'\t' '{printf "%8d  %s\n", $2, $1}'
echo
echo "## Largest files by bytes"
sort -t "$tab" -k3,3nr "$tmp" | head -n 5 | awk -F'\t' '{printf "%10d  %s\n", $3, $1}'
echo
echo "## Tests (heuristic: by file name)"
echo "files that look like tests: $(awk -F'\t' '{print $1}' "$tmp" | grep -Eic '(^|/)(tests?|spec|__tests__)/|[._-](test|spec)\.|(^|/)test_[^/]*$|_test\.[a-z]+$')"
if [ -f package.json ] && grep -q '"test"[[:space:]]*:' package.json; then
  echo "package.json declares a test script: $(grep -m1 '"test"[[:space:]]*:' package.json | sed -E 's/^[[:space:]]*//; s/,$//')"
fi
echo
echo "## Markers (heuristic: whole-word TODO/FIXME/HACK/XXX on lines under 500 chars)"
echo "marker lines: $(awk -F'\t' '{print $1}' "$tmp" | tr '\n' '\0' | xargs -0 awk 'length($0) < 500 && /(^|[^A-Za-z0-9_])(TODO|FIXME|HACK|XXX)([^A-Za-z0-9_]|$)/ {n++} END {print n+0}' 2>/dev/null)"
echo
echo "## Dependency manifests"
manifests="$(awk -F'\t' '{print $1}' "$tmp" | grep -E '(^|/)(package\.json|requirements[^/]*\.txt|pyproject\.toml|Pipfile|Cargo\.toml|go\.mod|pom\.xml|build\.gradle(\.kts)?|Gemfile|composer\.json|mix\.exs|[^/]*\.csproj|Package\.swift)$' | head -n "$top")"
if [ -z "$manifests" ]; then
  echo "none found"
else
  printf '%s\n' "$manifests" | while IFS= read -r m; do
    note=""
    case "${m##*/}" in
      package.json)
        if command -v python3 >/dev/null 2>&1; then
          note="$(python3 -c 'import json,sys
try:
    d=json.load(open(sys.argv[1]))
    print("  direct deps: %d, dev: %d" % (len(d.get("dependencies") or {}), len(d.get("devDependencies") or {})))
except Exception:
    pass' "$m" 2>/dev/null)"
        fi ;;
      requirements*.txt)
        note="  entries: $(grep -Evc '^[[:space:]]*(#|-|$)' "$m")" ;;
    esac
    echo "$m$note"
  done
  echo "(installed/transitive counts need the package manager, e.g. npm ls --all, pip list, cargo tree)"
fi

echo
if [ "$is_git" = 1 ]; then
  echo "## History"
  echo "commits: $(git rev-list --count HEAD 2>/dev/null || echo 0)"
  echo "contributors: $(git shortlog -sn HEAD 2>/dev/null | wc -l | tr -d ' ')"
  echo "first commit: $(git log --reverse --format=%ad --date=short 2>/dev/null | head -n 1)"
  echo "last commit:  $(git log -1 --format=%ad --date=short 2>/dev/null)"
  fixre='fix|bug|regress|revert|hotfix'
  echo "commits whose subject mentions fix/bug/regress/revert: $(git log --format=%s 2>/dev/null | grep -Eic "$fixre")"
  echo
  echo "## Churn hotspots (commits touching file)"
  git log --format= --name-only 2>/dev/null | grep -v '^$' | sort | uniq -c | sort -rn | head -n "$top"
  echo
  echo "## Bug hotspots (fix-like commits touching file)"
  git log -i -E --grep="$fixre" --format= --name-only 2>/dev/null | grep -v '^$' | sort | uniq -c | sort -rn | head -n "$top"
  echo
  echo "## Recent fix-like commits"
  git log -i -E --grep="$fixre" --format='%h %ad %s' --date=short 2>/dev/null | head -n "$top"
else
  echo "## History"
  echo "not a git repository: history, churn and bug hotspots skipped (use the changelog and issue tracker)"
fi
