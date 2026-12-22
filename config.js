const config = {
  awsKey: process.env.AWS_KEY
};
function runUserCode(input) {
  eval(input); // Intentional SAST vulnerability
}
module.exports = config;
