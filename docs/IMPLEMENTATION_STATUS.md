# Smart Print India - next implementation steps

## Customer experience
- No customer account. QR slug identifies the shop; order tracking uses an unguessable public token.
- Shop form supports PDF/image selection, PDF page counting, copies, paper size, colour, simplex/duplex, orientation, page range and note.
- Current UI is a front-end preview only. Do not accept real documents until Supabase private storage and server-side order creation are configured.

## Secure backend still required
1. Create a dedicated Supabase project for Smart Print India. Do not reuse the user's unrelated SIF or AI Seller Manager projects.
2. Apply migrations 0001-0003 after review.
3. Configure a private Storage bucket. Upload via server-issued signed upload URLs; validate MIME by file signature, size, PDF page count and malware scanning server-side.
4. Add server-only service key to Vercel environment variables. Never expose it with NEXT_PUBLIC_ prefix or commit it.
5. Add rate-limited order creation, public-token tracking, shop-scoped retailer access, signed download for printer agent, cleanup job and audit logging.
6. Add refund-request endpoints and notification providers only after verified contact channels are configured.

## Settlement ledger
- Each completed paid order must create idempotent ledger rows: retailer 400 paise/page and platform 100 paise/page.
- Current schema supports provider-neutral vendor references and split records. No money moves until provider marketplace split is approved and verified webhooks are integrated.
- Never mark a payment as paid based on browser redirect or screenshot.

## Printer automation
- A signed Windows tray agent must be paired to one shop using a revocable one-time pairing code.
- Agent polls/claims jobs only for its shop, downloads files using short-lived signed URLs, prints using mapped local printer settings and reports completion/failure.
- Only server-confirmed paid jobs may auto-print once payment is enabled. Until then, use an explicit retailer-approved test mode.

## Legal launch checklist
- Replace draft placeholders with proprietor's legal name, registered business/contact address, support email/phone and grievance contact.
- Confirm retention duration, deletion schedule, vendor data processors, refund SLA and applicable tax language with a qualified reviewer.
