# Architecture

## Stack
- PHP 8.1+: server-side application and form handling; simple local setup in MAMP.
- MySQL/MariaDB with InnoDB: persistent data, foreign keys, unique constraints and transaction locks.
- PDO: prepared statements and exception-based database errors.
- HTML/CSS: responsive customer and owner dashboards.
- Vanilla JavaScript: small browser interactions only; no frontend build pipeline.

## Data model
- `admins`: factory owner accounts.
- `customers`: customer identity and current points balance.
- `products`: box products and points awarded per box.
- `box_codes`: one unique hashed code per box; links to product and optional redeemer.
- `rewards`: catalogue, points cost, stock and active state.
- `redemptions`: customer reward requests and their lifecycle status.
- `points_ledger`: auditable points credit/debit events.

Relationships: one product has many box codes; one customer has many claimed codes, redemptions and ledger entries; one reward has many redemption records.

## Purchase proof and code lifecycle
Admin generates a cryptographically random code and stores its SHA-256 hash. The raw code is displayed once for secure packaging. Customer submits code; server hashes it, locks the matching row, verifies it is active, marks it redeemed, credits points and writes a ledger record in one transaction.

```mermaid
flowchart TD
 A[Factory admin adds product] --> B[Generate unique box codes]
 B --> C[Print and place one code inside each box]
 C --> D[Customer buys and opens box]
 D --> E[Customer signs in and enters code]
 E --> F[Hash submitted code and find database row]
 F --> G{Active code?}
 G -->|No| H[Reject invalid or reused code]
 G -->|Yes| I[Lock code row in transaction]
 I --> J[Mark redeemed and credit points]
 J --> K[Write points ledger]
 K --> L[Show updated customer balance]
 M[Customer requests reward] --> N[Lock customer and reward rows]
 N --> O{Enough points and stock?}
 O -->|No| P[Reject request]
 O -->|Yes| Q[Deduct points and stock]
 Q --> R[Create redemption request]
 R --> S[Admin approves or rejects]
 S -->|Reject| T[Refund points and restore stock]
```

## Concurrency and fraud
- `box_codes.code_hash` is unique, preventing duplicate code records.
- `SELECT ... FOR UPDATE` serializes claims of the same code.
- Claim status is changed only from `active` to `redeemed`.
- Reward redemption locks customer and reward rows before checking points and stock.
- Code values are random and stored as hashes, not plaintext.
- All SQL values use PDO prepared statements.

## Important limitations
The session attempt cap is a basic demo safeguard, not a complete rate limiter. Production should add account/IP throttling, monitoring, HTTPS, verified customer contact details, secure code printing and batch reconciliation.
