// Secure version: read the AWS key from an environment variable
// Never store AWS credentials directly in source code.
const AWS_ACCESS_KEY = process.env.AWS_KEY;

module.exports = {
    AWS_ACCESS_KEY
};