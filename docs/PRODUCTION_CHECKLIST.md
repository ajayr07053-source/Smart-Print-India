# Production Readiness Checklist

## Added to this repository
- Hindi/English customer, retailer and admin prototype screens.
- ₹5 customer price, ₹4 retailer allocation and ₹1 platform commission.
- Server-side quote endpoint with page-count validation and integer-paise calculations.
- Initial PostgreSQL/Supabase schema with RLS enabled and no direct client payment/ledger write policies.
- Demo-only behavior; no fake payment success or print dispatch.

## Still required before real customers can use it
1. Create a Supabase project and apply the migration in supabase/migrations.
2. Configure Supabase Auth, verified phone/email, role assignment, shop onboarding and secure admin bootstrap.
3. Create a private storage bucket; add signed uploads, MIME sniffing, file-size limits, malware scanning, retention and deletion.
4. Add trusted PDF/image processing for real page counts, thumbnails, crop/rotate/reorder and print validation. Never trust a client-supplied page count.
5. Select an Indian payment provider, complete business KYC, configure UPI, webhook signing secret and settlement model.
6. Verify signed provider webhooks against raw request bodies. Only captured payments can move an order to paid.
7. Confirm the provider supports the ₹4/₹1 marketplace settlement. If not, use a compliant ledger and scheduled settlement; do not promise instant split payouts.
8. Build and sign a Windows print agent and Android print bridge. Pair devices with revocable tokens; dispatch only paid orders.
9. Add notifications, retries, dead-letter handling, refunds/reversals and reconciliation.
10. Add automated tests, dependency/security scans, rate limits, backups, monitoring, privacy policy, terms and incident runbook.
11. Deploy to hosting, configure domain, HTTPS, secrets and database backups. Run staging tests before public launch.

## External accounts / user actions required
- Supabase account and project.
- Payment gateway account with completed KYC and webhook configuration.
- Hosting account (Vercel or equivalent) and domain when ready.
- Windows computer / supported Android device and actual printer models for compatibility testing.
- GitHub sign-in in the browser is required to change repository visibility to Private. The current GitHub file-write connector cannot change repository visibility.

## Security rules
- Never put provider secrets or Supabase service-role keys in client code or GitHub.
- Never trust payment screenshots or browser redirects as payment proof.
- Store money as integer paise; make webhook and ledger writes idempotent.
- Keep audit trails for payment, refund and print lifecycle events.
