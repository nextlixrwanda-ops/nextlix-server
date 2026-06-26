const express = require("express");
const app = express();
const path = require("path");

const videos = require("./videos.json");

// Tanga index.html
app.get("/", (req, res) => {
  res.sendFile(path.join(__dirname, "index.html"));
});

// API ya videos
app.get("/videos", (req, res) => {
  res.json(videos);
});

app.listen(3000, () => {
  console.log("🚀 Server running on http://localhost:3000");
});
