# Smart Print India

A bilingual (Hindi/English) responsive prototype for a QR-based print ordering platform.

## Business rules
- Customer price: ₹5 per page.
- Retailer share: ₹4 per page.
- Platform share: ₹1 per page.
- Customer flow: scan a shop QR → upload documents → review → pay → print (payment and printing are intentionally disabled in this prototype).

## Run locally

```bash
npm install
npm run dev
```

Open http://localhost:3000.

## Current scope
- Customer, retailer and admin preview panels.
- File selection and estimated price calculation.
- Explicit demo-only order preview.
- No real payment, wallet transfer, persistent upload storage, or printer dispatch.

## Production work still required
1. Add authentication and role-based authorization.
2. Add PostgreSQL schema and shop-specific QR routing.
3. Add secure document storage, PDF parsing, page count, preview, crop/rotate/reorder.
4. Integrate a payment provider and verify signed webhooks server-side. Never trust client payment status or screenshots.
5. Implement a ledger for ₹4 retailer / ₹1 platform allocation and provider-compliant settlement.
6. Build a signed printer agent for Windows and supported Android devices; dispatch only after verified payment.
7. Add audit logs, rate limits, retention controls, tests, monitoring and backups.

## Environment
Copy `.env.example` to `.env.local` and fill values only after choosing providers. Never commit secrets.
