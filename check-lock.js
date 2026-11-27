// Usage: node check-lock.js <lockfile> "<axios version> <axios integrity>"
const [lockPath, axiosBefore] = process.argv.slice(2);
const pkgs = require(require("path").resolve(lockPath)).packages;
const t = pkgs["node_modules/pagelog-test-package-harmless"];
const a = pkgs["node_modules/axios"];
const errors = [];
if (!t || t.version !== "1.0.0" || !t.resolved || !t.integrity) errors.push("test package is not locked at 1.0.0 with resolved and integrity");
if (!a || `${a.version} ${a.integrity}` !== axiosBefore) errors.push("axios lock changed");
if (errors.length) { console.error("FAIL: " + errors.join("; ")); process.exit(1); }
console.log("OK: test package 1.0.0, axios unchanged");
