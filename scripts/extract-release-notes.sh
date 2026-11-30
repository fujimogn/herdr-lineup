#!/usr/bin/env bash
# Print one released CHANGELOG section, including its dated heading.
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 || ! $1 =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo 'usage: scripts/extract-release-notes.sh <X.Y.Z> [changelog]' >&2
  exit 1
fi

awk -v version="$1" '
  BEGIN {
    date = "[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]"
    month_heading = "^## [0-9][0-9][0-9][0-9]-[0-9][0-9]$"
    version_pattern = "v[0-9]+\\.[0-9]+\\.[0-9]+"
    stamp = "(" version_pattern "|\\[" version_pattern "\\]\\([^)]+\\))"
  }
  function is_version(line, level, prefix) {
    prefix = level " " version " ("
    return index(line, prefix) == 1 && substr(line, length(prefix) + 1) ~ ("^" date "\\)$")
  }
  function render_item(line, title, rest, marker, link_prefix, link_suffix) {
    if (line !~ /^- \*\*/ || !match(line, " \\(" date "/")) return line
    title = substr(line, 1, RSTART - 1)
    rest = substr(line, RSTART + RLENGTH)
    if (!match(rest, "^" stamp)) {
      invalid = 1
      return line
    }
    marker = substr(rest, 1, RLENGTH)
    rest = substr(rest, RLENGTH + 1)
    link_prefix = "[v" version "]("
    link_suffix = "/releases/tag/v" version ")"
    if (marker != "v" version &&
        !(index(marker, link_prefix) == 1 &&
          substr(marker, length(marker) - length(link_suffix) + 1) == link_suffix)) {
      invalid = 1
      return line
    }
    if (rest ~ /^\)\*\*: /) return title substr(rest, 2)
    if (index(rest, ", ") == 1 && index(rest, ")**: ")) return title " (" substr(rest, 3)
    invalid = 1
    return line
  }
  {
    if (!fence && /^## /) {
      collecting = 0
      month = ($0 ~ month_heading) ? substr($0, 4) : ""
    }
    if (!fence && month != "" && /^### /) collecting = 0

    if (!fence && (is_version($0, "##") || (month != "" && is_version($0, "###")))) {
      if (++found > 1) exit 1
      monthly = /^### /
      if (monthly && index($0, "(" month "-") == 0) exit 1
      collecting = 1
    }

    if (collecting) {
      lines[++count] = (monthly && !fence) ? render_item($0) : $0
      if ($0 !~ /^[[:space:]]*$/) last = count
    }

    fence_line = $0
    sub(/^[[:space:]]*/, "", fence_line)
    if (match(fence_line, /^(```+|~~~+)/)) {
      marker = substr(fence_line, 1, 1)
      width = RLENGTH
      if (!fence) {
        fence = marker
        fence_width = width
      } else if (fence == marker && width >= fence_width &&
                 substr(fence_line, width + 1) ~ /^[[:space:]]*$/) fence = ""
    }
  }
  END {
    if (invalid || found != 1 || last <= 1) exit 1
    for (i = 1; i <= last; i++) print lines[i]
  }
' "${2:-CHANGELOG.md}" || {
  echo "error: could not extract dated CHANGELOG section for $1" >&2
  exit 1
}
