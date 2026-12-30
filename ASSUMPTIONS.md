# Assumptions and design decisions

1. **Proof of purchase:** each physical box contains a unique code concealed inside the packaging. Possession of the code is accepted as proof that the customer bought/opened a box. A code does not independently prove payment or customer identity.
2. **Customer identity:** customers register with a unique email address and password. Phone is optional. Email verification is not implemented in this local classroom version.
3. **Points:** each product has its own points-per-box value, configured by the factory owner. Demo products start at 10 and 15 points.
4. **Code generation:** the admin generates codes in batches of 1–500 for a selected product. The raw code is shown only once after generation and must be printed securely and inserted into packaging.
5. **Code format:** codes are 16 random hexadecimal characters displayed in groups of four. Cryptographically secure random bytes are used.
6. **Code storage:** only a SHA-256 hash of each code is stored. This limits damage if the database is read by an attacker; raw codes cannot be recovered and must not be lost before packaging.
7. **One-time use:** each code can be claimed once globally, not once per customer. Repeated or disabled codes are rejected.
8. **Fraud and brute force:** unique codes, hash storage, one-time database status, transaction row locks and a basic per-session attempt cap are included. Production needs IP/account rate limiting, alerting, CAPTCHA or OTP challenges, and code-batch reconciliation.
9. **Concurrency:** InnoDB transactions and `SELECT ... FOR UPDATE` protect code claims and reward stock/balance updates against simultaneous requests.
10. **Reward redemption:** customers spend points when requesting a reward. Admin can approve or reject the request. Rejection refunds points and restores one unit of stock. Approval means the factory can arrange fulfilment; fulfilled is a later manual status in a production workflow.
11. **Reward inventory:** each reward has a stock count. Customers cannot request an inactive or out-of-stock reward.
12. **Points ledger:** all earned and spent points are recorded. Customer balance is also cached in the customer table for fast display.
13. **Admin access:** the first admin creates an account using a one-time setup page. Passwords are stored with PHP `password_hash`; the setup page is blocked once an admin exists.
14. **No refunds for returned products:** returns, cancellations and chargebacks are outside this assignment's scope. Production should define how earned points are reversed.
15. **No QR dependency:** the demo uses a typed alphanumeric code to avoid external libraries. QR labels can be added later, encoding the same unique code.
16. **Currency and reward fulfilment:** sample reward names are illustrative. The factory owner configures actual reward values, stock and fulfilment policies.
