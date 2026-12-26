# Payments and Settlement Contract

## Selected integration direction

- Primary provider candidate: Cashfree Payment Gateway + Easy Split, subject to Cashfree business approval, KYC and confirmation that Smart Print India's print-shop marketplace model is eligible.
- Secondary candidate: Razorpay Payment Gateway + Route only if Razorpay approves the platform. Current Route eligibility guidance states domestic turnover above ₹40 lakh in FY25 or FY26 (or export turnover above ₹5 lakh) plus payer-payee transparency. Do not assume Route access.
- Do not launch split settlements until the provider confirms eligibility, pricing, vendor onboarding and settlement terms in writing.

## Commercial rules

- Customer price: 500 paise per page.
- Retailer allocation: 400 paise per page.
- Platform gross commission: 100 paise per page.
- Calculate and store all values in integer paise.
- Provider collection fees, split/transfer fees and applicable GST are separate costs. The ₹1 platform allocation is gross commission, not guaranteed net profit.
- Do not silently change the customer price or retailer share to absorb gateway fees. Model the actual fees and obtain business approval before launch.

## Checkout and vendor onboarding

- Create payment orders server-side. Recompute and validate page count, copies, shop, assigned retailer, beneficiary and split amounts on the server.
- Each shop QR must identify one active shop. The order's retailer/vendor mapping is fixed before payment creation.
- Onboard each retailer as a provider vendor/linked account through the provider's supported API and KYC flow.
- Collect the retailer's legal/business name, contact details, business type and settlement destination only through a secure onboarding flow. Prefer provider-hosted/controlled KYC and bank/UPI verification where available.
- Store only the provider vendor/account ID, onboarding status, settlement status and minimal non-sensitive display metadata in our database. Do not store raw bank account details, UPI credentials, provider secrets or KYC documents unless legally required and explicitly designed.
- The customer checkout should show UPI as the primary method, with other methods (cards/netbanking/wallets) only when enabled by the approved provider account. Use a provider-generated checkout/UPI intent/dynamic QR; never use a static personal UPI QR for marketplace split payments.

## Payment verification and split

- Verify provider webhook signatures against the raw request body.
- Enforce unique provider event and payment IDs to prevent duplicate processing.
- Only provider-confirmed captured/successful payments move an order to paid.
- For each successful payment, calculate retailer share = page_count × copies × 400 paise; platform gross commission = page_count × copies × 100 paise.
- Initiate or record the provider-supported split/settlement to the shop's approved vendor account. The platform amount remains in the platform settlement account, less provider fees and applicable tax.
- Use idempotency keys for every payment, split, transfer and refund. Reconcile provider reports against our ledger.
- In one database transaction: mark payment succeeded, mark order paid, write retailer and platform ledger entries, record split instructions/status, then enqueue the print job.
- Print dispatch must be independent of browser redirects and customer screenshots. It is allowed only after server-side verified payment.

## Refunds, failures and disputes

- Handle failure, expiry, refund and chargeback with compensating ledger entries; never edit historical ledger rows.
- If a provider split fails after payment capture, keep the print order in a controlled exception state and alert admin; do not create duplicate transfers on retry.
- A refund must account for the retailer's already-settled share using the provider's supported reversal/adjustment flow.
- Add daily settlement reconciliation and admin exception reports.

## Fees and unit economics

- The payment gateway may charge on the full customer payment before split; transfer/split charges may also apply. GST may apply to fees.
- At ₹5 per page, fixed/percentage payment costs can materially reduce the ₹1 gross platform commission, especially on one-page orders.
- Before launch, obtain the provider's written fee schedule and test one-page and multi-page economics. If required, decide whether to set a minimum order amount or transparently add a checkout fee; do not change pricing without approval.
