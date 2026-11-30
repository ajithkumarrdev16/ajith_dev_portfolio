const { onDocumentCreated } = require('firebase-functions/v2/firestore');
const { defineSecret, defineString } = require('firebase-functions/params');
const nodemailer = require('nodemailer');

const smtpUser = defineString('SMTP_USER', {
  default: 'ajithkumar.rdev16@gmail.com',
});
const smtpPass = defineSecret('SMTP_PASS');

exports.sendPortfolioInquiryEmail = onDocumentCreated(
  {
    document: 'portfolio_inquiries/{inquiryId}',
    region: 'asia-south1',
    secrets: [smtpPass],
  },
  async (event) => {
    const data = event.data?.data();
    if (!data) return;

    const recipient = smtpUser.value();
    const transporter = nodemailer.createTransport({
      service: 'gmail',
      auth: {
        user: recipient,
        pass: smtpPass.value(),
      },
    });

    await transporter.sendMail({
      from: `"Portfolio Contact" <${recipient}>`,
      to: recipient,
      replyTo: `"${data.name}" <${data.email}>`,
      subject: `[Portfolio Inquiry] ${data.subject}`,
      text: [
        `Name: ${data.name}`,
        `Email: ${data.email}`,
        `Platform: ${data.platform || 'unknown'}`,
        '',
        data.message,
      ].join('\n'),
    });
  },
);
