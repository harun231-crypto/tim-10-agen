import { constants } from "node:fs";
import { copyFile, mkdir, readFile, readdir } from "node:fs/promises";
import { fileURLToPath } from "node:url";

const source = new URL("./agen/", import.meta.url);
const target = new URL("../../.codex/agents/", import.meta.url);
await mkdir(target, { recursive: true });

for (const name of (await readdir(source)).filter((entry) => entry.endsWith(".toml")).sort()) {
  const input = new URL(name, source);
  const output = new URL(name, target);
  try {
    await copyFile(input, output, constants.COPYFILE_EXCL);
    console.log(`Terpasang: ${fileURLToPath(output)}`);
  } catch (error) {
    if (error.code !== "EEXIST") throw error;
    const [original, installed] = await Promise.all([readFile(input), readFile(output)]);
    if (!original.equals(installed)) {
      console.error(`Konflik profil, periksa perbedaannya: ${fileURLToPath(output)}`);
      process.exitCode = 1;
    }
  }
}
