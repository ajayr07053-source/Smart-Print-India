# Payments and Settlement Contract

- Display INR but calculate/store all values in integer paise.
- Per page: customer 500 paise; retailer allocation 400 paise; platform commission 100 paise.
- Create payment intent/order server-side. Recompute and validate amount, shop, beneficiary and commission on the server.
- Verify provider webhook signatures against the raw request body.
- Enforce unique provider event and payment IDs to prevent duplicate processing.
- Only captured success events move an order to paid.
- In one database transaction: mark payment succeeded, mark order paid, write one retailer credit and one platform credit with unique idempotency keys, then enqueue print job.
- Handle failure, expiry, refund and chargeback with compensating ledger entries; never edit historical ledger rows.
- Confirm provider marketplace split-settlement and KYC requirements before enabling payouts.
