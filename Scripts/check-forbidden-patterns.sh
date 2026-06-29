#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCAN_PATHS=("$ROOT_DIR/Sources" "$ROOT_DIR/Examples")

patterns=(
  'Color\.gray\.opacity'
  'Color\.black\.opacity'
  '\.fill\(\.black\.opacity'
  '\.fill\(\.gray\.opacity'
  'NSStatusBar\.system\.statusItem'
  'NSPanel\('
  'NSWindow\('
  '\.frame\(width: 180'
  '\.frame\(width: 220'
  '\.frame\(width: 240'
)

failed=0

for pattern in "${patterns[@]}"; do
  if grep -RInE "$pattern" "${SCAN_PATHS[@]}" >/tmp/mnk-forbidden-match.txt; then
    echo "Forbidden pattern found: $pattern"
    cat /tmp/mnk-forbidden-match.txt
    failed=1
  fi
done

if grep -RInE 'Settings[[:space:]]*\{' "$ROOT_DIR/Examples" >/tmp/mnk-forbidden-match.txt; then
  echo "Forbidden direct SwiftUI settings page found in Examples"
  cat /tmp/mnk-forbidden-match.txt
  failed=1
fi

if grep -RInE 'import AppKit|NSApplication|NSStatusItem' "$ROOT_DIR/Examples" >/tmp/mnk-forbidden-match.txt; then
  echo "Forbidden direct AppKit shell found in Examples"
  cat /tmp/mnk-forbidden-match.txt
  failed=1
fi

example_patterns=(
  'NavigationSplitView'
  'List\(selection:'
  'Toggle\('
  'Button\('
  'Picker\('
  'TextField\('
  'NSS'
  'NSPasteboard'
  'SwiftData'
)

for pattern in "${example_patterns[@]}"; do
  if grep -RInE "$pattern" "$ROOT_DIR/Examples" >/tmp/mnk-forbidden-match.txt; then
    echo "Forbidden direct UI or app behavior found in Examples: $pattern"
    cat /tmp/mnk-forbidden-match.txt
    failed=1
  fi
done

rm -f /tmp/mnk-forbidden-match.txt

if [[ "$failed" -ne 0 ]]; then
  exit 1
fi

echo "No forbidden MacNativeKit patterns found."
