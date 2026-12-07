
const http = require("http");
const fs = require("fs");
const path = require("path");

const port = process.env.PORT || 8080;

http.createServer((req, res) => {
  const filePath = path.join(__dirname, "index.html");

  fs.readFile(filePath, (err, content) => {
    if (err) {
      res.writeHead(500);
      res.end("Unable to load RepTrack");
      return;
    }

    res.writeHead(200, {
      "Content-Type": "text/html; charset=utf-8"
    });

    res.end(content);
  });
}).listen(port, "0.0.0.0", () => {
  console.log(`RepTrack running on port ${port}`);
});
