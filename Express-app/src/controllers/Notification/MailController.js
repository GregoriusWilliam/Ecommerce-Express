const formatRupiah = (amount) => {
  return 'Rp ' + Number(amount).toLocaleString('id-ID', { minimumFractionDigits: 0 });
};
const { sendMail } = require('../../utils/mailer');
const { generateDocument } = require('../../utils/googleDocs');


const generateAndSendInvoice = async (order, user) => {
  try {
    const variables = {
      customer_name: user.user_name || user.full_name || user.name,
      customer_email: user.user_email || user.email,
      order_id: order.order_uuid || order.order_id,
      total_amount: formatRupiah(order.total_amount),
      date: new Date().toLocaleDateString('id-ID')
    };
    const fileName = `Invoice_${variables.order_id}_${variables.customer_name}`;
    const templateId = process.env.GOOGLE_INVOICE_TEMPLATE_ID;
    const invoiceUrl = await generateDocument(templateId, variables, fileName);
    const html = `
      <div style="font-family:sans-serif;max-width:480px;margin:auto;padding:24px;border:1px solid #eee;border-radius:8px;">
        <h2 style="color:#2d8cf0;">Thank you, ${variables.customer_name}!</h2>
        <p>Your payment has been received. Here is your invoice:</p>
        <table style="width:100%;margin:16px 0;">
          <tr><td><b>Order ID</b></td><td>${variables.order_id}</td></tr>
          <tr><td><b>Total</b></td><td>${variables.total_amount}</td></tr>
          <tr><td><b>Date</b></td><td>${variables.date}</td></tr>
        </table>
        <p><a href="${invoiceUrl}" target="_blank" style="color:#2d8cf0;">View Invoice</a></p>
        <p style="font-size:12px;color:#888;">Greg Shop &copy; ${new Date().getFullYear()}</p>
      </div>
    `;
    await sendMail(variables.customer_email, 'Your Invoice', html);
    console.log(`Invoice email sent to ${variables.customer_email}`);
  } catch (e) {
    console.error('Failed to generate/send invoice:', e.message);
  }
};



const sendOrderConfirmation = async (order, user) => {
  const html = `
    <div style="font-family:sans-serif;max-width:480px;margin:auto;padding:24px;border:1px solid #eee;border-radius:8px;">
      <h2 style="color:#2d8cf0;">Thank you, ${user.user_name || user.full_name || user.name}!</h2>
      <p>Your order has been received.</p>
      <table style="width:100%;margin:16px 0;">
        <tr><td><b>Order ID</b></td><td>${order.order_uuid}</td></tr>
        <tr><td><b>Total</b></td><td>${formatRupiah(order.total_amount)}</td></tr>
      </table>
      <p>We will process your order soon.</p>
      <p style="font-size:12px;color:#888;">Greg Shop &copy; ${new Date().getFullYear()}</p>
    </div>
  `;
  try {
    await sendMail(user.user_email || user.email, 'Your Order Confirmation', html);
  } catch (e) {
    console.error('Failed to send order confirmation email:', e.message);
  }
};

const sendResetPassword = async (user, resetToken) => {
  const resetUrl = `${process.env.FRONTEND_URL }/reset-password?token=${resetToken}`;
  const html = `
    <div style="font-family:sans-serif;max-width:480px;margin:auto;padding:24px;border:1px solid #eee;border-radius:8px;">
      <h2 style="color:#2d8cf0;">Reset Password</h2>
      <p>Hello ${user.user_name || user.full_name || user.name},</p>
      <p>Please click the button below to reset your password:</p>
      <a href="${resetUrl}" style="display:inline-block;padding:12px 24px;background:#2d8cf0;color:#fff;text-decoration:none;border-radius:4px;margin:16px 0;">Reset Password</a>
      <p>If you did not request a password reset, please ignore this email.</p>
      <p style="font-size:12px;color:#888;">Greg Shop &copy; ${new Date().getFullYear()}</p>
    </div>
  `;
  try {
    await sendMail(user.user_email || user.email, 'Reset Your Account Password', html);
  } catch (e) {
    console.error('Failed to send reset password email:', e.message);
  }
};

const sendResetPasswordOTP = async (user, otp) => {
  const html = `
    <div style="font-family:sans-serif;max-width:480px;margin:auto;padding:24px;border:1px solid #eee;border-radius:8px;">
      <h2 style="color:#2d8cf0;">Reset Password OTP</h2>
      <p>Hello ${user.user_name || user.full_name || user.name},</p>
      <p>Your OTP code for password reset is:</p>
      <div style="font-size:2rem;font-weight:bold;margin:16px 0;letter-spacing:4px;">${otp}</div>
      <p>This code is valid for 10 minutes. If you did not request a password reset, please ignore this email.</p>
      <p style="font-size:12px;color:#888;">Greg Shop &copy; ${new Date().getFullYear()}</p>
    </div>
  `;
  try {
    await sendMail(user.user_email || user.email, 'Your OTP for Password Reset', html);
  } catch (e) {
    console.error('Failed to send OTP email:', e.message);
  }
};

module.exports = { sendOrderConfirmation, sendResetPassword, sendResetPasswordOTP, generateAndSendInvoice };
