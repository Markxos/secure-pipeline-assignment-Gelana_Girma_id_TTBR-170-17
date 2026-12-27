
// Intentionally insecure code for Semgrep testing
const { exec } = require("child_process");

const userInput = process.argv[2];

// Dangerous: executing user-controlled input as a system command
exec(userInput);
