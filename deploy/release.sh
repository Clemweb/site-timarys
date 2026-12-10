#!/usr/bin/env bash
set -Eeuo pipefail
project_root=$(cd "$(dirname "$0")/.." && pwd -P)
: "${PRIMA_TOOLKIT_ROOT:?Set the reviewed installed Prima toolkit directory.}"
operation=${1:?Choose pack, verify, stage, plan, deploy or rollback.}
shift
case "$operation" in
    pack|stage|plan|deploy|rollback)
        exec php "$PRIMA_TOOLKIT_ROOT/bin/prima" "site:release:$operation" "$project_root" "$@"
        ;;
    verify)
        exec php "$PRIMA_TOOLKIT_ROOT/bin/prima" site:release:verify "$@"
        ;;
    *) echo 'Unsupported site release operation.' >&2; exit 2 ;;
esac