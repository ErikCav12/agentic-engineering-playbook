# Playwright Patterns Reference

## Table of Contents
- [Selectors](#selectors)
- [Form Interactions](#form-interactions)
- [Navigation & Waiting](#navigation--waiting)
- [Assertions](#assertions)
- [Authentication](#authentication)
- [Visual Testing](#visual-testing)
- [Network Interception](#network-interception)
- [Multi-Page & Popups](#multi-page--popups)
- [File Uploads & Downloads](#file-uploads--downloads)
- [Device & Viewport Emulation](#device--viewport-emulation)
- [Accessibility Testing](#accessibility-testing)
- [Debugging](#debugging)

---

## Selectors

Prefer user-visible selectors over implementation details. Priority order:

```ts
// 1. Role-based (best — mirrors how users perceive the page)
page.getByRole('button', { name: 'Submit' })
page.getByRole('heading', { name: 'Welcome' })
page.getByRole('link', { name: 'Sign in' })

// 2. Label/placeholder/text (good — user-visible)
page.getByLabel('Email address')
page.getByPlaceholder('Search...')
page.getByText('No results found')

// 3. Test ID (acceptable — stable, decoupled from UI text)
page.getByTestId('checkout-button')

// 4. CSS/XPath (last resort — brittle)
page.locator('.btn-primary')
page.locator('#submit-form >> button')
```

### Filtering and chaining

```ts
// Within a container
page.getByRole('listitem').filter({ hasText: 'Product 1' })

// Nth element
page.getByRole('listitem').nth(2)

// Chain locators
page.getByRole('dialog').getByRole('button', { name: 'Confirm' })
```

---

## Form Interactions

```ts
// Text input
await page.getByLabel('Email').fill('user@example.com');

// Simulated typing (triggers keydown/keyup events)
await page.getByLabel('Search').pressSequentially('playwright', { delay: 50 });

// Checkbox / radio
await page.getByLabel('Accept terms').check();
await page.getByLabel('Express shipping').check();

// Select dropdown
await page.getByLabel('Country').selectOption('GB');
await page.getByLabel('Country').selectOption({ label: 'United Kingdom' });

// Multi-select
await page.getByLabel('Toppings').selectOption(['cheese', 'peppers']);

// Date input
await page.getByLabel('Check-in').fill('2026-03-15');

// Range / slider
await page.getByRole('slider').fill('75');

// Clear then fill
await page.getByLabel('Name').clear();
await page.getByLabel('Name').fill('New name');

// Submit form
await page.getByRole('button', { name: 'Submit' }).click();
// or
await page.getByLabel('Email').press('Enter');
```

---

## Navigation & Waiting

```ts
// Go to URL
await page.goto('/dashboard');
await page.goto('https://example.com');

// Wait for navigation after click
await Promise.all([
  page.waitForURL('**/dashboard'),
  page.getByRole('link', { name: 'Dashboard' }).click(),
]);

// Wait for element
await page.getByText('Loading complete').waitFor();
await page.getByText('Loading...').waitFor({ state: 'hidden' });

// Wait for network response
const response = await page.waitForResponse('**/api/users');
const data = await response.json();

// Wait for network idle (all requests settled)
await page.waitForLoadState('networkidle');

// Custom wait with polling
await expect(async () => {
  const count = await page.getByRole('listitem').count();
  expect(count).toBeGreaterThan(5);
}).toPass({ timeout: 10_000 });
```

---

## Assertions

```ts
// Visibility
await expect(page.getByText('Welcome')).toBeVisible();
await expect(page.getByText('Error')).toBeHidden();

// Text content
await expect(page.getByRole('heading')).toHaveText('Dashboard');
await expect(page.getByRole('alert')).toContainText('saved');

// Count
await expect(page.getByRole('listitem')).toHaveCount(5);

// URL
await expect(page).toHaveURL(/\/dashboard/);
await expect(page).toHaveURL('https://example.com/dashboard');

// Page title
await expect(page).toHaveTitle('My App - Dashboard');

// Input value
await expect(page.getByLabel('Email')).toHaveValue('user@example.com');

// CSS / attribute
await expect(page.getByRole('button')).toHaveClass(/active/);
await expect(page.getByRole('button')).toHaveAttribute('disabled', '');
await expect(page.getByRole('button')).toBeEnabled();
await expect(page.getByRole('button')).toBeDisabled();

// Negation
await expect(page.getByText('Error')).not.toBeVisible();
```

---

## Authentication

### Reuse authenticated state across tests

```ts
// auth.setup.ts — runs once, saves cookies/storage
import { test as setup, expect } from '@playwright/test';

setup('authenticate', async ({ page }) => {
  await page.goto('/login');
  await page.getByLabel('Email').fill('test@example.com');
  await page.getByLabel('Password').fill('password123');
  await page.getByRole('button', { name: 'Sign in' }).click();
  await expect(page).toHaveURL('/dashboard');

  // Save signed-in state
  await page.context().storageState({ path: '.auth/user.json' });
});
```

```ts
// playwright.config.ts — reference the auth setup
export default defineConfig({
  projects: [
    { name: 'auth-setup', testMatch: /auth\.setup\.ts/ },
    {
      name: 'authenticated-tests',
      use: { storageState: '.auth/user.json' },
      dependencies: ['auth-setup'],
    },
  ],
});
```

### Per-test authentication

```ts
test('admin can access settings', async ({ browser }) => {
  const context = await browser.newContext({
    storageState: '.auth/admin.json',
  });
  const page = await context.newPage();
  await page.goto('/admin/settings');
  await expect(page.getByRole('heading')).toHaveText('Admin Settings');
  await context.close();
});
```

---

## Visual Testing

### Screenshots

```ts
// Full page
await page.screenshot({ path: 'screenshots/homepage.png', fullPage: true });

// Specific element
await page.getByRole('navigation').screenshot({ path: 'screenshots/nav.png' });

// With mask (hide dynamic content)
await page.screenshot({
  path: 'screenshots/dashboard.png',
  mask: [page.getByTestId('timestamp'), page.getByTestId('avatar')],
});
```

### Visual regression (snapshot comparison)

```ts
// First run creates the reference snapshot; subsequent runs compare against it
test('homepage matches visual snapshot', async ({ page }) => {
  await page.goto('/');
  await expect(page).toHaveScreenshot('homepage.png', {
    maxDiffPixelRatio: 0.01,  // allow 1% pixel difference
  });
});

// Element-level snapshot
test('navigation bar is unchanged', async ({ page }) => {
  await page.goto('/');
  await expect(page.getByRole('navigation')).toHaveScreenshot('navbar.png');
});
```

Update snapshots when intentional changes occur:

```bash
npx playwright test --update-snapshots
```

---

## Network Interception

```ts
// Mock an API response
await page.route('**/api/users', async (route) => {
  await route.fulfill({
    status: 200,
    contentType: 'application/json',
    body: JSON.stringify([{ id: 1, name: 'Mock User' }]),
  });
});

// Modify a response
await page.route('**/api/settings', async (route) => {
  const response = await route.fetch();
  const json = await response.json();
  json.featureFlag = true;
  await route.fulfill({ response, body: JSON.stringify(json) });
});

// Simulate network error
await page.route('**/api/checkout', (route) => route.abort());

// Simulate slow network
await page.route('**/*', async (route) => {
  await new Promise((r) => setTimeout(r, 3000));
  await route.continue();
});

// Wait for a specific API call
const [response] = await Promise.all([
  page.waitForResponse('**/api/search'),
  page.getByRole('button', { name: 'Search' }).click(),
]);
expect(response.status()).toBe(200);
```

---

## Multi-Page & Popups

```ts
// Handle popup / new tab
const [popup] = await Promise.all([
  page.waitForEvent('popup'),
  page.getByRole('link', { name: 'Open in new tab' }).click(),
]);
await popup.waitForLoadState();
await expect(popup).toHaveURL(/\/details/);

// Multiple browser contexts (e.g., testing two users)
test('two users can chat', async ({ browser }) => {
  const alice = await browser.newContext();
  const bob = await browser.newContext();
  const alicePage = await alice.newPage();
  const bobPage = await bob.newPage();

  await alicePage.goto('/chat/room-1');
  await bobPage.goto('/chat/room-1');

  await alicePage.getByLabel('Message').fill('Hello Bob');
  await alicePage.getByRole('button', { name: 'Send' }).click();
  await expect(bobPage.getByText('Hello Bob')).toBeVisible();

  await alice.close();
  await bob.close();
});
```

---

## File Uploads & Downloads

```ts
// Upload
await page.getByLabel('Upload CV').setInputFiles('fixtures/cv.pdf');

// Multiple files
await page.getByLabel('Attachments').setInputFiles([
  'fixtures/doc1.pdf',
  'fixtures/doc2.pdf',
]);

// Download
const [download] = await Promise.all([
  page.waitForEvent('download'),
  page.getByRole('link', { name: 'Export CSV' }).click(),
]);
await download.saveAs('downloads/export.csv');
```

---

## Device & Viewport Emulation

### In config (recommended for CI)

```ts
// playwright.config.ts
import { devices } from '@playwright/test';

export default defineConfig({
  projects: [
    { name: 'Desktop Chrome', use: { ...devices['Desktop Chrome'] } },
    { name: 'Desktop Firefox', use: { ...devices['Desktop Firefox'] } },
    { name: 'Desktop Safari', use: { ...devices['Desktop Safari'] } },
    { name: 'iPhone 14', use: { ...devices['iPhone 14'] } },
    { name: 'iPhone 14 Pro Max', use: { ...devices['iPhone 14 Pro Max'] } },
    { name: 'iPad Pro 11', use: { ...devices['iPad Pro 11'] } },
    { name: 'Pixel 7', use: { ...devices['Pixel 7'] } },
    { name: 'Galaxy S23', use: { ...devices['Galaxy S III'] } },
  ],
});
```

### Per-test viewport override

```ts
test('responsive layout at 768px', async ({ page }) => {
  await page.setViewportSize({ width: 768, height: 1024 });
  await page.goto('/');
  await expect(page.getByTestId('mobile-nav')).toBeVisible();
  await expect(page.getByTestId('desktop-nav')).toBeHidden();
});
```

### Geolocation, locale, timezone

```ts
test('shows local weather', async ({ browser }) => {
  const context = await browser.newContext({
    geolocation: { latitude: 55.9533, longitude: -3.1883 },  // Edinburgh
    permissions: ['geolocation'],
    locale: 'en-GB',
    timezoneId: 'Europe/London',
  });
  const page = await context.newPage();
  await page.goto('/weather');
  await expect(page.getByText('Edinburgh')).toBeVisible();
  await context.close();
});
```

---

## Accessibility Testing

```ts
// Install: npm install -D @axe-core/playwright
import AxeBuilder from '@axe-core/playwright';

test('homepage passes accessibility checks', async ({ page }) => {
  await page.goto('/');
  const results = await new AxeBuilder({ page }).analyze();
  expect(results.violations).toEqual([]);
});

// Scoped to a section
test('navigation is accessible', async ({ page }) => {
  await page.goto('/');
  const results = await new AxeBuilder({ page })
    .include('nav')
    .analyze();
  expect(results.violations).toEqual([]);
});
```

---

## Debugging

```bash
# Run with browser visible
npx playwright test --headed

# Run in debug mode (pauses at each step)
npx playwright test --debug

# Run with Playwright Inspector (step through + selector picker)
PWDEBUG=1 npx playwright test

# Interactive UI mode
npx playwright test --ui

# View trace (after a failed test with trace: 'on-first-retry')
npx playwright show-trace test-results/*/trace.zip

# View HTML report
npx playwright show-report
```

### In-test debugging

```ts
// Pause execution and open inspector
await page.pause();

// Console log from browser context
page.on('console', (msg) => console.log('BROWSER:', msg.text()));

// Evaluate JS in the browser
const title = await page.evaluate(() => document.title);
```
