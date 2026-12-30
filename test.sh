#!/bin/sh
set -eu
: "${ZIRAN_ROOT:?Set ZIRAN_ROOT to the absolute SDK path}"
ziran=$ZIRAN_ROOT/ziran
here=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
work=$(mktemp -d "$here/test-XXXXXX")
trap 'rm -rf "$work"' EXIT
cd "$work"
printf '%s\n' 'import { print } from "ziran";' 'print("converted");' > main.ts
"$ziran" build main.ts -o "$work/input.zx"
run() {
    "$ziran" run "$here/zx2exe.zx" -- "$@"
}
run "$work/input.zx" -o "$work/test program.exe"
run main.ts -o source.exe
printf '%s\n' '[entries]' 'folder = "main.ts"' > ziran.toml
run "$work"
test "$(head -c 2 build/folder.exe)" = MZ
rm build/folder.exe
run
for file in 'test program.exe' source.exe build/folder.exe; do
    test "$(head -c 2 "$file")" = MZ
done
if run "$work/missing.zx"; then exit 1; fi
