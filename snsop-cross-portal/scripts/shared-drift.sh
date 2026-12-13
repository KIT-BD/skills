#!/usr/bin/env bash
# Reports whether files copied between the SNSOP portals still match.
#   shared-drift.sh [frontend-dir]   default: the folder holding the portal repos
set -uo pipefail
root=${1:-}
if [ -z "$root" ]; then
  top=$(git rev-parse --show-toplevel 2>/dev/null || true)
  root=$([ -n "$top" ] && dirname "$top" || pwd)
fi

path_in() { # <portal> <path under src/app>
  local base="$root/snsop-mf-portal-$1/src"
  # Master keeps its services one level higher.
  if [ "$1" = master ] && [[ "$2" == services/* ]]; then echo "$base/$2"; else echo "$base/app/$2"; fi
}

status=0
compare() { # <path> <portal...>   import-path depth differs in master, so '../' runs are ignored
  local file=$1 portal f hash first="" line="" drift=0; shift
  for portal in "$@"; do
    f=$(path_in "$portal" "$file")
    if [ -f "$f" ]; then hash=$(sed -E 's#(\.\./)+#../#g' "$f" | git hash-object --stdin | cut -c1-8); else hash=missing; fi
    line+=" $portal=$hash"
    if [ "$hash" = missing ]; then [ -d "$root/snsop-mf-portal-$portal" ] && drift=1
    elif [ -z "$first" ]; then first=$hash
    elif [ "$hash" != "$first" ]; then drift=1; fi
  done
  if [ $drift -eq 0 ]; then echo "same   $file$line"; else echo "DRIFT  $file$line"; status=1; fi
}

compare services/geo-lookup.service.ts beneficiary grm payment master
compare components/geo-selector/geo-selector.ts beneficiary grm payment master
compare components/geo-selector/geo-selector.html beneficiary grm payment master
compare components/geo-selector/geo-selector.scss beneficiary grm payment master
compare services/payment-cycle.service.ts beneficiary payment master
compare services/auth-session.ts beneficiary grm payment
compare services/session-expiry-watcher.ts beneficiary grm payment
compare components/loader/loader.ts beneficiary grm payment
compare services/it-support.service.ts beneficiary payment
compare services/permission.service.ts beneficiary grm
exit $status
