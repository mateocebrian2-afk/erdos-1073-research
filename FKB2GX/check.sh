#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LEAN_PATH="$PWD:${LEAN_PATH:-}"
lean --version
for module in Criterio1073 Radical1073 Hall1073 HallWindow1073
do
  lean -o "$module.olean" "$module.lean"
done
