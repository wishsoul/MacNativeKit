#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ -n "${MNK_FORBIDDEN_SCAN_ROOTS:-}" ]]; then
  IFS=':' read -r -a SCAN_ROOTS <<< "$MNK_FORBIDDEN_SCAN_ROOTS"
else
  SCAN_ROOTS=("$ROOT_DIR/Sources" "$ROOT_DIR/Examples")
fi

patterns=(
  'NavigationSplitView'
  'List\(selection:'
  'Toggle\('
  'Picker\('
  'Slider\('
  'Button\('
  'TextField\('
  'Form\('
  '(^|[^[:alnum:]_])Section\('
  'RoundedRectangle'
  'Capsule'
  'Color\.gray\.opacity'
  'Color\.black\.opacity'
  'Material\.ultraThin'
  '(^|[^[:alnum:]_])NSWindow([^[:alnum:]_]|$)'
  '(^|[^[:alnum:]_])NSPanel([^[:alnum:]_]|$)'
  '(^|[^[:alnum:]_])NSStatusItem([^[:alnum:]_]|$)'
)

failed=0

is_exempt() {
  local file="$1"
  local rel="${file#$ROOT_DIR/}"

  case "$rel" in
    Sources/MacNativeKitShell/*) return 0 ;;
    Sources/MacNativeKitCodegen/*) return 0 ;;
    Sources/MacNativeKitContracts/*) return 0 ;;
    Sources/MacNativeKitNativeLibrary/*) return 0 ;;
    Sources/MacNativeKitRuntime/*) return 0 ;;
    Sources/MacNativeKitRenderer/*) return 0 ;;
    Tests/*) return 0 ;;
    */Generated/*) return 0 ;;
  esac

  return 1
}

while IFS= read -r file; do
  if is_exempt "$file"; then
    continue
  fi

  for pattern in "${patterns[@]}"; do
    if grep -nE "$pattern" "$file" >/tmp/mnk-forbidden-match.txt; then
      echo "Forbidden pattern found in ${file#$ROOT_DIR/}: $pattern"
      cat /tmp/mnk-forbidden-match.txt
      failed=1
    fi
  done

  if [[ "$file" == "$ROOT_DIR"/Examples/* ]] && grep -nE 'import AppKit|NSApplication|NSPasteboard|SwiftData|NSStatusItem' "$file" >/tmp/mnk-forbidden-match.txt; then
    echo "Forbidden direct app behavior found in ${file#$ROOT_DIR/}"
    cat /tmp/mnk-forbidden-match.txt
    failed=1
  fi
done < <(find "${SCAN_ROOTS[@]}" -type f -name '*.swift' | sort)

rm -f /tmp/mnk-forbidden-match.txt

if [[ "$failed" -ne 0 ]]; then
  exit 1
fi

echo "No forbidden MacNativeKit patterns found."
