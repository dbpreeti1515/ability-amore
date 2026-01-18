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
// EMAIL TEMPLATE - Ability Amore Brand Design
// Supports both Light and Dark mode
// ============================================

const getWelcomeEmailHtml = (name) => {
    const safeName = sanitizeName(name);
    const displayName = safeName || "friend";
    const currentYear = new Date().getFullYear();

    return `<!DOCTYPE html>
<html lang="en" xmlns:v="urn:schemas-microsoft-com:vml" xmlns:o="urn:schemas-microsoft-com:office:office">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="color-scheme" content="light dark">
  <meta name="supported-color-schemes" content="light dark">
  <title>Welcome to Ability Amore</title>
  <style>
    :root {
      color-scheme: light dark;
      supported-color-schemes: light dark;
    }
    
    @media (prefers-color-scheme: dark) {
      .email-bg { background-color: #1a1a1a !important; }
      .email-card { background-color: #2d2d2d !important; }
      .text-dark { color: #f5f5f5 !important; }
      .text-muted { color: #b0b0b0 !important; }
      .quote-box { background-color: #3a3a3a !important; border-color: #444 !important; }
      .quote-box p, .quote-box span { color: #e0e0e0 !important; }
      .feature-card { background-color: #363636 !important; }
      .footer-bg { background: #3a3a3a !important; }
      .link-muted { color: #aaa !important; }
    }
  </style>
</head>
<body class="email-bg" style="margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; background-color: #FFF5F7;">
  <table role="presentation" style="width: 100%; border-collapse: collapse;">
    <tr>
      <td align="center" style="padding: 40px 16px;">
        <table role="presentation" class="email-card" style="width: 100%; max-width: 560px; border-collapse: collapse; background-color: #ffffff; border-radius: 16px;">
          
          <!-- Logo Section -->
          <tr>
            <td style="padding: 32px 32px 20px 32px; text-align: center; border-bottom: 1px solid #f0f0f0;">
              <img src="https://firebasestorage.googleapis.com/v0/b/abilityamore-c9ad6.appspot.com/o/logo.png?alt=media&token=b3716b2c-ad21-4014-9e79-b3b2036fae47" alt="Ability Amore" style="max-width: 180px; height: auto;" />
            </td>
          </tr>
          
          <!-- Welcome Message -->
          <tr>
            <td style="padding: 32px 32px 24px 32px;">
              <h1 class="text-dark" style="margin: 0 0 8px 0; color: #222; font-size: 26px; font-weight: 600; text-align: center;">
                Welcome, ${displayName}! 💕
              </h1>
              <p class="text-muted" style="margin: 0; font-size: 15px; color: #666; text-align: center; line-height: 1.5;">
                You've joined a community that celebrates you
              </p>
            </td>
          </tr>
          
          <!-- Main Content -->
          <tr>
            <td style="padding: 0 32px 24px 32px;">
              
              <!-- Quote Box - Using neutral colors for both modes -->
              <table role="presentation" style="width: 100%; border-collapse: collapse; margin-bottom: 24px;">
                <tr>
                  <td class="quote-box" style="padding: 20px; background-color: #f8f8f8; border-radius: 12px; border: 1px solid #eee;">
                    <p style="margin: 0; font-size: 15px; line-height: 1.6; color: #333; text-align: center;">
                      We believe <strong style="color: #E91E63;">everyone deserves love and genuine connection</strong>.<br>
                      <span style="color: #555;">Our inclusive community celebrates all abilities.</span>
                    </p>
                  </td>
                </tr>
              </table>
              
              <!-- Getting Started -->
              <p class="text-dark" style="margin: 0 0 16px 0; font-size: 14px; font-weight: 600; color: #333; text-transform: uppercase; letter-spacing: 0.5px;">
                Get Started
              </p>
              
              <!-- Feature List - Simple -->
              <table role="presentation" style="width: 100%; border-collapse: collapse;">
                <tr>
                  <td class="feature-card" style="padding: 14px 16px; background-color: #FAFAFA; border-radius: 10px;">
                    <table role="presentation" style="width: 100%; border-collapse: collapse;">
                      <tr>
                        <td style="width: 36px; vertical-align: middle;">
                          <span style="font-size: 20px;">✨</span>
                        </td>
                        <td style="vertical-align: middle;">
                          <span class="text-dark" style="font-size: 15px; color: #333;"><strong>Complete your profile</strong> – share your story</span>
                        </td>
                      </tr>
                    </table>
                  </td>
                </tr>
                <tr><td style="height: 8px;"></td></tr>
                <tr>
                  <td class="feature-card" style="padding: 14px 16px; background-color: #FAFAFA; border-radius: 10px;">
                    <table role="presentation" style="width: 100%; border-collapse: collapse;">
                      <tr>
                        <td style="width: 36px; vertical-align: middle;">
                          <span style="font-size: 20px;">📸</span>
                        </td>
                        <td style="vertical-align: middle;">
                          <span class="text-dark" style="font-size: 15px; color: #333;"><strong>Add photos</strong> – let others see the real you</span>
                        </td>
                      </tr>
                    </table>
                  </td>
                </tr>
                <tr><td style="height: 8px;"></td></tr>
                <tr>
                  <td class="feature-card" style="padding: 14px 16px; background-color: #FAFAFA; border-radius: 10px;">
                    <table role="presentation" style="width: 100%; border-collapse: collapse;">
                      <tr>
                        <td style="width: 36px; vertical-align: middle;">
                          <span style="font-size: 20px;">💬</span>
                        </td>
                        <td style="vertical-align: middle;">
                          <span class="text-dark" style="font-size: 15px; color: #333;"><strong>Start connecting</strong> – find your match</span>
                        </td>
                      </tr>
                    </table>
                  </td>
                </tr>
              </table>
              
              <!-- CTA Button -->
              <table role="presentation" style="width: 100%; border-collapse: collapse; margin-top: 28px;">
                <tr>
                  <td align="center">
                    <a href="https://abilityamore.com.au" style="display: inline-block; padding: 14px 40px; background-color: #E91E63; color: #ffffff; text-decoration: none; font-size: 15px; font-weight: 600; border-radius: 8px;">Open Ability Amore</a>
                  </td>
                </tr>
              </table>
            </td>
          </tr>
          
          <!-- Footer -->
          <tr>
            <td class="footer-bg" style="padding: 24px 32px; background: linear-gradient(135deg, #FFF0F5 0%, #FCE4EC 100%); border-radius: 0 0 16px 16px; text-align: center;">
              <p style="margin: 0 0 12px 0; font-size: 15px; color: #E91E63; font-weight: 600;">
                With love,<br>The Ability Amore Team 💕
              </p>
              <p class="text-muted" style="margin: 0 0 8px 0; font-size: 12px; color: #888;">
                Questions? <a href="mailto:info@abilityamore.com.au" style="color: #E91E63; text-decoration: none;">info@abilityamore.com.au</a>
              </p>
              <p style="margin: 0; font-size: 11px; color: #aaa;">
                &copy; ${currentYear} Ability Amore&trade; &nbsp;|&nbsp; 
                <a href="https://abilityamore.com.au/privacy-policy" class="link-muted" style="color: #999; text-decoration: none;">Privacy</a> &nbsp;|&nbsp; 
                <a href="https://abilityamore.com.au/terms-and-condition" class="link-muted" style="color: #999; text-decoration: none;">Terms</a>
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
    const displayName = sanitizeName(name) || "friend";
    return `Welcome to Ability Amore! 💕

Hey ${displayName}! 🌟

We're absolutely over the moon to welcome you to Ability Amore! You've taken a beautiful first step towards finding meaningful connections in a community that truly celebrates you for who you are.

At Ability Amore, we believe that everyone deserves love, friendship, and genuine connection. Our inclusive community is built on respect, understanding, and celebrating all abilities.

Here's how to make the most of your journey:

✨ Complete Your Profile
Share your story, interests, and what makes you unique!

📸 Add Photos & Video Intro  
Show your personality with photos and a video introduction!

💬 Start Connecting
Browse profiles, send likes, and start meaningful conversations!

🛡️ Stay Safe & Supported
Our community is moderated and secure. We're always here to help!

Whether you're looking for friendship, companionship, or love, you've found a home where you'll be understood, valued, and celebrated.

With love and warm hugs,
The Ability Amore Team 💕

---
Need help? Contact us at info@abilityamore.com.au
Visit us: https://abilityamore.com.au

© ${new Date().getFullYear()} Ability Amore. All rights reserved.`;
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
