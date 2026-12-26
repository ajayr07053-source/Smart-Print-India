# Production Readiness Checklist

## Added to this repository
- Hindi/English customer, retailer and admin prototype screens.
- ₹5 customer price, ₹4 retailer allocation and ₹1 platform gross commission.
- Server-side quote endpoint with page-count validation and integer-paise calculations.
- Initial PostgreSQL/Supabase schema with RLS enabled and no direct client payment/ledger write policies.
- Payment and printer security/architecture specifications.
- Demo-only behavior; no fake payment success or print dispatch.

## Payment provider decision
- Primary candidate: Cashfree Payment Gateway + Easy Split, subject to underwriting/approval and written confirmation that the print-shop marketplace model is eligible.
- Razorpay Route is a fallback only if the platform meets current Route eligibility requirements and receives approval. Do not assume access.
- Payment provider fees, transfer fees and GST must be included in unit economics; ₹1/page is gross platform commission, not net profit.
- See docs/PAYMENTS_SPEC.md and docs/CASHFREE_EASY_SPLIT_PLAN.md.

## Still required before real customers can use it
1. Create a Supabase project and apply the migrations after review.
2. Configure Supabase Auth, verified phone/email, role assignment, shop onboarding and secure admin bootstrap.
3. Create a private storage bucket; add signed uploads, MIME sniffing, file-size limits, malware scanning, retention and deletion.
4. Add trusted PDF/image processing for real page counts, thumbnails, crop/rotate/reorder and print validation. Never trust a client-supplied page count.
5. Apply for Cashfree Payment Gateway + Easy Split; complete business KYC and get written approval for vendor split settlements. If unavailable, evaluate Razorpay Route eligibility or a compliant alternative.
6. Configure provider checkout, UPI and webhook signing secret using deployment secrets. Never commit keys or ask the user to paste them in chat.
7. Verify signed provider webhooks against raw request bodies. Only captured payments can move an order to paid.
8. Implement provider vendor onboarding, retailer KYC, bank/UPI destination verification, split transfers, reversals and reconciliation.
9. Build and sign a Windows print agent and Android print bridge. Pair devices with revocable tokens; dispatch only paid orders.
10. Add notifications, retries, dead-letter handling, refunds/reversals and settlement exception handling.
11. Add automated tests, dependency/security scans, rate limits, backups, monitoring, privacy policy, terms and incident runbook.
12. Deploy to hosting, configure domain, HTTPS, secrets and database backups. Run staging tests before public launch.

## External accounts / user actions required
- Supabase account and project.
- Cashfree business account/application with approved Easy Split capability (or an approved alternative).
- Hosting account (Vercel or equivalent) and domain when ready.
- Windows computer / supported Android device and actual printer models for compatibility testing.
- GitHub sign-in in the browser is required to change repository visibility to Private. The current GitHub file-write connector cannot change repository visibility.

## Security rules
- Never put provider secrets or Supabase service-role keys in client code or GitHub.
- Never trust payment screenshots or browser redirects as payment proof.
- Store money as integer paise; make webhook, split and ledger writes idempotent.
- Keep audit trails for payment, refund and print lifecycle events.
