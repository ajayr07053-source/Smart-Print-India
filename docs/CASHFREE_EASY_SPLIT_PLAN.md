# Cashfree Easy Split Integration Plan (Approval Required)

## Goal
Allow a customer to pay once for a print order, route the retailer's ₹4/page allocation to the retailer's approved settlement destination, and retain the platform's ₹1/page gross commission, subject to provider approval and fees.

## Provider onboarding
1. Apply for Cashfree Payment Gateway and Easy Split using the actual Smart Print India business entity and truthful business model.
2. Ask Cashfree to confirm in writing that a multi-shop print ordering marketplace is eligible for Easy Split.
3. Confirm required business KYC, website/domain review, refund/chargeback responsibilities, vendor KYC, settlement cycles, fees, GST and any reserves/limits.
4. Complete the platform's merchant onboarding and activate live mode only after approval.
5. Do not collect or process live customer payments while the account is in test mode or approval is pending.

## Retailer onboarding flow
1. Retailer signs up and creates a shop profile.
2. Admin verifies the shop and activates it.
3. Retailer selects "Connect payout account".
4. Server creates/registers the retailer as a Cashfree Easy Split vendor using the approved vendor API.
5. Retailer completes required identity/business KYC and provides one settlement destination (bank account or UPI VPA, depending on provider requirements).
6. Store provider vendor ID and onboarding status. Do not expose bank details to other retailers or customers.
7. Enable the shop QR only after vendor onboarding and printer pairing are complete.

## Customer checkout
1. Shop QR contains a non-guessable public shop identifier, not a retailer's bank details.
2. Customer uploads a supported file; server determines actual page count and price.
3. Server creates the provider order for the exact amount.
4. Customer completes provider-hosted checkout. Show UPI first and other provider-approved modes where available.
5. Server verifies the signed webhook and captured amount/order mapping.
6. Server writes idempotent ledger entries and calls/records the approved Easy Split order-level split.
7. Print job is released only after verified payment and the split instruction is safely recorded.

## Split formula
- Retailer vendor share = page_count × copies × ₹4.
- Platform gross share = page_count × copies × ₹1.
- Example: 10 pages => customer ₹50, retailer ₹40, platform gross share ₹10, before provider charges/tax.

## Failure handling
- Duplicate webhook: no duplicate ledger credit, transfer or print.
- Failed vendor onboarding: shop QR cannot accept paid orders.
- Split transfer failure: admin exception queue; retry with the same idempotency key after checking provider status.
- Refund after split: provider-supported vendor adjustment/reversal; record compensating ledger entries.
- Printer offline after payment: keep the order paid and queued; notify customer/shop and retry safely.

## Important constraints
- Cashfree approval, API access, current fees and exact vendor/split API behavior must be confirmed against the merchant account's current documentation before implementation goes live.
- ₹1/page is gross platform commission. Gateway collection fees, split fees and GST may reduce net earnings.
- No customer payment, vendor transfer or print job is enabled by this design document. Production credentials, tested webhooks, database policies and signed printer agents are required.
