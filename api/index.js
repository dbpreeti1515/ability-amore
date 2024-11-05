// api/index.js
const express = require("express");
const bodyParser = require("body-parser");

const sendNotification = require("./send-notification");

const app = express();
app.use(bodyParser.json());
app.post("/send-notification", sendNotification);

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
