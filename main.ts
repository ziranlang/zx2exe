import { argv, env, exit, spawn, wait, writeError } from "ziran/process/process";

function fail(message: string): void {
  writeError(message + "\n");
  exit(2);
}

const root = env("ZIRAN_ROOT");
if (!root) {
  fail("Set ZIRAN_ROOT to the Ziran SDK directory");
}
const args = argv().slice(1);
// process.spawn accepts 254 words. Never let it truncate the target flags.
if (args.length > 251) {
  fail("zx2exe: too many build arguments");
}
const command = ["build"];
if (args.length === 0) {
  command.push(".");
}
for (const word of args) {
  command.push(word);
}
command.push("--target", "windows");

const pid = spawn(root + "/ziran", command);
if (pid < 0) {
  fail("Could not start ziran build");
}
const status = wait(pid);
exit(status < 0 ? 1 : status);
