# Manual test plan

Run against a local database after importing `database.sql`. Record actual results and date before submission.

| # | Test | Steps | Expected result | Result |
|---|---|---|---|---|
| 1 | Customer registration | Register with valid unique email and 8+ character password | Account created and customer dashboard opens | Not run |
| 2 | Duplicate email | Register another account with same email | Duplicate registration rejected | Not run |
| 3 | Admin setup | Create first admin; revisit setup page | First admin created; subsequent setup blocked | Not run |
| 4 | Generate box codes | Admin generates a batch of 5 for a product | Five distinct codes displayed once; hashes stored | Not run |
| 5 | Valid claim | Customer enters an active code | Points balance increases by configured product points | Not run |
| 6 | Reuse same code | Submit the already claimed code again | Claim rejected; no extra points | Not run |
| 7 | Invalid code | Submit random code | Claim rejected without changing balance | Not run |
| 8 | Concurrent duplicate claim | Two customer sessions submit the same active code close together | Only one claim succeeds and points are awarded once | Not run |
| 9 | Insufficient points | Request reward costing more than balance | Request rejected; balance and stock unchanged | Not run |
| 10 | Reward rejection | Request an available reward; admin rejects it | Points refunded and reward stock restored | Not run |
| 11 | Reward stock | Try to redeem an out-of-stock reward | Reward unavailable / request rejected | Not run |
| 12 | CSRF protection | Submit a form with an invalid token | Request rejected | Not run |

## Submission evidence
Capture screenshots of admin code generation, customer successful claim, reused-code rejection, customer points ledger, admin dashboard and reward rejection/refund. Replace every “Not run” entry with Pass/Fail and a short note after executing the tests.
