#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p site
cd site
archive=$(npm pack --silent @upptime/status-page@1.17.0)
tar -xzf "$archive" --strip-components=1
CYPRESS_INSTALL_BINARY=0 npm install --no-audit --no-fund
npm run export
test -s __sapper__/export/index.html
