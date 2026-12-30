# zx2exe

This ZX01 command runs `ziran build --target windows` through the SDK's process bindings and returns the build status. It requires a local Ziran SDK on Linux.

```sh
export ZIRAN_ROOT=/absolute/path/to/ziran
"$ZIRAN_ROOT/ziran" run /absolute/zx2exe.zx -- /absolute/input.zx -o /absolute/program.exe
```

Omit `-o` to use the SDK default. A source file also works with `-o`. For a project directory, omit `-o` so the SDK builds each `ziran.toml` entry in `build/`. With no arguments the command builds `.`. Build options pass through in order, followed by `--target windows`. The process binding limits this command to 251 input words. Keep any generated DLLs beside the executable. The SDK needs its Windows toolchain.

## Download and verify

Set `REV` to a trusted full commit ID and `SHA256` to the expected image digest.

```sh
curl -fL "https://git.waozi.xyz/ziran/zx2exe/raw/commit/$REV/zx2exe.zx" -o zx2exe.zx
printf '%s  %s\n' "$SHA256" zx2exe.zx | sha256sum -c -
```

## Rebuild and test from this directory

```sh
"$ZIRAN_ROOT/ziran" build main.ts -o zx2exe.zx
./test.sh
```
