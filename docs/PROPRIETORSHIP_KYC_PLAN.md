# Smart Print India — Proprietorship KYC and Payment Setup

## Platform legal structure
- Legal structure selected by the founder: sole proprietorship.
- The proprietor is the merchant applying for the platform's payment gateway account.
- Smart Print India is a trade/brand name, not a separate incorporated legal person.
- Use the proprietor's legal PAN identity and the trade name consistently in the provider application. The provider/bank must confirm the exact account-name format accepted for settlement.

## Platform onboarding preparation
Prepare the following, subject to the payment provider's live entity-specific checklist:
1. Proprietor PAN.
2. Aadhaar or another accepted officially valid identity/address document.
3. Business existence proof accepted for proprietorship, such as Udyam/MSME certificate, Shop & Establishment registration, trade licence, GST certificate where applicable, or another document explicitly accepted by the provider.
4. Business/operating address proof if not adequately shown by the business proof.
5. Cancelled cheque or recent bank statement for the settlement account.
6. Official business email, support phone and live website/app URL.
7. Clear business description: QR-enabled print-order platform connecting customers with independent print shops; customers pay for printing services fulfilled by the selected shop; platform charges a disclosed service commission.
8. Pricing, fulfilment, cancellation/refund, privacy, terms and grievance/support pages.
9. Expected monthly order volume, average order value, maximum order value and expected settlement model.

GST is not universally mandatory for every payment gateway applicant; applicability depends on the business's actual tax obligations and provider requirements. Confirm with a CA/tax professional and the provider. Do not claim GST exemption without checking the facts.

## Banking preparation
- Prefer a dedicated current account suitable for the proprietorship and marketplace settlement flows.
- Ask the bank to confirm how the proprietor's legal name and Smart Print India trade name will appear on the account and cancelled cheque.
- Do not use a personal UPI QR or personal savings account as a workaround for marketplace collections/splits.
- Keep business receipts, provider fees, vendor settlements, refunds and platform commission separately reconcilable.

## Provider application
- Apply for Cashfree Payment Gateway and explicitly request Easy Split marketplace/vendor settlement access.
- Explain the actual marketplace model accurately: independent retailers fulfil print orders; the platform facilitates discovery/order/payment and earns ₹1 per page gross commission; the retailer receives ₹4 per page.
- Ask Cashfree to confirm in writing: eligibility of this print-shop model, required platform documents, vendor KYC requirements, whether vendor settlement can be made to bank account or UPI VPA, settlement cycles, reserve/hold rules, refunds/reversals, transaction/transfer fees and GST on fees.
- Do not assume standard Payment Gateway approval automatically includes Easy Split approval.
- Razorpay Route is not assumed as an immediate alternative: current published eligibility requires domestic turnover above ₹40 lakh in FY25 or FY26, or export turnover above ₹5 lakh, and payer-payee transparency. Confirm current eligibility directly before applying.

## Retailer/vendor onboarding
- Each retailer is onboarded as a vendor/beneficiary under the approved provider's process.
- Collect only required vendor information through secure authenticated forms or provider-hosted onboarding.
- Provider documentation currently describes bank account OR UPI VPA as the settlement destination, vendor contact and line of business, vendor type, settlement cycle and KYC.
- Save provider vendor ID and onboarding/approval status; do not expose bank details to customers or other retailers.
- Keep each shop QR disabled until provider vendor approval, shop review and printer pairing are complete.

## Payment and print lifecycle
1. Server determines the shop, retailer vendor ID, actual page count, copies and amount.
2. Server creates the payment order; client cannot choose the beneficiary or split.
3. Customer pays through provider-hosted checkout, with UPI shown when enabled; other methods appear only if activated for the merchant.
4. Server verifies signed webhook and captured amount.
5. Server creates idempotent ₹4/page retailer and ₹1/page platform accounting entries and provider-approved split instruction.
6. Print job is released only after verified payment.
7. Daily reconciliation checks provider payment, split and settlement reports against the ledger.

## Important economics
₹1/page is gross platform commission, not net profit. Provider collection charges, Easy Split fees, transfer fees and applicable GST can reduce net revenue. Cashfree's public Easy Split pricing page currently displays a 0.20%–0.25% platform fee in its standard pricing section plus standard collection charges; actual commercial terms must be confirmed in a written quote for this account. At ₹5 per page, test small one-page orders carefully before launch.

## Never do these
- Never ask the proprietor or retailer to paste PAN, Aadhaar, bank details, UPI PIN, passwords, API secrets or webhook secrets into ChatGPT.
- Never store UPI PINs or internet-banking credentials.
- Never mark an order paid from a screenshot or browser redirect.
- Never transfer money manually from a personal account as an informal substitute for an approved marketplace settlement flow.
- Never activate live payments or print dispatch until provider approval, webhook verification, security review and staging tests are complete.
