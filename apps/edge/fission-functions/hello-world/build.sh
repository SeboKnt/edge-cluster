#!/bin/sh
set -eu

source_dir=$(CDPATH= cd -- "$(dirname -- "$0")/src" && pwd)
mkdir -p "$DEPLOY_PKG"

if [ -f "$source_dir/requirements.txt" ]; then
  python3 -m pip install --disable-pip-version-check \
    --requirement "$source_dir/requirements.txt" --target "$DEPLOY_PKG"
fi

cp -R "$source_dir/." "$DEPLOY_PKG/"
python3 -m compileall -q "$DEPLOY_PKG"
