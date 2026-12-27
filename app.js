
// Intentionally insecure code for Semgrep testing
const userInput = process.argv[2];

// Dangerous: executing input as JavaScript code
eval(userInput);
