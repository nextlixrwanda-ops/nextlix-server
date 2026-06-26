const express = require("express");
const app = express();

app.use(express.json());

app.get("/", (req, res) => {
  res.send("🏠 Murakaza neza kuri Nextlix Server");
});

app.get("/api", (req, res) => {
  res.json({
    name: "Nextlix Server",
    version: "1.0",
    status: "Online",
    developer: "Lemy Mourice"
  });
});

app.listen(3000, () => {
  console.log("🚀 Server running on http://localhost:3000");
});
