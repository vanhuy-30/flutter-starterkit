#!/usr/bin/env bash
# Runs the tests with coverage. Also writes an HTML report if lcov is installed.

set -euo pipefail

cd "$(dirname "$0")"

if command -v fvm >/dev/null 2>&1; then
  FLUTTER_CMD="fvm flutter"
else
  FLUTTER_CMD="flutter"
fi

${FLUTTER_CMD} test --coverage

if command -v genhtml >/dev/null 2>&1; then
  genhtml coverage/lcov.info -o coverage/html
  echo "Report: coverage/html/index.html"
else
  echo "Report: coverage/lcov.info (install lcov for an HTML report)"
fi
