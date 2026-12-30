# Customer Loyalty Rewards System

A PHP and MySQL loyalty portal for a factory that sells physical products in boxes. Customers register, buy an eligible box, enter its unique one-time code, earn points, and request rewards. The factory owner can create products, generate codes for packaging, add rewards, and monitor customer and redemption activity.

## Main features
- Customer registration/login with hashed passwords.
- Factory admin setup and login.
- Product and reward management.
- Generate up to 500 cryptographically random, one-time box codes per batch.
- Customers claim a code to earn the product's configured points.
- Code values are stored as SHA-256 hashes; the raw code is shown once to the admin for printing.
- Prevent code reuse with a database transaction and row lock.
- Reward redemption checks balance and stock transactionally.
- Admin approves or rejects reward requests; rejection refunds points and restores stock.
- Points ledger records every earning and redemption event.
- Dashboard metrics for customers, redeemed codes, outstanding points and pending redemptions.

## Tech stack
PHP 8.1+, MySQL 8+/MariaDB, PDO, HTML, CSS and vanilla JavaScript. No external API is required.

## Run locally with MAMP
1. Extract this folder into MAMP's `htdocs` directory.
2. Start Apache and MySQL.
3. Open phpMyAdmin and import `database.sql`.
4. Check the database credentials in `config.php`. Typical MAMP defaults are host `127.0.0.1`, database user `root`, password `root`; use your local values.
5. Open `http://localhost:8888/customer-loyalty-rewards/` (adjust folder name and port if different).
6. Create the first factory admin at `/admin/setup.php`. This setup page stops working after an admin exists.
7. Register a customer account, then sign in as admin in `/admin/login.php`.
8. Add products if needed, generate codes, and save/print the displayed codes. Put one unique code inside each matching product box.
9. Sign in as a customer, submit a code from a purchased box, and view the points balance.
10. Add rewards as admin; customers can request rewards from the Rewards page.

## Proof of purchase and fraud controls
A unique code is placed inside each physical product box. A customer proves possession of the box by entering that code. Codes are generated with cryptographically secure randomness, stored only as hashes, and can be redeemed once. The database locks the code row while processing claims so two simultaneous requests cannot both earn points. This is a possession-based proof, not proof of identity or payment; production should add packaging tamper controls and suspicious-claim monitoring.

## Deployment
Not deployed. Add the public URL after hosting. Use HTTPS, environment-based secrets, secure cookies, rate limiting by account/IP, email/phone verification, backups, and a formal privacy policy before production. Do not commit live customer data or raw unused box codes.

## Demo
- Create admin and log in.
- Generate codes for a product; copy one of the codes.
- Register/log in as a customer and claim the code.
- Claim the same code again and verify rejection.
- Redeem a reward and approve/reject it from the admin dashboard.
