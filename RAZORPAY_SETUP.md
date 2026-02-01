# Razorpay Payment Integration Guide

## 🎯 Overview

Your AI CV Formatter now has **complete Razorpay payment integration**! Razorpay is the perfect choice for the Indian market, supporting all popular payment methods including UPI, cards, wallets, and net banking.

---

## ✨ Why Razorpay?

✅ **Made for India**: Optimized for Indian payment methods
✅ **UPI Support**: Direct UPI payments (Google Pay, PhonePe, Paytm)
✅ **All Payment Methods**: Cards, Net Banking, Wallets, EMI
✅ **Instant Settlements**: Get paid faster
✅ **Lower Fees**: Competitive pricing for Indian merchants
✅ **Easy KYC**: Simple verification process
✅ **Rupee Native**: No currency conversion needed

---

## 📦 What Was Added

### Backend Components

1. **[razorpay.js](file:///C:/Users/sharif/OneDrive/Pictures/Desktop/ATS/server/config/razorpay.js)** - Razorpay configuration
   - Order creation
   - Payment signature verification
   - Payment fetching
   - Refund functionality
   - Pricing plans in INR (₹99, ₹199, ₹299)

2. **[payment.js](file:///C:/Users/sharif/OneDrive/Pictures/Desktop/ATS/server/routes/payment.js)** - Payment routes
   - `GET /api/payment/pricing` - Get pricing plans
   - `POST /api/payment/create-order` - Create Razorpay order
   - `POST /api/payment/verify-payment` - Verify payment signature
   - `POST /api/payment/webhook` - Handle Razorpay webhooks
   - `GET /api/payment/config` - Get key ID for frontend
   - `POST /api/payment/refund` - Process refunds

### Frontend Components

3. **[PaymentModal.jsx](file:///C:/Users/sharif/OneDrive/Pictures/Desktop/ATS/src/components/PaymentModal.jsx)** - Payment UI
   - Razorpay Checkout integration
   - Form validation (name, email, phone)
   - Dynamic script loading
   - Payment verification
   - Error handling
   - Support for all Indian payment methods

---

## 🔑 Setup Instructions

### Step 1: Create Razorpay Account

1. **Sign up**: Go to https://dashboard.razorpay.com/signup
2. **Choose account type**: 
   - Individual (for solo founders)
   - Proprietorship/Partnership/Company
3. **Complete basic details**:
   - Business name
   - Email
   - Phone number
4. **Activate Test Mode**: You can start testing immediately!

### Step 2: Get API Keys

1. **Login** to Razorpay Dashboard
2. **Navigate** to Settings → API Keys
3. **Generate Test Keys** (for development):
   - Key ID: Starts with `rzp_test_`
   - Key Secret: Click "Generate Test Key"

**Important:** Keep your Key Secret private! Never commit it to Git.

### Step 3: Configure Environment Variables

Edit `server/.env` and add your Razorpay keys:

```bash
# Razorpay Payment (Test Mode)
RAZORPAY_KEY_ID=rzp_test_your_key_id_here
RAZORPAY_KEY_SECRET=your_key_secret_here
RAZORPAY_WEBHOOK_SECRET=your_webhook_secret_here
```

**Example:**
```bash
RAZORPAY_KEY_ID=rzp_test_1234567890abcd
RAZORPAY_KEY_SECRET=abcdefghijklmnopqrstuvwxyz123456
```

### Step 4: Restart Servers

After adding keys, restart both servers:

```bash
# Stop current servers (Ctrl+C in both terminals)

# Terminal 1 - Backend
cd server
npm start

# Terminal 2 - Frontend  
npm start
```

---

## 💳 Testing Payments

### Test Mode Features

In test mode, you can:
- ✅ Test all payment methods
- ✅ No real money is charged
- ✅ Use test cards and UPI IDs
- ✅ Simulate success and failure scenarios

### Test Payment Methods

#### 1. **Test Cards**

| Card Number | Type | Scenario |
|-------------|------|----------|
| `4111 1111 1111 1111` | Visa | ✅ Success |
| `5555 5555 5555 4444` | Mastercard | ✅ Success |
| `3566 0020 2036 0505` | JCB | ✅ Success |
| `4000 0000 0000 0002` | Visa | ❌ Declined |

**For all test cards:**
- **CVV**: Any 3 digits (e.g., 123)
- **Expiry**: Any future date (e.g., 12/25)
- **Name**: Any name

#### 2. **Test UPI**

- **UPI ID**: `success@razorpay`
- **Result**: ✅ Payment succeeds automatically

#### 3. **Test Net Banking**

- Select any bank
- Use credentials: `razorpay` / `razorpay`
- Click "Success" or "Failure" to simulate

#### 4. **Test Wallets**

- Select any wallet (Paytm, PhonePe, etc.)
- Payment succeeds automatically in test mode

---

## 🧪 Testing Flow

### Complete Test Scenario

1. **Visit** http://localhost:3001
2. **Upload** a resume (any PDF/DOCX)
3. **View** analysis results
4. **Click** "Upgrade to Basic - ₹99"
5. **Fill form**:
   - Name: Test User
   - Email: test@example.com
   - Phone: 9876543210
6. **Click** "Pay ₹99"
7. **Razorpay Checkout opens**
8. **Choose payment method**:
   - **UPI**: Enter `success@razorpay`
   - **Card**: Use `4111 1111 1111 1111`, CVV: 123, Expiry: 12/25
   - **Net Banking**: Select any bank, use razorpay/razorpay
9. **Complete payment**
10. **Success!** 🎉

---

## 💰 Pricing Plans

### Basic - ₹99
- Full issue analysis
- All fixes applied
- 1 ATS template
- Unlimited downloads
- Valid for 1 resume

### Pro - ₹199
- Everything in Basic
- 3 job-tailored versions
- 5 ATS templates
- Keyword matcher
- Email support

### Premium - ₹299
- Everything in Pro
- Unlimited job-specific versions
- AI cover letter generator
- LinkedIn profile optimizer
- Priority support
- Valid for 30 days

**To change pricing**, edit `server/config/razorpay.js`:
```javascript
const PRICING_PLANS = {
  basic: {
    price: 9900, // ₹99 in paise (1 rupee = 100 paise)
    // ...
  }
};
```

---

## 🔔 Webhook Setup

Webhooks notify your server about payment events in real-time.

### Local Testing (Development)

For local testing, use **ngrok** to expose your localhost:

1. **Install ngrok**: Download from https://ngrok.com/download

2. **Start your backend** (port 5000)

3. **Run ngrok**:
   ```bash
   ngrok http 5000
   ```

4. **Copy the HTTPS URL** (e.g., `https://abc123.ngrok.io`)

5. **Configure webhook in Razorpay**:
   - Go to: https://dashboard.razorpay.com/app/webhooks
   - Click "Add New Webhook"
   - URL: `https://abc123.ngrok.io/api/payment/webhook`
   - Secret: Generate a random string
   - Events: Select `payment.captured`, `payment.failed`, `order.paid`
   - Save

6. **Add webhook secret to `.env`**:
   ```bash
   RAZORPAY_WEBHOOK_SECRET=your_generated_secret
   ```

### Production Webhook Setup

1. **Deploy your backend** to production
2. **Go to** Razorpay Dashboard → Webhooks
3. **Add webhook**:
   - URL: `https://yourdomain.com/api/payment/webhook`
   - Events: `payment.captured`, `payment.failed`, `order.paid`
   - Generate and save secret
4. **Add secret to production `.env`**

---

## 🎨 Payment Flow Diagram

```mermaid
sequenceDiagram
    participant User
    participant Frontend
    participant Backend
    participant Razorpay

    User->>Frontend: Click "Upgrade to Basic"
    Frontend->>Frontend: Open Payment Modal
    User->>Frontend: Enter details (name, email, phone)
    Frontend->>Backend: POST /api/payment/create-order
    Backend->>Razorpay: Create Order
    Razorpay-->>Backend: Return order_id
    Backend-->>Frontend: Return order details + key_id
    Frontend->>Frontend: Load Razorpay Checkout
    Frontend->>Razorpay: Open checkout with order_id
    User->>Razorpay: Complete payment (UPI/Card/etc)
    Razorpay-->>Frontend: Payment success callback
    Frontend->>Backend: POST /api/payment/verify-payment
    Backend->>Backend: Verify signature
    Backend-->>Frontend: Payment verified
    Frontend->>User: Show success message
    Razorpay->>Backend: Webhook: payment.captured
    Backend->>Backend: Unlock premium features
```

---

## 🔒 Security Features

✅ **Signature Verification**: Every payment is verified using HMAC SHA256
✅ **Webhook Signatures**: Prevents tampering with webhook data
✅ **HTTPS Required**: Production must use SSL
✅ **Test/Live Separation**: Can't mix test and live keys
✅ **PCI Compliance**: Razorpay handles card data securely
✅ **3D Secure**: Built-in fraud protection for cards

---

## 📊 Razorpay Dashboard

Monitor your business at https://dashboard.razorpay.com/

### Key Features:

**Payments Tab:**
- View all transactions
- Filter by status (success/failed)
- Export reports
- Refund payments

**Orders Tab:**
- Track all orders
- See order status
- Link orders to payments

**Customers Tab:**
- View customer details
- Payment history
- Contact information

**Reports Tab:**
- Revenue analytics
- Payment method breakdown
- Success rate tracking
- Settlement reports

**Settlements Tab:**
- Track payouts to your bank
- Settlement schedule
- Transaction fees

---

## 🚀 Going Live

### Step 1: Complete KYC

1. **Go to** Settings → Account & Settings
2. **Submit documents**:
   - PAN Card (mandatory)
   - Bank Account Details
   - Business Proof (GST, Shop Act, etc.)
   - Address Proof
3. **Wait for approval** (usually 24-48 hours)

### Step 2: Activate Live Mode

1. **Generate Live Keys**:
   - Settings → API Keys
   - Click "Generate Live Keys"
   - Copy Key ID and Key Secret

2. **Update `.env`** with live keys:
   ```bash
   RAZORPAY_KEY_ID=rzp_live_your_live_key_id
   RAZORPAY_KEY_SECRET=your_live_key_secret
   ```

3. **Restart servers**

### Step 3: Update Webhooks

1. Create new webhook with production URL
2. Use live mode webhook secret
3. Test with a small live payment

### Step 4: Enable Payment Methods

1. **Go to** Settings → Payment Methods
2. **Enable**:
   - Cards (Visa, Mastercard, RuPay, etc.)
   - UPI
   - Net Banking
   - Wallets (Paytm, PhonePe, etc.)
   - EMI (optional)

---

## 💡 Razorpay Fees

### Standard Pricing (as of 2024)

- **Domestic Cards**: 2% per transaction
- **UPI**: 0% (free until further notice)
- **Net Banking**: 2% per transaction
- **Wallets**: 2% per transaction
- **International Cards**: 3% + ₹2

**Example:**
- Customer pays: ₹99
- Razorpay fee (2%): ₹1.98
- You receive: ₹97.02

**Settlement:** T+3 days (3 working days)

---

## 🐛 Troubleshooting

### "Payment system not configured"

**Solution:**
- Check `RAZORPAY_KEY_ID` and `RAZORPAY_KEY_SECRET` in `server/.env`
- Ensure keys start with `rzp_test_` (test) or `rzp_live_` (live)
- Restart backend server

### "Failed to create order"

**Solution:**
- Verify Razorpay keys are correct
- Check backend console for error messages
- Ensure Razorpay account is active
- Check if test mode is enabled

### Payment modal doesn't open

**Solution:**
- Check browser console for errors
- Verify Razorpay script is loading (check Network tab)
- Ensure no ad blockers are blocking Razorpay
- Try in incognito mode

### "Invalid signature" error

**Solution:**
- Ensure `RAZORPAY_KEY_SECRET` matches the key in dashboard
- Check that order_id, payment_id, and signature are being sent correctly
- Verify no extra spaces in .env file

### Webhook not receiving events

**Solution:**
- Check webhook URL is correct and accessible
- Verify webhook secret matches
- Use ngrok for local testing
- Check Razorpay dashboard → Webhooks → Logs

---

## 📱 Supported Payment Methods

### 1. **UPI** (Most Popular in India)
- Google Pay
- PhonePe
- Paytm
- BHIM
- Any UPI app

### 2. **Cards**
- Visa
- Mastercard
- RuPay
- American Express
- Diners Club

### 3. **Net Banking**
- All major banks (SBI, HDFC, ICICI, Axis, etc.)
- 50+ banks supported

### 4. **Wallets**
- Paytm
- PhonePe
- Mobikwik
- Freecharge
- Airtel Money

### 5. **EMI** (Optional)
- Credit Card EMI
- Debit Card EMI
- Cardless EMI (ZestMoney, etc.)

---

## 🎯 Best Practices

### 1. **Always Verify Signatures**
Never trust payment data without signature verification:
```javascript
const isValid = verifyPaymentSignature(orderId, paymentId, signature);
if (!isValid) {
  // Reject payment
}
```

### 2. **Handle Webhooks**
Use webhooks for reliable payment confirmation:
- Don't rely only on frontend callbacks
- Webhooks are more reliable
- Handle duplicate webhooks (idempotency)

### 3. **Store Payment Records**
Save payment details in database:
- Order ID
- Payment ID
- Amount
- Status
- Customer details
- Timestamp

### 4. **Provide Refunds**
Implement refund functionality:
```javascript
await razorpay.payments.refund(paymentId, {
  amount: 9900 // Full or partial refund
});
```

### 5. **Test Thoroughly**
- Test all payment methods
- Test failure scenarios
- Test refunds
- Test webhooks

---

## 📞 Support & Resources

**Razorpay Documentation**: https://razorpay.com/docs/
**API Reference**: https://razorpay.com/docs/api/
**Support**: https://razorpay.com/support/
**Status Page**: https://status.razorpay.com/

**Integration Guides:**
- Payment Gateway: https://razorpay.com/docs/payments/
- Webhooks: https://razorpay.com/docs/webhooks/
- Testing: https://razorpay.com/docs/payments/payments/test-card-details/

---

## ✅ Integration Checklist

- [x] Install Razorpay package
- [x] Create Razorpay configuration module
- [x] Implement payment routes
- [x] Build payment modal UI
- [x] Integrate with analysis dashboard
- [x] Add signature verification
- [x] Add webhook handling
- [ ] Create Razorpay account
- [ ] Get API keys (test mode)
- [ ] Configure environment variables
- [ ] Test payment flow
- [ ] Set up webhooks (optional for MVP)
- [ ] Complete KYC for live mode
- [ ] Go live!

---

## 🎊 Next Steps

### Immediate (MVP)
1. **Get Razorpay account** (5 minutes)
2. **Add test keys** to `.env`
3. **Restart servers**
4. **Test payment** with test card/UPI

### Phase 2
- [ ] Add database to store payments
- [ ] Implement premium feature unlocking
- [ ] Send confirmation emails
- [ ] Add invoice generation
- [ ] Create admin dashboard

### Phase 3
- [ ] Add subscription plans
- [ ] Implement coupon codes
- [ ] Add EMI options
- [ ] Multi-plan comparison
- [ ] Analytics and reporting

---

**Your Razorpay integration is complete and ready to use!** 🎉

Just create a Razorpay account, add your API keys, and start accepting payments from Indian customers using their preferred payment methods!

**Perfect for the Indian market with UPI, cards, wallets, and net banking support!** 🇮🇳
