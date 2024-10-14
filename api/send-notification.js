const admin = require('firebase-admin');
const serviceAccount = require('../firebase-adminsdk.json'); // Path to Firebase config

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

module.exports = async (req, res) => {
  if (req.method !== 'POST') {
    return res.status(405).json({ message: 'Only POST requests are allowed' });
  }

  const { token, title, body } = req.body;
  if (!token || !title || !body) {
    return res.status(400).json({ message: 'Missing required fields: token, title, or body' });
  }

  const message = {
    notification: { title, body },
    token,
  };

  try {
    const response = await admin.messaging().send(message);
    return res.status(200).json({ message: `Notification sent successfully: ${response}` });
  } catch (error) {
    console.error('Error sending notification:', error);
    return res.status(500).json({ message: 'Error sending notification', error });
  }
};
