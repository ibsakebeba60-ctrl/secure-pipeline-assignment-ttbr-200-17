
const http = require("http");

const server = http.createServer((req, res) => {
  res.writeHead(200, {
    "Content-Type": "text/html",
    "X-Content-Type-Options": "nosniff"
  });

  res.end(`
    <!DOCTYPE html>
    <html>
      <head><title>Security Test Application</title></head>
      <body>
        <h1>Welcome to Security Test Application</h1>
        <p>OWASP ZAP DAST testing environment.</p>
      </body>
    </html>
  `);
});

server.listen(3000, "0.0.0.0", () => {
  console.log("Test application running on port 3000");
});
