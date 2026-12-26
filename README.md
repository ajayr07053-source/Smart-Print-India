# Smart Print India

Bilingual Hindi/English QR-based print-order platform prototype.

## Business rules
- Customer price: ₹5 per page.
- Retailer allocation: ₹4 per page.
- Platform commission: ₹1 per page.
- All money calculations use integer paise in the quote utility.

## Run locally

```bash
npm install
npm run dev
```

Open http://localhost:3000.

## Current implementation
- Responsive customer, retailer and admin preview panels.
- Demo file selection and estimate UI.
- Server-side quote endpoint: POST /api/quote with JSON {"pageCount": 2}.
- Quote endpoint validates page count (1–500) and returns total / retailer / platform amounts in paise.
- Initial Supabase/PostgreSQL schema with row-level security enabled.
- CI workflow for TypeScript checks.

## Deliberately not enabled
No real payments, wallet transfers, storage, identity verification, automatic print dispatch or printer pairing. The UI is not production-ready for real customer documents yet.

## Production setup
See docs/PRODUCTION_CHECKLIST.md, docs/PAYMENTS_SPEC.md and docs/PRINTER_AGENT_SPEC.md. Apply the database migration only to a new/reviewed Supabase project. Never commit secrets or service-role keys.
