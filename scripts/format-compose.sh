#!/usr/bin/env bash
ROOT="$(git rev-parse --show-toplevel)"

pre-commit run dclint --hook-stage manual --files "$@"
dclint_status=$?

pre-commit run yamlfix --hook-stage manual --files "$@"
yamlfix_status=$?

if [ "$yamlfix_status" -gt 1 ]; then
    exit "$yamlfix_status"
fi

exit 0
