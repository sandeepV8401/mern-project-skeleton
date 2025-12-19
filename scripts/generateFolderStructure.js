/**
 * generateFolderStructure.js
 *
 * Location:
 *   authflow/scripts/generateFolderStructure.js
 *
 * Output:
 *   authflow/scripts/output-files/
 *     ├─ folder-structure.json
 *     └─ folder-structure.md
 *
 * Purpose:
 * - Generate full project folder structure
 * - Include dynamic root folder name
 * - Configurable IGNORE list
 * - Works even if script is not at root
 */

const fs = require("fs");
const path = require("path");

// ================== CONFIG ==================

// Root folder = one level above /scripts
const ROOT_DIR = path.resolve(__dirname, ".."); // authflow/
const ROOT_NAME = path.basename(ROOT_DIR);

// Output folder
const OUTPUT_DIR = path.join(__dirname, "output-files");

// Folders/files to ignore
const IGNORE = [
  ".git",
  ".env",
  ".env.test",
  "node_modules",
  "mochawesome-report",
  "folder-structure.json",
  "folder-structure.md",
  "swagger.json",
  "api-endpoints.md",
  "output-files", // avoid self-inclusion
];

// ============================================

// Helper to check ignore
function shouldIgnore(name) {
  return IGNORE.includes(name) || name.startsWith(".");
}

// Recursive scan
function scanDir(dirPath) {
  const tree = {};
  const items = fs.readdirSync(dirPath);

  for (const item of items) {
    if (shouldIgnore(item)) continue;

    const fullPath = path.join(dirPath, item);
    const stats = fs.statSync(fullPath);

    if (stats.isDirectory()) {
      tree[item] = scanDir(fullPath);
    } else {
      tree[item] = null;
    }
  }

  return tree;
}

// Convert tree to Markdown
function treeToMarkdown(tree, prefix = "") {
  let md = "";
  const entries = Object.entries(tree);

  entries.forEach(([key, value], index) => {
    const isLast = index === entries.length - 1;
    const pointer = isLast ? "└─ " : "├─ ";
    md += `${prefix}${pointer}${key}\n`;

    if (value && Object.keys(value).length > 0) {
      const nextPrefix = prefix + (isLast ? "   " : "│  ");
      md += treeToMarkdown(value, nextPrefix);
    }
  });

  return md;
}

// ---------------- Main Execution ----------------

// Ensure output folder exists
if (!fs.existsSync(OUTPUT_DIR)) {
  fs.mkdirSync(OUTPUT_DIR, { recursive: true });
}

// Scan ROOT_DIR
const scannedTree = scanDir(ROOT_DIR);

// Wrap with root folder name
const folderTree = {
  [ROOT_NAME]: scannedTree,
};

// Write JSON
fs.writeFileSync(
  path.join(OUTPUT_DIR, "folder-structure.json"),
  JSON.stringify(folderTree, null, 2),
  "utf-8"
);

// Write Markdown
const mdContent = `# Project Folder Structure\n\n${treeToMarkdown(folderTree)}`;
fs.writeFileSync(
  path.join(OUTPUT_DIR, "folder-structure.md"),
  mdContent,
  "utf-8"
);

console.log("✅ Folder structure generated successfully!");
console.log("📁 Output directory:", OUTPUT_DIR);
console.log("📄 folder-structure.json");
console.log("🌳 folder-structure.md");
