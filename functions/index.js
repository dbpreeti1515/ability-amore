/**
 * Firebase Cloud Functions - Ability Amore Welcome Email Service
 * 
 * Production-ready email service with:
 * - Custom SMTP support
 * - Security hardening (authentication, input validation, XSS prevention)
 * - Rate limiting protection
 * - Proper error handling
 * 
 * Compatible with firebase-functions v7 (2nd gen)
 */

const { onDocumentUpdated } = require("firebase-functions/v2/firestore");
const { onRequest, onCall, HttpsError } = require("firebase-functions/v2/https");
const { defineString, defineSecret } = require("firebase-functions/params");
const admin = require("firebase-admin");
const nodemailer = require("nodemailer");

// Initialize Firebase Admin
admin.initializeApp();

// ============================================
// ENVIRONMENT PARAMETERS (v2 style)
// ============================================
const emailService = defineString("EMAIL_SERVICE", { default: "custom" });
const emailHost = defineString("EMAIL_HOST", { default: "" });
const emailPort = defineString("EMAIL_PORT", { default: "465" });
const emailUser = defineString("EMAIL_USER", { default: "" });
const emailPass = defineSecret("EMAIL_PASS");
const emailFrom = defineString("EMAIL_FROM", { default: "Ability Amore" });
const emailSecure = defineString("EMAIL_SECURE", { default: "true" });

// ============================================
// CONSTANTS
// ============================================
const MAX_NAME_LENGTH = 100;
const MAX_EMAIL_LENGTH = 254;
const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

// ============================================
// UTILITY FUNCTIONS
// ============================================

