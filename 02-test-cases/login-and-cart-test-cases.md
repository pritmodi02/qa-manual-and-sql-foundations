# Manual Test Cases: Login & Shopping Cart
**Application Under Test:** [Automation Exercise](https://automationexercise.com/)
**Author:** Prit Modi
**Module:** Authentication & Cart

| Test Case ID | Scenario | Pre-condition | Test Steps | Test Data | Expected Result | Status | Priority |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `TC_AUTH_001` | Valid user login | User has a registered account and is logged out | 1. Navigate to `/login`<br>2. Enter valid email<br>3. Enter valid password<br>4. Click **Login** | `testuser@example.com` / `ValidPass123` | User is redirected to home page and header shows **Logged in as [username]** | Not Executed | High |
| `TC_AUTH_002` | Login with invalid password | User has a registered account and is logged out | 1. Navigate to `/login`<br>2. Enter valid email<br>3. Enter wrong password<br>4. Click **Login** | `testuser@example.com` / `WrongPass!` | Error message **Your email or password is incorrect!** is displayed; user remains on `/login` | Not Executed | High |
| `TC_AUTH_003` | Login with empty fields | User is on `/login` page | 1. Leave email and password blank<br>2. Click **Login** | Email: `""`, Password: `""` | Browser HTML5 validation prompt prevents form submission | Not Executed | Medium |
| `TC_CART_001` | Add single product to cart | Cart is empty | 1. Navigate to `/products`<br>2. Hover over first product<br>3. Click **Add to cart**<br>4. Click **View Cart** | Product: Blue Top | Cart page opens showing 1 item, quantity `1`, and accurate unit/total price | Not Executed | High |
| `TC_CART_002` | Remove product from cart | At least 1 product is in the cart | 1. Navigate to `/view_cart`<br>2. Click the **X** (delete) icon next to the product | Existing cart item | Product row disappears and cart displays **Cart is empty!** message | Not Executed | Medium |
