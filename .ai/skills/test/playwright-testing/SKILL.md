---
name: playwright-testing
description: Write and run Playwright end-to-end tests to simulate real user interactions with websites. Use when the user wants to test a website, simulate user flows, check responsive layouts, record browser interactions, take screenshots, run visual regression tests, or automate browser-based testing. Triggers on "test my website", "playwright", "e2e test", "end-to-end test", "simulate user testing", "browser testing", "record a user flow", "visual regression", "screenshot test", "test on mobile", or any request involving automated browser testing of web applications.
---

# Playwright Testing

Write and run Playwright end-to-end tests that simulate real users interacting with websites — clicking, typing, navigating, and verifying behaviour across browsers and devices.

## Prerequisites

Before writing any tests, verify the project has Playwright installed. Check for `@playwright/test` in `package.json`. If missing, run:

```bash
bash scripts/setup_playwright.sh [project-dir]
```

The setup script handles: Node.js version check, `@playwright/test` installation, browser binary installation, config file creation, and test directory scaffolding.

**System requirements:**
- Node.js 18+
- npm (comes with Node.js)
- ~500MB disk space for browser binaries

**Optional extras (install only when needed):**
- `@axe-core/playwright` — accessibility testing: `npm install -D @axe-core/playwright`

## Workflow

### 1. Determine test scope

Ask what the user wants to test:

| User says | Test type |
|---|---|
| "test the login flow" | User journey test |
| "test on mobile" | Device emulation + responsive test |
| "check for visual regressions" | Screenshot comparison test |
| "record me clicking around" | Codegen recording |
| "test the API responses" | Network interception test |
| "check accessibility" | Axe accessibility audit |

### 2. Write the test

Create `.spec.ts` files in the `tests/` directory. Follow these principles:

- **One user flow per test.** Name tests after what the user accomplishes: `'user can complete checkout'`, not `'test checkout page'`.
- **Use user-visible selectors.** Prefer `getByRole`, `getByLabel`, `getByText` over CSS selectors. See [references/patterns.md](references/patterns.md) § Selectors.
- **Assert outcomes, not implementation.** Check what the user sees (`toBeVisible`, `toHaveText`) not internal state.
- **Keep tests independent.** Each test should work in isolation — no shared state between tests.

Basic test structure:

```ts
import { test, expect } from '@playwright/test';

test('user can submit contact form', async ({ page }) => {
  await page.goto('/contact');
  await page.getByLabel('Name').fill('Test User');
  await page.getByLabel('Email').fill('test@example.com');
  await page.getByLabel('Message').fill('Hello!');
  await page.getByRole('button', { name: 'Send' }).click();
  await expect(page.getByText('Message sent')).toBeVisible();
});
```

For detailed patterns (forms, auth, network mocking, file uploads, multi-page, visual testing, accessibility, debugging), see [references/patterns.md](references/patterns.md).

### 3. Configure devices and browsers

Edit `playwright.config.ts` to add browser/device targets:

```ts
import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  use: {
    baseURL: process.env.BASE_URL || 'http://localhost:3000',
  },
  projects: [
    { name: 'Desktop Chrome', use: { ...devices['Desktop Chrome'] } },
    { name: 'Mobile Safari', use: { ...devices['iPhone 14'] } },
    { name: 'Tablet', use: { ...devices['iPad Pro 11'] } },
  ],
});
```

Set `baseURL` to the site under test. For local dev, ensure the dev server is running before tests.

### 4. Run tests

```bash
npx playwright test                     # all tests, all browsers
npx playwright test tests/login.spec.ts # single file
npx playwright test --project="Mobile Safari"  # single device
npx playwright test --headed            # watch in browser
npx playwright test --ui               # interactive UI mode
npx playwright test --debug            # step-through debugger
```

### 5. Review results

```bash
npx playwright show-report             # HTML report with screenshots
npx playwright show-trace trace.zip    # step-by-step trace viewer
```

## Recording user flows

The fastest way to create a test — open a browser, click around, and Playwright writes the code:

```bash
npx playwright codegen http://localhost:3000
```

This opens a browser with the Playwright Inspector. Every click, type, and navigation is recorded as test code. Copy the generated code into a `.spec.ts` file and clean it up (replace CSS selectors with role-based selectors, add meaningful assertions).

## Visual regression testing

Compare screenshots across runs to catch unintended visual changes:

```ts
test('homepage visual check', async ({ page }) => {
  await page.goto('/');
  await expect(page).toHaveScreenshot('homepage.png', {
    maxDiffPixelRatio: 0.01,
  });
});
```

- First run creates reference snapshots in `tests/*.spec.ts-snapshots/`
- Subsequent runs compare against references
- Update after intentional changes: `npx playwright test --update-snapshots`
- Mask dynamic content (timestamps, avatars) with the `mask` option — see [references/patterns.md](references/patterns.md) § Visual Testing

## Common gotchas

- **`baseURL` not set** — tests fail with `page.goto('/')` because there's no host. Set `baseURL` in config or use full URLs.
- **Dev server not running** — Playwright doesn't start your server. Either run it manually or add `webServer` to config:
  ```ts
  webServer: {
    command: 'npm run dev',
    url: 'http://localhost:3000',
    reuseExistingServer: !process.env.CI,
  },
  ```
- **Flaky waits** — Never use `waitForTimeout`. Use `waitFor()`, `waitForURL()`, `waitForResponse()`, or auto-waiting assertions (`expect(...).toBeVisible()`).
- **Stale snapshots** — Visual tests fail after intentional UI changes. Run `--update-snapshots` to reset references.
- **CI browser install** — In CI, add `npx playwright install --with-deps` to install browsers and system dependencies.
