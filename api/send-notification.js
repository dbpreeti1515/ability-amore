const admin = require('firebase-admin');
const serviceAccount = require('../firebase-adminsdk.json'); // Path to Firebase config

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

// module.exports = async (req, res) => {
//   if (req.method !== 'POST') {
//     return res.status(405).json({ message: 'Only POST requests are allowed' });
//   }

//   let { token, roomId, userId, callType, messageContent, notificationType } = req.body; 
//   if (!token || !userId || !notificationType) {
//     return res.status(400).send('Missing required fields');
//   }

//   let title = '';
//   let bodymsg = '';
//   let channel = '';

//   if(notificationType === 'call'){
//     title = callType === 'video' ? 'Incoming Video Call' : 'Incoming Audio Call';
//     bodymsg = `Incoming ${callType} call from ${userId}`;
//     channel = "call_channel";
//   }else{
//     title = messageContent;
//     bodymsg = messageContent;
//     channel = "message_channel";
//   }
//   callType = callType ? callType : '';
//   messageContent = messageContent ? messageContent : '';
//   roomId = roomId ? roomId : '';
  
//   const message = {
//     token: token,  // FCM device token of the recipient
//     // notification: {
//     //   title: title,
//     //   body: bodymsg,
//     // },
//     data: {
//       roomId: roomId,
//       userId: userId,
//       callType: callType, 
//       notificationType: notificationType,
//       messageContent: messageContent,
//       action: 'incoming_call'
//     },
//     android: {
//       priority: "high",
//       notification: {
//         channelId: channel,
//         sound: 'default',
//         clickAction: 'FLUTTER_NOTIFICATION_CLICK',
//       },
//     },
//     apns: {
//       payload: {
//         aps: {
//           sound: 'default',
//           category: 'CALL_CATEGORY',
//         },
//       },
//       fcm_options: {
//         image: 'call_icon.png',  // Optional: customize the notification icon
//       },
//     },
//   };

//   try {
//     const response = await admin.messaging().send(message);
//     return res.status(200).json({ message: `Notification sent successfully: ${response}` });
//   } catch (error) {
//     console.error('Error sending notification:', error);
//     return res.status(500).json({ message: 'Error sending notification', error });
//   }
// };

module.exports = async (req, res) => {
  if (req.method !== 'POST') {
    return res.status(405).json({ message: 'Only POST requests are allowed' });
  }
  let { token, roomId, userId, callType, messageContent, notificationType } = req.body;
  if (!token || !userId || !notificationType) {
    return res.status(400).send('Missing required fields');
  }
  let title = '';
  let bodymsg = '';
  let channel = '';
  if(notificationType === 'call'){
    title = callType === 'video' ? 'Incoming Video Call' : 'Incoming Audio Call';
    bodymsg = `Incoming ${callType} call from ${userId}`;
    channel = "call_channel";
  }else{
    title = messageContent;
    bodymsg = messageContent;
    channel = "message_channel";
  }
  callType = callType ? callType : '';
  messageContent = messageContent ? messageContent : '';
  roomId = roomId ? roomId : '';
  const message = {
    token: token,  // FCM device token of the recipient
    data: {
      roomId: roomId,
      userId: userId,
      callType: callType,
      notificationType: notificationType,
      messageContent: messageContent,
      action: 'incoming_call'
    },
    android: {
      priority: "high",
    },
    apns: {
      headers: {
        "apns-priority": "10",
      },
      payload: {
        aps: {
          "content-available": 1  // Enables background processing in iOS
        },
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