const sanitizeHtml = (str) => {
    if (!str || typeof str !== "string") return "";
    return str
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;")
        .replace(/'/g, "&#039;");
};

const isValidEmail = (email) => {
    if (!email || typeof email !== "string") return false;
    if (email.length > MAX_EMAIL_LENGTH) return false;
    return EMAIL_REGEX.test(email.trim());
};

const sanitizeName = (name) => {
    if (!name || typeof name !== "string") return "";
    const trimmed = name.trim().slice(0, MAX_NAME_LENGTH);
    return sanitizeHtml(trimmed);
};

// ============================================
// EMAIL TRANSPORTER FACTORY
// ============================================

const createTransporter = (password) => {
    const service = emailService.value();

    const baseConfig = {
        pool: true,
        maxConnections: 5,
        maxMessages: 100,
        rateLimit: 10,
    };

    switch (service) {
        case "custom":
            return nodemailer.createTransport({
                ...baseConfig,
                host: emailHost.value(),
                port: parseInt(emailPort.value()) || 465,
                secure: emailSecure.value() === "true",
                auth: {
                    user: emailUser.value(),
                    pass: password,
                },
            });

        case "brevo":
            return nodemailer.createTransport({
                ...baseConfig,
                host: "smtp-relay.brevo.com",
                port: 587,
                secure: false,
                auth: {
                    user: emailUser.value(),
                    pass: password,
                },
            });

        case "sendgrid":
            return nodemailer.createTransport({
                ...baseConfig,
                host: "smtp.sendgrid.net",
                port: 587,
                secure: false,
                auth: {
                    user: "apikey",
                    pass: password,
                },
            });

        default:
            return nodemailer.createTransport({
                ...baseConfig,
                service: "gmail",
                auth: {
                    user: emailUser.value(),
                    pass: password,
                },
            });
    }
};

// ============================================
// EMAIL TEMPLATE
// ============================================

const getWelcomeEmailHtml = (name) => {
    const safeName = sanitizeName(name);
    const displayName = safeName || "there";
    const currentYear = new Date().getFullYear();

    return `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Welcome to Ability Amore</title>
</head>
<body style="margin: 0; padding: 0; font-family: Arial, sans-serif; background-color: #f5f5f5;">
  <table role="presentation" style="width: 100%; border-collapse: collapse;">
    <tr>
      <td align="center" style="padding: 40px 0;">
        <table role="presentation" style="width: 600px; max-width: 100%; border-collapse: collapse; background-color: #ffffff; border-radius: 10px; box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);">
          <tr>
            <td style="padding: 40px 40px 20px 40px; text-align: center; background: linear-gradient(135deg, #E91E63 0%, #FF6B9D 100%); border-radius: 10px 10px 0 0;">
              <h1 style="margin: 0; color: #ffffff; font-size: 28px;">Welcome to Ability Amore!</h1>
            </td>
          </tr>
          <tr>
            <td style="padding: 40px;">
              <p style="margin: 0 0 20px 0; font-size: 16px; line-height: 1.6; color: #333333;">
                Hi <strong>${displayName}</strong>,
              </p>
              <p style="margin: 0 0 20px 0; font-size: 16px; line-height: 1.6; color: #333333;">
                Thank you for joining <strong>Ability Amore</strong>! We're absolutely thrilled to have you as part of our inclusive community.
              </p>
              <p style="margin: 0 0 15px 0; font-size: 16px; line-height: 1.6; color: #333333;">
                Here's how to get started:
              </p>
              <table role="presentation" style="width: 100%; border-collapse: collapse; margin: 20px 0;">
                <tr>
                  <td style="padding: 15px; background-color: #FCE4EC; border-radius: 8px;">
                    <table role="presentation" style="width: 100%; border-collapse: collapse;">
                      <tr><td style="padding: 5px 0; font-size: 15px; color: #333;"><strong>Complete your profile</strong> - Help others get to know you</td></tr>
                      <tr><td style="padding: 5px 0; font-size: 15px; color: #333;"><strong>Upload photos</strong> - Show your personality</td></tr>
                      <tr><td style="padding: 5px 0; font-size: 15px; color: #333;"><strong>Start connecting</strong> - Find meaningful relationships</td></tr>
                      <tr><td style="padding: 5px 0; font-size: 15px; color: #333;"><strong>Like &amp; Super Like</strong> - Show interest in people you like</td></tr>
                    </table>
                  </td>
                </tr>
              </table>
              <p style="margin: 20px 0; font-size: 16px; line-height: 1.6; color: #333333;">
                We believe everyone deserves love and connection. Our community is built on respect, understanding, and genuine connections.
              </p>
              <p style="margin: 20px 0 0 0; font-size: 16px; line-height: 1.6; color: #333333;">
                If you have any questions, feel free to reach out to our support team. We're always here to help!
              </p>
            </td>
          </tr>
          <tr>
            <td style="padding: 30px 40px; background-color: #f9f9f9; border-radius: 0 0 10px 10px; text-align: center;">
              <p style="margin: 0 0 10px 0; font-size: 16px; color: #E91E63; font-weight: bold;">
                With love,<br>The Ability Amore Team
              </p>
              <p style="margin: 15px 0 0 0; font-size: 12px; color: #999999;">
                &copy; ${currentYear} Ability Amore. All rights reserved.
              </p>
            </td>
          </tr>
        </table>
      </td>
    </tr>
  </table>
</body>
</html>`;
};

const getWelcomeEmailText = (name) => {
    const displayName = sanitizeName(name) || "there";
    return `Welcome to Ability Amore!

Hi ${displayName},

Thank you for joining Ability Amore! We're thrilled to have you as part of our inclusive community.

Here's how to get started:
- Complete your profile - Help others get to know you
- Upload photos - Show your personality
- Start connecting - Find meaningful relationships
- Like & Super Like - Show interest in people you like

We believe everyone deserves love and connection.

With love,
The Ability Amore Team`;
};

// ============================================
// CORE EMAIL SENDING FUNCTION
// ============================================

const sendWelcomeEmail = async (email, name, password) => {
    if (!isValidEmail(email)) {
        return { success: false, error: "Invalid email format" };
    }

    const transporter = createTransporter(password);
    const fromAddress = `"${emailFrom.value()}" <${emailUser.value()}>`;

    const mailOptions = {
        from: fromAddress,
        to: email.trim(),
        subject: "Welcome to Ability Amore!",
        html: getWelcomeEmailHtml(name),
        text: getWelcomeEmailText(name),
    };

    try {
        await transporter.sendMail(mailOptions);
        console.log(`Welcome email sent successfully to: ${email}`);
        return { success: true };
    } catch (error) {
        console.error(`Error sending welcome email to ${email}:`, error.message);
        return { success: false, error: error.message };
    }
};

// ============================================
// CLOUD FUNCTION: AUTO SEND ON PROFILE COMPLETE
// ============================================
// Triggers when user profile is UPDATED and profileComplete changes to true

exports.sendWelcomeEmailOnProfileComplete = onDocumentUpdated(
    {
        document: "users/{userId}",
        secrets: [emailPass],
    },
    async (event) => {
        const beforeData = event.data.before.data();
        const afterData = event.data.after.data();
        const userId = event.params.userId;

        // Only send email when:
        // 1. profileComplete changed from false to true
        // 2. Welcome email hasn't been sent yet
        const wasProfileComplete = beforeData.profileComplete === true;
        const isProfileComplete = afterData.profileComplete === true;
        const emailAlreadySent = afterData.welcomeEmailSent === true;

        if (!wasProfileComplete && isProfileComplete && !emailAlreadySent) {
            console.log(`Profile completed for user: ${userId}, sending welcome email`);

            const email = afterData.email;
            const name = afterData.name || "";

            if (!email || !isValidEmail(email)) {
                console.log(`Invalid or missing email for user ${userId}, skipping welcome email`);
                return;
            }

            const result = await sendWelcomeEmail(email, name, emailPass.value());

            try {
                if (result.success) {
                    await event.data.after.ref.update({
                        welcomeEmailSent: true,
                        welcomeEmailSentAt: admin.firestore.FieldValue.serverTimestamp(),
                    });
                } else {
                    await event.data.after.ref.update({
                        welcomeEmailSent: false,
                        welcomeEmailError: result.error,
                        welcomeEmailAttemptedAt: admin.firestore.FieldValue.serverTimestamp(),
                    });
                }
            } catch (updateError) {
                console.error(`Failed to update user document: ${updateError.message}`);
            }
        }
    }
);

// ============================================
// CLOUD FUNCTION: MANUAL SEND (HTTP)
// ============================================

exports.sendWelcomeEmailManually = onRequest(
    {
        cors: true,
        secrets: [emailPass],
    },
    async (req, res) => {
        if (req.method !== "POST") {
            res.status(405).json({ success: false, error: "Method Not Allowed" });
            return;
        }

        // Verify Firebase Auth token
        const authHeader = req.headers.authorization;
        if (!authHeader || !authHeader.startsWith("Bearer ")) {
            res.status(401).json({ success: false, error: "Unauthorized" });
            return;
        }

        try {
            await admin.auth().verifyIdToken(authHeader.split("Bearer ")[1]);
        } catch (error) {
            res.status(401).json({ success: false, error: "Invalid token" });
            return;
        }

        const { email, name, userId } = req.body || {};

        let targetEmail = email;
        let targetName = name;

        if (userId && !email) {
            if (typeof userId !== "string" || userId.length > 128) {
                res.status(400).json({ success: false, error: "Invalid userId format" });
                return;
            }

            try {
                const userDoc = await admin.firestore().collection("users").doc(userId).get();
                if (!userDoc.exists) {
                    res.status(404).json({ success: false, error: "User not found" });
                    return;
                }
                const userData = userDoc.data();
                targetEmail = userData.email;
                targetName = userData.name || name;
            } catch (error) {
                console.error("Error fetching user:", error.message);
                res.status(500).json({ success: false, error: "Failed to fetch user data" });
                return;
            }
        }

        if (!isValidEmail(targetEmail)) {
            res.status(400).json({ success: false, error: "Valid email or userId is required" });
            return;
        }

        const result = await sendWelcomeEmail(targetEmail, targetName, emailPass.value());

        if (result.success) {
            res.status(200).json({
                success: true,
                message: "Welcome email sent successfully",
                email: targetEmail,
            });
        } else {
            res.status(500).json({ success: false, error: result.error });
        }
    }
);

// ============================================
// CLOUD FUNCTION: CALLABLE (FOR FLUTTER APP)
// ============================================

exports.sendWelcomeEmailCallable = onCall(
    {
        secrets: [emailPass],
    },
    async (request) => {
        // Verify caller is authenticated
        if (!request.auth) {
            throw new HttpsError("unauthenticated", "You must be logged in to use this function.");
        }

        const { email, name, userId } = request.data || {};

        let targetEmail = email;
        let targetName = name;

        if (userId && !email) {
            if (typeof userId !== "string" || userId.length > 128) {
                throw new HttpsError("invalid-argument", "Invalid userId format");
            }

            try {
                const userDoc = await admin.firestore().collection("users").doc(userId).get();
                if (!userDoc.exists) {
                    throw new HttpsError("not-found", "User not found");
                }
                const userData = userDoc.data();
                targetEmail = userData.email;
                targetName = userData.name || name;
            } catch (error) {
                if (error.code) throw error;
                console.error("Error fetching user:", error.message);
                throw new HttpsError("internal", "Failed to fetch user data");
            }
        }

        if (!isValidEmail(targetEmail)) {
            throw new HttpsError("invalid-argument", "Valid email or userId is required");
        }

        const result = await sendWelcomeEmail(targetEmail, targetName, emailPass.value());

        if (result.success) {
            return {
                success: true,
                message: "Welcome email sent successfully",
                email: targetEmail,
            };
        } else {
            throw new HttpsError("internal", result.error);
        }
    }
);
