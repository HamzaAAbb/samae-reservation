/**
 * Import function triggers from their respective submodules:
 *
 * const {onCall} = require("firebase-functions/v2/https");
 * const {onDocumentWritten} = require("firebase-functions/v2/firestore");
 *
 * See a full list of supported triggers at https://firebase.google.com/docs/functions
 */

const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();
const fcm = admin.messaging();

exports.checkHealth = functions.https.onCall(async (data, context) => {
  return "The function is online";
});


exports.createUser = functions.https.onCall(async (data, context) => {
  const email = data.email;
  const password = data.password;

  try {
    const userRecord = await admin.auth().createUser({
      email: email,
      emailVerified: false,
      password: password,
      disabled: false,
    });

    return { status: "success", uid: userRecord.uid };
  } catch (error) {
    console.error("Error creating user:", error);
    return { status: "error", message: error.message };
  }
});

/*
exports.updateUserPassword = functions.https.onCall(async (data, context) => {
  const { email, newPassword } = data;

  if (!email || !newPassword) {
    throw new functions.https.HttpsError('invalid-argument', 'The function must be called with email and newPassword arguments.');
  }

  if (newPassword.length < 6) {
    throw new functions.https.HttpsError('invalid-argument', 'The password must be at least 6 characters long.');
  }

  try {
    const userRecord = await admin.auth().getUserByEmail(email);
    await admin.auth().updateUser(userRecord.uid, { password: newPassword });
    return { message: 'Password updated successfully.' };
  } catch (error) {
    if (error.code === 'auth/user-not-found') {
      throw new functions.https.HttpsError('not-found', 'User not found.');
    } else if (error.code === 'auth/invalid-email') {
      throw new functions.https.HttpsError('invalid-argument', 'Invalid email address.');
    } else {
      throw new functions.https.HttpsError('unknown', error.message, error);
    }
  }
});
*/


exports.updateUserPassword = functions.https.onCall(async (data, context) => {
  const { email, newPassword } = data;

  try {
    // Get the user by email
    const userRecord = await admin.auth().getUserByEmail(email);

    // Update the user's password
    await admin.auth().updateUser(userRecord.uid, {
      password: newPassword,
    });

    return { success: true, message: 'Password updated successfully.' };
  } catch (error) {
    console.error('Error updating user password:', error);
    return { success: false, error: error.message };
  }
});


const firestore = admin.firestore();

exports.cleanupOldDocuments = functions.pubsub.schedule('every 24 hours').onRun(async (context) => {
  const yesterday = admin.firestore.Timestamp.fromDate(new Date(Date.now() - 1 * 24 * 60 * 60 * 1000));
  const twoDaysAgo = admin.firestore.Timestamp.fromDate(new Date(Date.now() - 2 * 24 * 60 * 60 * 1000));
  const thirtyDaysAgo = admin.firestore.Timestamp.fromDate(new Date(Date.now() - 30 * 24 * 60 * 60 * 1000));

  // Cleanup for the `reservations` collection
  const reservationsRef = firestore.collection('reservations');
  const reservationsSnapshot = await reservationsRef.where('finishTimestamp', '<', yesterday).get();

  reservationsSnapshot.forEach((doc) => {
    doc.ref.delete().then(() => {
      console.log(`Reservation with ID ${doc.id} deleted`);
    }).catch((error) => {
      console.error(`Error deleting reservation: ${error}`);
    });
  });

  // Cleanup for the `utilities` collection
  const utilitiesRef = firestore.collection('utilities');
  const utilitiesSnapshot = await utilitiesRef.where('finishDate', '<', twoDaysAgo).get();

  utilitiesSnapshot.forEach((doc) => {
    doc.ref.delete().then(() => {
      console.log(`Utility document with ID ${doc.id} deleted`);
    }).catch((error) => {
      console.error(`Error deleting utility document: ${error}`);
    });
  });

  // Cleanup for the `messages` collection
  const messagesRef = firestore.collection('messages');
  const messagesSnapshot = await messagesRef.where('timestamp', '<', thirtyDaysAgo).get();

  messagesSnapshot.forEach((doc) => {
    doc.ref.delete().then(() => {
      console.log(`Message with ID ${doc.id} deleted`);
    }).catch((error) => {
      console.error(`Error deleting message: ${error}`);
    });
  });

  console.log('Daily cleanup function completed.');
  return null;
});

exports.sendCustomNotification = functions.https.onCall(async (data, context) => {
  const token = data.token; // The FCM token to send the notification to
  const title = data.title; // The title of the notification
  const message = data.message; // The text/content of the notification

  try {
    // Construct the notification payload
    const payload = {
      notification: {
        title: title,
        body: message,
      },
      token: token,
    };

    // Send the notification using FCM
    await admin.messaging().send(payload);

    return { success: true, message: 'Notification sent successfully' };
  } catch (error) {
    console.error("Error sending notification:", error);
    return { success: false, error: error.message };
  }
});

// Create and deploy your first functions
// https://firebase.google.com/docs/functions/get-started

// exports.helloWorld = onRequest((request, response) => {
//   logger.info("Hello logs!", {structuredData: true});
//   response.send("Hello from Firebase!");
// });
