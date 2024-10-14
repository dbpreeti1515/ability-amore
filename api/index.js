// const express = require('express');
// const bodyParser = require('body-parser');
// const admin = require('firebase-admin');

// // Initialize Firebase Admin SDK
// const serviceAccount = require('../firebase-adminsdk.json');

// admin.initializeApp({
//   credential: admin.credential.cert(serviceAccount),
// });

// const app = express();
// app.use(bodyParser.json());

// // Send notification
// app.post('/send-notification', async (req, res) => {
//   const { token, title, body } = req.body;

//   if (!token || !title || !body) {
//     return res.status(400).send('Missing required fields: token, title, or body');
//   }

//   const message = {
//     notification: {
//       title,
//       body,
//     },
//     token,
//   };

//   try {
//     const response = await admin.messaging().send(message);
//     res.status(200).send(`Notification sent successfully: ${response}`);
//   } catch (error) {
//     console.error('Error sending notification:', error);
//     res.status(500).send('Error sending notification');
//   }
// });

// // Start the server
// const PORT = process.env.PORT || 3000;
// app.listen(PORT, () => {
//   console.log(`Server running on port ${PORT}`);
// });

module.exports = (req, res) => {
  if (req.method === 'GET') {
    res.status(200).send('Hello from the serverless index.js file!');
  } else {
    res.status(405).send('Method not allowed');
  }
};
