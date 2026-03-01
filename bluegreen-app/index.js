const http = require('http');

const version = process.env.VERSION || "BLUE";

const server = http.createServer((req, res) => {
  res.writeHead(200);
  res.end(`Hello from ${version} version\n`);
});

server.listen(3000, () => {
  console.log(`Server running on port 3000`);
});
