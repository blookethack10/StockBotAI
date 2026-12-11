# StockBot AI — Local-first shopping dashboard

StockBot AI is a responsive Progressive Web App (PWA) for Windows and Samsung Android. It includes a local product watchlist, bot profiles, six rule-based assistants, retailer search links, manual stock status, target-price organization, purchase history, browser notifications, and JSON backup/restore.

## Install / run on Windows
1. Extract the ZIP to a folder.
2. For a quick test, open `index.html` in Edge or Chrome. Local storage works; service-worker offline installation requires a secure origin.
3. For installable/offline PWA behavior, serve the folder over localhost or HTTPS. Easiest local option with Python installed: open PowerShell in the folder and run `py -m http.server 8000`, then visit `http://localhost:8000`.
4. Optional: right-click `Install-Windows.ps1` → Run with PowerShell to create a desktop shortcut named **StockBot AI**. If Windows blocks the script, use the manual steps below.
5. Double-click `Start-StockBotAI.bat` (or the desktop shortcut) to start the local server and open the dashboard.
6. In Edge/Chrome, use the install-app icon in the address bar or browser menu → Apps → Install this site as an app.

## Install on Samsung Android
1. Host the extracted folder on a HTTPS static host you control (or use a local development server on the same network).
2. Open its HTTPS address in Samsung Internet or Chrome.
3. Browser menu → **Add page to** / **Install app** / **Add to Home screen** (wording varies).
4. Launch StockBot AI from the home screen. Keep the same browser profile to retain local data.

## What works now
- Add, edit manual stock state, filter, and remove tracked products.
- Per-product quantity, target price, max spend, store, URL, and purchase mode preferences.
- Create, pause, and delete multiple bot profiles.
- Local assistant chat with search-link generation and saved-list/target summaries; no paid AI API.
- Retailer search shortcuts for major stores and custom store names.
- Purchase history entered by the user.
- In-app alert log and browser notification permission.
- JSON export/import and local persistence.
- Responsive dark dashboard and offline app shell after first successful load.

## Important limitations (honest status)
- **No live retailer feeds are preconnected.** Search links open retailer/search pages; they do not scrape, verify inventory, or guarantee prices.
- **No automatic purchasing is active.** The automatic-buy option is stored as a preference only. A real implementation needs each retailer's official/authorized API, OAuth/account authorization, secure server-side secret storage, order idempotency, stock/price verification, and retailer-approved checkout flow. Some retailers do not offer public purchasing APIs.
- **No payment-card data is stored.** Never add card numbers, CVVs, passwords, or session cookies to this browser app.
- **AI is local rule-based assistance**, not a hosted large language model. No paid API is needed, but its answers are limited to the built-in workflows.
- Browser notifications require permission and generally work while the app/browser can run. Background restock alerts require a backend scheduler and authorized stock feeds.

## Security / production roadmap
Before enabling live integrations, deploy a backend over HTTPS. Keep API credentials server-side in a secrets manager, use OAuth where supported, validate webhook signatures, rate-limit requests, encrypt sensitive tokens, record audit events, and require user confirmation for checkout wherever required. Never bypass CAPTCHA, queues, purchase limits, anti-bot controls, payment verification, or other retailer restrictions.

## Data
All current application data is stored in the browser's localStorage on that device/browser profile. Export a JSON backup before clearing browser data or changing browsers. Import replaces the current local dataset after confirmation.
