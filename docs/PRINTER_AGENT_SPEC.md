# Printer Agent Integration Contract

The web app must not print directly from a browser or trust a client-side paid flag.

## Windows agent
- Install as a signed, least-privilege background service on the retailer PC.
- Pair using a one-time shop pairing code; exchange it for a revocable device credential.
- Send heartbeats and report printer capabilities/status.
- Claim jobs only from authenticated server endpoints.
- Download short-lived signed document URLs, validate checksums, then submit to the configured OS print queue.
- Report claimed, printing, completed and failed states with job ID and idempotency key.
- Never log document contents or long-lived credentials.

## Android
- Use Android Print Framework or a manufacturer-supported print SDK.
- Browser upload is not a reliable unattended print bridge; Android background execution and printer permissions require a native companion app.
- Pair and authenticate the device like the Windows agent.

## Dispatch gate
The server creates a printer job only after a verified payment webhook atomically marks the order paid and creates the retailer/platform ledger entries.
