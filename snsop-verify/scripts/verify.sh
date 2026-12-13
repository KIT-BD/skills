#!/usr/bin/env bash
# Checks an SNSOP Angular app: types + strict templates, related specs, production build.
#
#   verify.sh [--quick] [app-dir ...]   --quick = types only
#   verify.sh --hook                    Stop hook: types only, apps with changed src/, silent on success
#
# With no app-dir: the app containing the current directory, else every app
# directly below it that has uncommitted changes in src/.
set -uo pipefail

mode=full
apps=()
for arg in "$@"; do
  case "$arg" in
    --quick) mode=quick ;;
    --hook) mode=hook ;;
    -*) echo "Unknown option: $arg" >&2; exit 64 ;;
    *) apps+=("$(cd "$arg" 2>/dev/null && pwd)") || true
       [ -n "${apps[-1]}" ] || { echo "Not a directory: $arg" >&2; exit 64; } ;;
  esac
done

hook_input=""
if [ "$mode" = hook ]; then
  hook_input=$(cat)
  cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
fi

# The projects need Node 24 (.nvmrc); the machine default may be older.
if ! node -v 2>/dev/null | grep -q '^v24\.'; then
  node24=$(ls -d "${NVM_DIR:-$HOME/.nvm}"/versions/node/v24.* 2>/dev/null | sort -V | tail -1)
  if [ -n "$node24" ]; then
    export PATH="$node24/bin:$PATH"
  elif [ "$mode" != hook ]; then
    echo "warning: Node 24 not found, using $(node -v 2>/dev/null || echo 'no node')" >&2
  fi
fi
export NG_CLI_ANALYTICS=false
if [ -z "${CHROME_BIN:-}" ]; then
  chrome=$(command -v google-chrome || command -v chromium || command -v chromium-browser || true)
  [ -z "$chrome" ] || export CHROME_BIN="$chrome"
fi

# Uncommitted files under src/ (deleted ones too), one per line, relative to the app.
changed_files() {
  { git -C "$1" diff --name-only HEAD -- src
    git -C "$1" ls-files --others --exclude-standard -- src; } 2>/dev/null | sort -u
}

if [ ${#apps[@]} -eq 0 ]; then
  top=$(git rev-parse --show-toplevel 2>/dev/null || true)
  if [ -n "$top" ] && [ -f "$top/angular.json" ]; then
    apps=("$top")
  else
    for config in "$PWD"/*/angular.json; do
      [ -f "$config" ] || continue
      dir=$(dirname "$config")
      [ -z "$(changed_files "$dir")" ] || apps+=("$dir")
    done
  fi
fi
if [ ${#apps[@]} -eq 0 ]; then
  [ "$mode" = hook ] && exit 0
  echo "No app with uncommitted src/ changes here. Pass the app directory to check it anyway." >&2
  exit 64
fi

strip() { tr '\r' '\n' | sed 's/\x1b\[[0-9;]*[A-Za-z]//g'; }
log=$(mktemp); out=$(mktemp -d)
trap 'rm -rf "$log" "$out"' EXIT

check_types() { (cd "$1" && npx --no-install ngc -p tsconfig.app.json --noEmit) >"$log" 2>&1; }

if [ "$mode" = hook ]; then
  report=""
  for app in "${apps[@]}"; do
    files=$(changed_files "$app")
    [ -n "$files" ] && [ -d "$app/node_modules" ] || continue
    # Skip when exactly this content already passed.
    print=$(cd "$app" && printf '%s\n' "$files" | while IFS= read -r f; do echo "$f $([ -f "$f" ] && git hash-object -- "$f" || echo deleted)"; done | git hash-object --stdin)
    stamp="$app/node_modules/.cache/snsop-verify-types"
    [ "$(cat "$stamp" 2>/dev/null)" = "$print" ] && continue
    if check_types "$app"; then
      mkdir -p "$(dirname "$stamp")" && echo "$print" >"$stamp"
    else
      report+="$(basename "$app"):"$'\n'"$(strip <"$log" | grep -E 'error|Error' | head -20)"$'\n'
    fi
  done
  [ -n "$report" ] || exit 0
  if printf '%s' "$hook_input" | grep -qE '"stop_hook_active"[[:space:]]*:[[:space:]]*true'; then
    # Claude already had a chance to fix this: tell the user instead of looping.
    echo '{"systemMessage":"SNSOP type-check still fails. Run the snsop-verify skill for details."}'
    exit 0
  fi
  { echo "Type-check failed. Fix the errors your changes caused, then finish."
    echo "If they come from the user's own unfinished edits, leave those alone and tell the user."
    echo "$report"; } >&2
  exit 2
fi

failed=0
for app in "${apps[@]}"; do
  name=$(basename "$app")
  echo "== $name (node $(node -v 2>/dev/null))"
  if [ ! -d "$app/node_modules" ]; then
    echo "FAIL  dependencies missing: run 'npm ci' in $name"; failed=1; continue
  fi

  if check_types "$app"; then echo "PASS  types and templates"
  else echo "FAIL  types and templates"; strip <"$log" | grep -E 'error|Error' | head -40; failed=1; continue; fi
  [ "$mode" = quick ] && continue

  # Changed specs, plus the spec sitting next to each changed file.
  specs=()
  while IFS= read -r spec; do [ -z "$spec" ] || specs+=(--include "$spec"); done < <(
    changed_files "$app" | sed -E 's/(\.spec)?\.(ts|html|scss)$/.spec.ts/' | sort -u |
      while IFS= read -r f; do [ -f "$app/$f" ] && echo "$f"; done)
  if [ ${#specs[@]} -eq 0 ]; then
    echo "SKIP  specs: none belong to the changed files"
  elif (cd "$app" && npx --no-install ng test --watch=false --browsers=ChromeHeadless "${specs[@]}") >"$log" 2>&1; then
    echo "PASS  specs: $(strip <"$log" | grep -E '^TOTAL|SUCCESS' | tail -1)"
  else
    echo "FAIL  specs:"; printf '        %s\n' "${specs[@]}" | grep -v -- '--include'
    strip <"$log" | grep -E 'FAILED$|^\s*(Error|TypeError|Expected|NG0)|\[ERROR\]|NG0[0-9]+|DISCONNECTED' | sort -u | head -30
    failed=1
  fi

  if (cd "$app" && npx --no-install ng build --configuration production --output-path "$out/$name") >"$log" 2>&1; then
    echo "PASS  production build"
  else
    echo "FAIL  production build"; strip <"$log" | grep -A6 'ERROR' | head -50; failed=1
  fi
done
[ $failed -eq 0 ] && echo "RESULT: all checks passed" || echo "RESULT: checks failed"
exit $failed
