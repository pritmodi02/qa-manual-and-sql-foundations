# Bug Report Template & Sample Defects
**Author:** Prit Modi
**Application Under Test:** [Automation Exercise](https://automationexercise.com/)

---

## Reusable Bug Report Template
- **Bug ID:** `BUG-XXX`
- **Title:** `[Module] Short summary of actual vs expected behavior`
- **Severity:** `Critical / High / Medium / Low`
- **Priority:** `High / Medium / Low`
- **Environment:** `Browser / OS / URL`
- **Pre-condition:**
- **Steps to Reproduce:**
  1.
  2.
- **Expected Result:**
- **Actual Result:**
- **Evidence:** Screenshot / Network Log / Console Error

---

## Sample Logged Defects

### `BUG-001` – Misspelled Brand Logo on Public Homepage
- **Severity:** Low *(all functionality works)*
- **Priority:** High *(high visibility on launch day)*
- **Environment:** Chrome 131 / Windows 11 / `https://automationexercise.com/`
- **Pre-condition:** User is on the home page.
- **Steps to Reproduce:**
  1. Navigate to the home page.
  2. Observe the main brand header logo in the top-left corner.
- **Expected Result:** Brand name displays correctly without spelling errors.
- **Actual Result:** Brand name contains a visible typo in the header banner.
- **Status:** Open

### `BUG-002` – Checkout Allows Quantity of 0 Items Without Validation
- **Severity:** High *(breaks cart total business logic)*
- **Priority:** High *(directly impacts revenue)*
- **Environment:** Chrome 131 / Windows 11 / `/view_cart`
- **Pre-condition:** At least 1 product is in the cart.
- **Steps to Reproduce:**
  1. Navigate to `/view_cart`.
  2. Edit product quantity input to `0` (below minimum boundary `1`).
  3. Click **Proceed To Checkout**.
- **Expected Result:** Validation error appears rejecting quantity `< 1`.
- **Actual Result:** Cart proceeds to checkout with `$0` total.
- **Status:** Open

### `BUG-003` – Legacy Admin Annual Report Crashes on Unsupported Browser
- **Severity:** High *(page crash / unhandled error)*
- **Priority:** Low *(used once a year by 1 internal admin)*
- **Environment:** Unsupported legacy browser / `/admin/reports/annual`
- **Pre-condition:** Logged in with internal admin role.
- **Steps to Reproduce:**
  1. Navigate to `/admin/reports/annual`.
  2. Click **Generate Report**.
- **Expected Result:** Graceful warning banner noting unsupported browser.
- **Actual Result:** Blank white screen with uncaught JavaScript TypeError in Console.
- **Status:** Open / Deferred
