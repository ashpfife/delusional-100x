#!/usr/bin/env bash
# Baseline fact sheet for a codebase. Read-only. Works with or without git.
# Usage: fact_sheet.sh [path]   (default: current directory)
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
      -not -path '*/.venv/*' -not -path '*/__pycache__/*' -print0
  fi
}

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

# path<TAB>lines for text files only (binary files skipped)
list_files | while IFS= read -r -d '' f; do
  [ -f "$f" ] || continue
  if grep -Iq . "$f" 2>/dev/null; then
    printf '%s\t%s\n' "$f" "$(wc -l < "$f" | tr -d ' ')"
  fi
done > "$tmp"

echo "# Fact sheet: $(pwd)"
echo "(every number below is [measured])"
echo
echo "## Size"
echo "text files: $(wc -l < "$tmp" | tr -d ' ')"
echo "total lines: $(awk -F'\t' '{s+=$2} END {print s+0}' "$tmp")"
echo
echo "## Lines by extension"
awk -F'\t' '{
  n=split($1, p, "/"); b=p[n]; e="(none)"
  if (match(b, /\.[A-Za-z0-9_+-]+$/)) e=substr(b, RSTART)
  l[e]+=$2; c[e]++
} END { for (e in l) printf "%8d lines %6d files  %s\n", l[e], c[e], e }' "$tmp" | sort -rn | head -n "$top"
echo
echo "## Largest files"
sort -t "$(printf '\t')" -k2,2nr "$tmp" | head -n "$top" | awk -F'\t' '{printf "%8d  %s\n", $2, $1}'
echo
echo "## Tests"
echo "files that look like tests: $(awk -F'\t' '{print $1}' "$tmp" | grep -Eic '(^|/)(tests?|spec|__tests__)/|[._-](test|spec)\.|(^|/)test_[^/]*$|_test\.[a-z]+$')"
echo
echo "## Markers"
echo "TODO/FIXME/HACK/XXX lines: $(awk -F'\t' '{print $1}' "$tmp" | tr '\n' '\0' | xargs -0 grep -IEc 'TODO|FIXME|HACK|XXX' 2>/dev/null | awk -F: '{s+=$NF} END {print s+0}')"
echo
echo "## Dependency manifests"
awk -F'\t' '{print $1}' "$tmp" | grep -E '(^|/)(package\.json|requirements[^/]*\.txt|pyproject\.toml|Pipfile|Cargo\.toml|go\.mod|pom\.xml|build\.gradle(\.kts)?|Gemfile|composer\.json|mix\.exs|[^/]*\.csproj|Package\.swift)$' | head -n "$top" || true

if [ "$is_git" = 1 ]; then
  echo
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
fi
