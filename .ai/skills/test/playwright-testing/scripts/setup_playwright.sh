#!/bin/bash
# Initialise Playwright in a project directory.
# Usage: bash setup_playwright.sh [project-dir]
#   project-dir: optional, defaults to current directory

set -euo pipefail

DIR="${1:-.}"
cd "$DIR"

# Ensure node is available
if ! command -v node &>/dev/null; then
  echo "❌ Node.js is not installed. Install it first: https://nodejs.org/ or 'brew install node'"
  exit 1
fi

NODE_VERSION=$(node -v | sed 's/v//' | cut -d. -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
  echo "❌ Node.js 18+ required. Current: $(node -v)"
  exit 1
fi

# Initialise package.json if missing
if [ ! -f package.json ]; then
  echo "📦 Initialising package.json..."
  npm init -y --silent
fi

# Install Playwright Test
echo "🎭 Installing @playwright/test..."
npm install -D @playwright/test

# Install browser binaries
echo "🌐 Installing browser binaries (Chromium, Firefox, WebKit)..."
npx playwright install

# Create config if missing
if [ ! -f playwright.config.ts ] && [ ! -f playwright.config.js ]; then
  echo "⚙️  Creating playwright.config.ts..."
  cat > playwright.config.ts << 'EOF'
import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  testDir: './tests',
  timeout: 30_000,
  expect: { timeout: 5_000 },
  fullyParallel: true,
  retries: process.env.CI ? 2 : 0,
  reporter: [['html', { open: 'never' }]],
  use: {
    baseURL: process.env.BASE_URL || 'http://localhost:3000',
    trace: 'on-first-retry',
    screenshot: 'only-on-failure',
  },
  projects: [
    { name: 'Desktop Chrome', use: { ...devices['Desktop Chrome'] } },
    { name: 'Desktop Firefox', use: { ...devices['Desktop Firefox'] } },
    { name: 'Mobile Safari', use: { ...devices['iPhone 14'] } },
  ],
});
EOF
fi

# Create tests directory
mkdir -p tests

# Create example test if tests dir is empty
if [ -z "$(ls -A tests/ 2>/dev/null)" ]; then
  echo "📝 Creating example test..."
  cat > tests/example.spec.ts << 'EOF'
import { test, expect } from '@playwright/test';

test('homepage loads successfully', async ({ page }) => {
  await page.goto('/');
  await expect(page).toHaveTitle(/.+/);
});
EOF
fi

echo ""
echo "✅ Playwright setup complete!"
echo ""
echo "Next steps:"
echo "  npx playwright test              # run all tests"
echo "  npx playwright test --headed     # run with visible browser"
echo "  npx playwright test --ui         # interactive UI mode"
echo "  npx playwright codegen <url>     # record a test by clicking around"
echo "  npx playwright show-report       # view HTML report"
