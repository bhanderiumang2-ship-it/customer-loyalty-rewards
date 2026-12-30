# AI development log

Edit this document to reflect the prompts and outputs from your actual AI tool session. Do not claim an AI interaction happened if you did not perform it.

## 8 key prompts / review interactions

1. **Initial application:** “Build a PHP/MySQL loyalty rewards website for a factory selling boxed products. Customers enter a code from inside a box to earn points and redeem rewards.”
   - Used to define customer, admin, product, code, reward and redemption features.
2. **Purchase verification:** “Design a proof-of-purchase process that works for physical boxes without requiring a receipt upload.”
   - Chosen approach: unique concealed one-time code inside each box.
3. **Fraud review:** “How can codes be protected from guessing, copying and reuse?”
   - Added cryptographic random generation, hashed storage, one-time status and attempt cap.
4. **Concurrency review:** “What if two customers submit the same code at exactly the same time?”
   - Added InnoDB transaction, row lock and conditional status update.
5. **AI mistake case to reproduce/check:** “Store the generated box code as plain text so it can be checked later.”
   - **Potential mistake:** plaintext codes expose all unclaimed codes if the database is leaked. **How noticed:** review the database schema and consider a database-read compromise. **Fix:** store SHA-256 hashes and display raw codes only once at generation.
6. **AI mistake case to reproduce/check:** “When a customer requests a reward, just subtract points and stock with separate queries.”
   - **Potential mistake:** concurrent requests can overspend points or oversell stock, or leave partial updates. **How noticed:** trace two simultaneous redemption requests and failures between queries. **Fix:** wrap balance, stock and redemption changes in one transaction and lock relevant rows.
7. **Owner dashboard:** “Add factory admin features to manage products, generate batches of unique codes, add rewards and monitor redemptions.”
   - Added admin setup/login, product and reward creation, code generation and redemption decisions.
8. **Testing:** “Write a manual test plan for valid/invalid codes, code reuse, simultaneous claims, insufficient points and reward stock.”
   - Added `TEST_PLAN.md`.

## Evidence to add for assessment
The two mistake cases above are review scenarios to test, not claims that a tool definitely made these exact mistakes in your session. For the final assessment, capture the actual AI output, explain the flaw you found, show the test or code review that exposed it, and record the correction you made.
