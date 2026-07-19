#!/usr/bin/env bash
# yai — fetch, install, and check y.ai.docs prompt files
# https://github.com/yohaann196/y.ai.docs
#
#   yai.sh list                 show every available prompt
#   yai.sh get <name>           print a prompt (copies to clipboard if not piped)
#   yai.sh apply <name>         append a prompt to ./CLAUDE.md, AGENTS.md, or .cursorrules
#   yai.sh check                validate prompt files against the repo format (clone only)
#
# Works without a clone: when run standalone it fetches from GitHub.
set -euo pipefail

REPO="yohaann196/y.ai.docs"
RAW="https://raw.githubusercontent.com/$REPO/main"
API="https://api.github.com/repos/$REPO/git/trees/main?recursive=1"

HUMANS_HDR='How to use (humans): \[read if human, ignore if AI\]'
AI_HDR='How to use (AI): \[read if AI, ignore if human\]'

# Local mode when the script sits next to a prompts/ directory (i.e. in a clone).
root="$(cd "$(dirname "${BASH_SOURCE[0]:-.}")" >/dev/null 2>&1 && pwd)"
[ -d "$root/prompts" ] || root=""

list_paths() {
  if [ -n "$root" ]; then
    (cd "$root" && find prompts -name '*.md' | sort)
  else
    curl -fsSL "$API" | grep -o '"path" *: *"prompts/[^"]*\.md"' \
      | sed 's/.*"\(prompts[^"]*\)".*/\1/' | sort
  fi
}

fetch() { # $1 = repo-relative path
  if [ -n "$root" ]; then cat "$root/$1"; else curl -fsSL "$RAW/$1"; fi
}

resolve() { # $1 = prompt name, with or without .md
  local name matches n
  name="${1%.md}"
  matches="$(list_paths | grep "/${name}\.md$" || true)"
  [ -z "$matches" ] && matches="$(list_paths | grep -i "$name" || true)"
  n="$(printf '%s' "$matches" | grep -c . || true)"
  if [ "$n" -eq 0 ]; then
    echo "no prompt matches '$1' — try: $0 list" >&2; exit 1
  elif [ "$n" -gt 1 ]; then
    echo "'$1' is ambiguous:" >&2
    printf '%s\n' "$matches" | sed 's/^prompts\//  /;s/\.md$//' >&2
    exit 1
  fi
  printf '%s' "$matches"
}

copy_clip() {
  if command -v pbcopy >/dev/null 2>&1; then pbcopy
  elif command -v wl-copy >/dev/null 2>&1; then wl-copy
  elif command -v xclip >/dev/null 2>&1; then xclip -selection clipboard
  elif command -v clip.exe >/dev/null 2>&1; then clip.exe
  else return 1; fi
}

cmd_list() {
  list_paths | sed 's/^prompts\///;s/\.md$//'
}

cmd_get() {
  local path content
  path="$(resolve "$1")"
  content="$(fetch "$path")"
  if [ -t 1 ] && printf '%s\n' "$content" | copy_clip 2>/dev/null; then
    echo "copied $path to clipboard"
  else
    printf '%s\n' "$content"
  fi
}

cmd_apply() {
  local path content title target f
  path="$(resolve "$1")"
  content="$(fetch "$path")"
  title="$(printf '%s\n' "$content" | head -1)"
  target="CLAUDE.md"
  for f in CLAUDE.md AGENTS.md .cursorrules; do
    [ -f "$f" ] && { target="$f"; break; }
  done
  if [ -f "$target" ] && grep -qF "$title" "$target"; then
    echo "$target already contains '$title' — skipping"
    return 0
  fi
  if [ -s "$target" ]; then printf '\n---\n\n' >>"$target"; fi
  printf '%s\n' "$content" >>"$target"
  echo "appended $path to $target"
}

cmd_check() {
  if [ -z "$root" ]; then
    echo "check needs a local clone (prompts/ not found next to this script)" >&2
    exit 1
  fi
  local errors=0 f words
  cd "$root"
  for f in prompts/*/*.md; do
    [ "$(head -1 "$f" | cut -c1-2)" = "# " ] \
      || { echo "ERROR $f: first line is not an h1 title"; errors=$((errors + 1)); }
    grep -q "$HUMANS_HDR" "$f" \
      || { echo "ERROR $f: missing 'How to use (humans)' header"; errors=$((errors + 1)); }
    grep -q "$AI_HDR" "$f" \
      || { echo "ERROR $f: missing 'How to use (AI)' header"; errors=$((errors + 1)); }
    ! grep -q "(placeholder)" "$f" \
      || { echo "ERROR $f: unfilled (placeholder)"; errors=$((errors + 1)); }
    words="$(wc -w <"$f" | tr -d ' ')"
    [ "$words" -le 900 ] || echo "warn  $f: $words words — keep prompts paste-sized"
  done
  if [ "$errors" -gt 0 ]; then
    echo "$errors error(s)"; exit 1
  fi
  echo "all prompt files pass"
}

case "${1:-help}" in
  list)  cmd_list ;;
  get)   [ $# -ge 2 ] || { echo "usage: $0 get <name>" >&2; exit 1; }; cmd_get "$2" ;;
  apply) [ $# -ge 2 ] || { echo "usage: $0 apply <name>" >&2; exit 1; }; cmd_apply "$2" ;;
  check) cmd_check ;;
  *)     sed -n '3,10p' "${BASH_SOURCE[0]:-$0}" | sed 's/^# \{0,1\}//' ;;
esac
