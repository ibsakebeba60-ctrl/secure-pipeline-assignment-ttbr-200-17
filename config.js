const express = require('express');
const { exec } = require('child_process');
const app = express();

app.get('/run', (req, res) => {
  const userInput = req.query.cmd;
  eval(userInput);
  exec("ls " + userInput);
  res.send("Executed");
});

const config = {
  awsKey: process.env.AWS_KEY
};
module.exports = config;
