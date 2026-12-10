import { cp, mkdir, readFile, readdir, writeFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";

const root = path.dirname(fileURLToPath(import.meta.url));
const source = path.join(root, "ASP.NET-Practicals");
const output = path.join(root, "dist");
const titles = {
    "01": "Web Applications and Tools",
    "02": "HTML Controls",
    "03": "Server Controls",
    "04": "Web Controls",
    "05": "List Controls",
    "06": "Rich and Validation Controls",
    "07": "Data Controls",
    "11": "XML Classes",
    "12": "Online Examination"
};

const programs = [];
for (const entry of (await readdir(source, { withFileTypes: true })).sort((a, b) => a.name.localeCompare(b.name))) {
    if (!entry.isDirectory()) continue;
    const number = entry.name.slice(0, 2);
    if (!Object.hasOwn(titles, number)) continue;
    const folder = path.join(source, entry.name);
    const [aspx, csharp] = await Promise.all([
        readFile(path.join(folder, "Default.aspx"), "utf8"),
        readFile(path.join(folder, "Default.aspx.cs"), "utf8")
    ]);
    programs.push({ number, title: titles[number], aspx, csharp });
}
if (programs.length !== Object.keys(titles).length) {
    throw new Error("One or more practicals are missing.");
}

await mkdir(output, { recursive: true });
await cp(path.join(root, "site"), output, { recursive: true });
await writeFile(path.join(output, "programs.json"), JSON.stringify(programs), "utf8");
console.log("Built " + programs.length + " practicals, preserving all source text.");
