const http = require('http');

const PORT = 3000;

const server = http.createServer((req, res) => {
  res.end('Hello from Node.js inside Docker!');
});

server.listen(PORT, '0.0.0.0', () => {
  console.log(`Server is running on http://localhost:${PORT}`);
});
