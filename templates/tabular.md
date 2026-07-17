# Tabular format

Group by module. One table per module. Keep `Test Steps` numbered inside the cell.

## Module: Authentication

| ID | Title | Preconditions | Test Steps | Expected Results | Priority | Traces to |
|---|---|---|---|---|---|---|
| AUTH-POS-001 | Valid user logs in with correct credentials | User `qa@example.com` exists and is active | 1. Open `/login`<br>2. Enter `qa@example.com`<br>3. Enter valid password<br>4. Click **Sign in** | Redirected to `/dashboard` within 2s; header shows the user's name; session cookie `sid` is set with `HttpOnly` | High | BRD-3.1 |
| AUTH-NEG-004 | Login rejected after 5 consecutive failed attempts | User exists; attempt counter at 0 | 1. Open `/login`<br>2. Submit a wrong password 5 times | After the 5th attempt the account locks; error reads "Account locked. Try again in 15 minutes."; a 6th attempt with the *correct* password is still rejected | High | BRD-3.4 |

## Assumptions

1. Lockout duration is 15 minutes — the BRD says "temporarily locked" without specifying. **Confirm with product.**

## Open Questions

1. Does the lockout counter reset on a successful login, or only on timer expiry?

## Coverage

Covered: login, lockout, session establishment (BRD 3.1–3.4).
Not covered: SSO and password reset — no requirements supplied.
