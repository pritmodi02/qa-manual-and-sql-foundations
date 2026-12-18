# Test Plan: E-Commerce Web Application
**Application Under Test:** [Automation Exercise](https://automationexercise.com/)
**Author:** Prit Modi
**Version:** 1.0
**Date:** December 2026

## 1. Objective
Validate core user journeys—authentication, product discovery, shopping cart management, and checkout—alongside backend API responses and SQL data integrity to ensure release readiness with zero critical or blocker defects.

## 2. Scope
### In Scope
- User registration, login, logout, and invalid credential handling
- Product listing, search, and category filtering
- Adding, updating quantity, and removing items from the shopping cart
- API status code and payload validation (`200`, `201`, `400`, `401`, `404`)
- Database verification of user records, orders, and duplicate email constraints

### Out of Scope
- Live payment gateway settlement (sandbox/mock checkout only)
- Load and stress testing (covered separately in `k6-performance-testing-suite`)
- Mobile native app testing (iOS/Android)

## 3. Test Approach & Design Techniques
- **Black-Box Techniques:** Equivalence Partitioning (EP) and 2-value Boundary Value Analysis (BVA) applied to form inputs (passwords, quantities, coupon values).
- **Functional & Regression Testing:** Manual execution of high-priority smoke and regression cases stored in `02-test-cases/`.
- **Backend Verification:** Cross-checking UI mutations with SQL queries stored in `04-sql-verification/`.

## 4. Test Environment & Tools
- **Browsers:** Google Chrome (latest), Firefox (latest)
- **API & DevTools:** Postman, Chrome DevTools (Network & Console tabs)
- **Defect Tracking:** Markdown logs in `03-bug-reports/` (Jira-compatible fields)
- **Database:** Relational SQL schema (`users`, `products`, `orders`)

## 5. Entry & Exit Criteria
- **Entry Criteria:** Build deployed to QA environment, requirements finalized, smoke test passes.
- **Exit Criteria:** 100% of High-priority test cases executed, zero open Blocker/Critical defects, test summary documented.

## 6. Defect Triage Rules
| Level | Severity (Technical Impact) | Priority (Business Urgency) |
| :--- | :--- | :--- |
| **High / Critical** | Core flow broken, crash (`500`), data loss | Must fix before release |
| **Medium** | Feature partially broken with workaround | Fix in next sprint |
| **Low** | Cosmetic typo or minor UI misalignment | Fix when bandwidth allows |
