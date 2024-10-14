const admin = require('firebase-admin');
const serviceAccount = require('../firebase-adminsdk.json'); // Path to Firebase config

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

module.exports = async (req, res) => {
  if (req.method !== 'POST') {
    return res.status(405).json({ message: 'Only POST requests are allowed' });
  }

  const { token, roomId, userId, callType } = req.body; 
  if (!token || !roomId || !userId || !callType) {
    return res.status(400).send('Missing required fields');
  }

  const message = {
    token: token,  // FCM device token of the recipient
    notification: {
      title: callType === 'video' ? 'Incoming Video Call' : 'Incoming Audio Call',
      body: `Incoming ${callType === 'video' ? 'Video' : 'Audio'} call from ${userId}`,
    },
    data: {
      roomId: roomId,
      userId: userId,
      callType: callType,  // "audio" or "video"
      click_action: 'FLUTTER_NOTIFICATION_CLICK', 
    },
    android: {
      priority: "high",
      notification: {
        channelId: 'call_channel',
        sound: 'default',
        clickAction: 'FLUTTER_NOTIFICATION_CLICK',
        actions: [
          {
            title: 'Accept',
            action: 'ACCEPT_CALL',  // Custom action for accepting the call
          },
          {
            title: 'Reject',
            action: 'REJECT_CALL',  // Custom action for rejecting the call
          },
        ]
      },
    },
    apns: {
      payload: {
        aps: {
          sound: 'default',
          category: 'CALL_CATEGORY',
        },
      },
      fcm_options: {
        image: 'call_icon.png',  // Optional: customize the notification icon
      },
    },
  };

  try {
    const response = await admin.messaging().send(message);
    return res.status(200).json({ message: `Notification sent successfully: ${response}` });
  } catch (error) {
    console.error('Error sending notification:', error);
    return res.status(500).json({ message: 'Error sending notification', error });
  }
};
