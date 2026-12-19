# Fingrom: Competitive & Market Research

> Date: 2026-11-24 · Updated: 2026-12-05, 2026-12-19 (see §9 and §10 for what changed)

> Scope: personal finance / budgeting applications that a Fingrom user could pick instead. Adjacent markets
> (accounting, business expense tracking) are covered briefly in §2.5.

> Goal: identify (1) the alternatives, (2) their strong points, (3) functionality missing in
> Fingrom, and (4) what users actually ask for.

**Method & caveats**

- Fingrom's baseline comes from the [README](../README.md) and checks against the code in `lib/` (December 2026).
- Competitor data comes from vendor pages, app store listings, independent reviews and 2025–2026 roundups. Prices
  change often, and many roundups are written by competing vendors, so treat prices as approximate.
- User demand comes from: the top-voted feature requests in public GitHub trackers (Actual Budget, Cashew, Ivy Wallet),
  open Fingrom issues, 219 user comments across the 810 apps under AlternativeTo's personal-finance tag (§8), published surveys (Forbes Advisor 2026, Academy Bank 2025) and analyses of negative reviews.
  Sources are listed at the end.

---

## 1. Fingrom Baseline (what we have)

| Area | Fingrom today |
| ---- | ------------- |
| Platforms | iOS, macOS, Android (Google Play, Galaxy, Huawei, Amazon), Linux (Snap, Flathub, AppImage), Windows, Web. All from one Flutter codebase |
| Price / model | Free, no ads, no feature paywall. Donations only |
| License | CC BY-NC-ND 4.0, with source available on GitHub |
| Accounts | Bank account, cash, debit/credit card, deposit, credit. Multi-currency incl. crypto. Grouping via `/`. Freeze the balance at a date |
| Budgets | Monthly limits (fixed per month, or relative to income), weekly/monthly/yearly view, custom start of week/month |
| Transactions | Bills, incomes, transfers, recurring payments, split bill, category prediction, free-form tags (filter + "Search by Tags"), filtering/search |
| Goals | Goals with a gauge chart |
| Analytics | Monte Carlo budget forecast, OHLC account chart, income health radar, currency distribution, YTD, bar race, currency history |
| Data | Import CSV/QIF/OFX/MT940/camt.053; export XLSX; recovery via WebDAV or file; encryption |
| Integrations | FinTS 4.1 (Germany), SimpleFIN and Teller (US), Enable Banking PSD2 (EU), Monzo and Starling (UK), Investec Programmable Banking (South Africa), Up Banking (Australia), Akahu (New Zealand), Wise Personal API (global), PrivatBank Autoclient and Monobank Personal API (Ukraine), and Android notification auto-capture |
| AI assistants | Local MCP server on desktop (Linux, macOS, Windows), off by default: loopback-only, bearer token, Host/Origin checks. 7 read tools (summary, accounts, budgets, goals, currencies, transactions filtered by date/account/category/tag/text, spending by category). Optional write permission for 3 tools (add expense, income, transfer) (v8.7.0, #701) |
| Sync | Serverless P2P sync between devices (WebRTC) |
| Security | TOTP code, recovery code, biometrics |
| UX | Configurable dashboard per screen size, adaptive navigation, themes and custom palettes, zoom 60–200%, keyboard shortcuts, Android home widget (recurring payments) |
| Localization | ~27 languages (incl. RTL: Arabic, Persian) |

---

## 2. Competitive Landscape

### 2.1 Commercial, bank-sync-first apps (mostly US/Canada)

| App | Platforms | Price (approx., 2026) | Strong options |
| --- | --------- | --------------------- | -------------- |
| **YNAB** | iOS, Android, Web | $14.99/mo or ~$109/yr | Zero-based "give every dollar a job" method, Age of Money, target-based category goals, loan planner, strong education/community. Nov 2026: official MCP server for Claude/ChatGPT (read or read-write), a new one-tap "assign" mode, Spending Breakdown report, file import on iOS. *Weak:* price, learning curve, and backlash against the June 2026 redesign and in-app promotions |
| **Monarch Money** | iOS, Android, Web | $14.99/mo or $99.99/yr (Plus ~$199/yr) | The main Mint successor. Household sharing at no extra cost, investments and net worth, AI assistant and MCP integration (Oct 2026, with Claude/ChatGPT connect from the iPhone app), proactive "savings found", receipt scanning and matching, equity tracking, cash-flow forecasting, rental/business tracking in the Plus plan. Nov 30, 2026: "Chance of Success" plan forecast and year-to-date budgets. **Dec 15, 2026: "Goldi" AI assistant** (beta, web/iOS/Android) finds missed money (idle cash, rates, fees, subscriptions) and can edit goals, rules and transactions after a preview. Recurring 2.0 (beta) with a paid/upcoming/overdue view and a review queue; Retail Sync extension (Amazon, Target) |
| **Copilot Money** | iOS/macOS, Web (since Dec 2025) | $13/mo or $95–119/yr | Polished native UX, AI auto-categorization that learns from corrections, rollover budgets, spending pace, subscription detection, "Money Assistant" AI agent (Oct 2026), **Copilot for Households** (Dec 2, 2026: up to 2 more people with own logins, per-user ownership, no extra cost). US institutions only. Still no Android app and no announced timeline |
| **Rocket Money** | iOS, Android, Web | Free / $7–14/mo | Subscription detection and cancellation concierge, bill negotiation, credit score |
| **Quicken Simplifi** | iOS, Android, Web | ~$6/mo ($3.99/mo first year, promo to Dec 21, 2026) | Spending plan ("what's left"), projected cash flow, watchlists |
| **EveryDollar** | iOS, Android, Web | Free (manual) / Premium (bank sync) | Ramsey method, simple zero-based budget |
| **PocketGuard** | iOS, Android | Freemium | "In my pocket": safe-to-spend after bills and goals, debt payoff plan |
| **Lunch Money** | Web, iOS | ~$10/mo | Developer-friendly: multi-currency, rules, public API, crypto, budgeting by category groups |
| **Cleo** | iOS, Android | Freemium | Conversational AI coach with a "roast/hype" tone, aimed at younger users |
| **Goodbudget** | iOS, Android, Web | Free / Premium | Envelope budgeting for couples and households, shared envelopes. Dec 2026: Face ID lock on iPhone |
| **Vima Budget** *(new, Dec 15, 2026)* | iPhone, iPad, Web | $14.99/mo or $99.99/yr | Indie envelope budgeting from a long-time YNAB user. Its pitch: "the budget never resets". Shows that YNAB's 2026 redesign keeps opening room for look-alikes at the same price |

### 2.2 Mobile-first trackers with manual entry (global market, closest to Fingrom's audience)

| App | Platforms | Model | Strong options |
| --- | --------- | ----- | -------------- |
| **Wallet (BudgetBakers)** | iOS, Android, Web | Freemium + lifetime | Bank sync with ~4,000 banks, **shared accounts** where everyone contributes from any platform, planned payments with cash-flow impact, receipt photos, rich reports, debts, loyalty cards |
| **Spendee** | iOS, Android, Web | Freemium | Shared wallets, bank sync, crypto wallet tracking, attractive design |
| **Money Lover** | iOS, Android, Web | Freemium | Wallet sharing, events/trips, debt & loan tracking, bill reminders. Multiple wallets are paywalled |
| **Money Manager (Realbyte)** | iOS, Android, PC (via Wi-Fi) | Freemium | Very fast double-entry style input, calendar view, card statements, asset management, password, Google Drive/Dropbox backup |
| **Monefy** | iOS, Android | Freemium | Fastest entry possible (one-tap category on a pie chart). Little else |
| **1Money** | iOS, Android | Freemium | Simple, beautiful UI, widgets |
| **Toshl Finance** | iOS, Android, Web | Freemium (free tier: 2 accounts, 2 budgets) | Playful UI, ~13,000 bank connections, multi-currency, tags |
| **Bluecoins** | Android (+ desktop viewer) | Freemium | Dozens of reports, net worth, reminders, Google Drive/Dropbox sync. Strong with travellers (multi-currency) |
| **MoneyWiz 2026** | iOS, macOS (v3 also Android/Win) | Subscription | Bank sync, E2E-encrypted sync, forecasting, investments. *Weak:* reported sync failures and wrong balances |

### 2.3 Open-source / privacy-first alternatives (direct "philosophical" competitors)

| App | Platforms | License | Strong options |
| --- | --------- | ------- | -------------- |
| **Actual Budget** | Web/PWA, desktop (Electron), self-host | MIT (~28k ★) | Local-first envelope budgeting, optional E2E encryption, **rules engine**, **custom reports** (its most-voted request), reconciliation, schedules, bank sync (SimpleFIN for US, Enable Banking for EU/UK, Akahu for NZ — all GA in 26.12), automatic scheduled bank sync and reports grouped by tags (26.11), per-budget API keys, 5-year forward budgeting and API control of dashboard pages and widgets (26.12), YNAB/nYNAB importers, CLI/API |
| **Firefly III** | Self-hosted web (+ third-party mobile apps) | AGPL-3.0 (~24k ★, v6.7.15 on 2026-12-01) | Double-entry bookkeeping, rule engine, piggy banks, bill prediction, tags, **REST API**, webhooks, separate data importer (CSV, CAMT.052/053, bank providers) |
| **Cashew** | Android, iOS, Web (Flutter) | GPL-3.0 (~4.5k ★, 100k+ installs, 4.9★) | Same stack as Fingrom. **Notification / SMS parser** for automatic entry, Google Drive sync, objectives (goals and loans/debts), long-term loans, subscriptions view, app links for automation. Tagged releases have stalled since mid-2024 (still committing in 2026) |
| **Ivy Wallet** | Android | GPL-3.0 | Planned payments, loans, CSV import. **Unmaintained since Nov 2024**, so its users are looking for a successor |
| **Maybe → Sure** | Self-host web (Docker/Helm) | AGPL | Net worth, budgets, bills, loans, investments, AI chat. Maybe was discontinued and the community fork "Sure" continues it, with frequent releases (late Nov 2026) |
| **Wealthfolio** | Desktop, mobile, self-host | AGPL | Started as a local-first investment tracker. Version 3 (2026) added net worth, budgets, goals and a mobile app (v3.13.1, Nov 18, 2026). Now a direct local-first competitor, not only a portfolio tool |
| **Ghostfolio** | Self-host web | AGPL | Investment/portfolio tracking (dividends, allocation, performance) |
| **GnuCash / KMyMoney / HomeBank / Money Manager Ex** | Desktop (MMEX also Android) | GPL | Full accounting, investments, loans, reports, OFX/QIF, scheduled transactions. Dated UX |
| **Beancount + Fava / Ledger / hledger** | CLI + web UI | GPL | Plain-text accounting, beloved by power users. Auditable and scriptable |
| **Monekin / Flow / zero** | Android (+ others) | GPL / BSD | Smaller FLOSS trackers that AlternativeTo now lists next to Cashew as Ivy Wallet successors |

### 2.4 General-purpose AI assistants as finance trackers (new in 2026)

The largest shift of 2026: the big AI chat apps added read-only bank connections (all via **Plaid**) and a spending
dashboard. They compete for the "just tell me where my money goes" user, not for the power-budgeter.

| Product | Launched | Availability | What it does |
| ------- | -------- | ------------ | ------------ |
| **ChatGPT Personal Finance** | May 15, 2026 (preview) | US; Pro first, then Plus (Jun 2026) | Bank linking via Plaid, dashboard for spending, subscriptions, upcoming payments and portfolio. Read-only. Data deleted 30 days after disconnect. OpenAI acqui-hired the Hiro team in Apr 2026 |
| **Perplexity Personal CFO** | Apr 2026 (US), **Nov 12, 2026 (17 EU countries)** | US + EU incl. DE, FR, ES, IT, PL, NL, IE | Bank accounts via Plaid, equity via Carta, crypto via Vezgo. First of the group in Europe |
| **Claude Personal Finance** | Nov 5, 2026 (beta), all US Pro/Max/Ultra by Dec 3 | US, paid plans | Plaid, read-only; widgets for spending, cash flow, subscriptions, upcoming bills |
| **Gemini + Google Wallet** | Nov 13, 2026 | All US Gemini app users, free | Ask "@Google Wallet": charts of cash flow, recurring charges and **price-hike alerts**, holiday budget from last year. Optional Plaid linking. May train on transaction summaries if activity saving is on |
| **Bank-built assistants (UK)** | Starling Assistant Mar 2026 (business Aug 2026, voice payments announced Nov 2026); Lloyds agentic assistant | UK customers of that bank | Agentic AI inside the banking app (Gemini on Google Cloud for Starling): insights, savings plans, tasks done for the customer. Covers only that bank's own accounts |
| **Era** | 2026 ($6M seed) | US | "Agent-native" finance: a personal MCP server (Era Context) that feeds accounts to Claude/ChatGPT. Free with manual accounts, $9.99/mo for live data |

**What it means for Fingrom.** (1) "Spending overview + subscription list + upcoming bills" is becoming free and
built into tools people already pay for, so a plain tracker must win on something else: control, privacy, offline,
non-US coverage. (2) All of these are US-centred (Perplexity aside) and Plaid-dependent, which leaves Fingrom's direct
regional APIs (UA, DE, UK, AU, NZ, ZA) uncontested. (3) Incumbents answered by exposing their data to these assistants
via **MCP** (Monarch Oct 2026, YNAB Nov 2026), then added their own agents that can change data (Monarch Goldi, Dec 2026).
**Since v8.7.0 Fingrom has its own answer:** a local MCP server on desktop. The data stays on the device and goes only
to the assistant the user chooses; there is no cloud API and no Plaid (§4 #8, §5 #19). (4) In the UK, banks such as
Starling and Lloyds now ship their own assistants. Each sees only one bank, so a multi-bank, multi-currency view
remains open ground.

### 2.5 Adjacent markets: accounting and business expense tracking

These are not direct competitors. They show where the money and the AI work are going, and they set the expectations
of freelancers, who also use personal finance apps.

| Segment | Players (2026) | State and trends |
| ------- | -------------- | ---------------- |
| Small-business accounting | **QuickBooks** (Solopreneur ~$20/mo; prices up 15–25% in 2026), **Xero** (Early $27 / Growing $59), **FreshBooks** (from ~$23), **Wave** (free core; bank feeds and auto-categorization in Pro ~$16–19, paid receipt capture) | Every incumbent now has an AI agent: QuickBooks Accounting Agent, Xero JAX and XeroForce (custom agent workflows), and Claude for Small Business working inside QuickBooks Online (May 2026). Free tiers are shrinking, and features like bank feeds and OCR have moved to paid plans |
| AI-native accounting (new players) | **Basis** ($100M Series B, $1.15B, Feb 2026: agents for CPA firms), **Rillet** (AI-native ERP, $100M Series C, $1B), **Accrual** ($75M, Feb 2026), **Collective** ($40M Series B, Oct 2026: bookkeeping, tax and payroll for solopreneurs), **MoneyCo** (YC: coding agent across many QBO/Xero ledgers) | 200+ AI-accounting funding deals tracked in 2026. The pattern is the agent doing the bookkeeping (categorize, reconcile, close) with the human reviewing exceptions |
| Business expense / spend management | **Ramp** (free base tier, Policy Agent reviews every transaction), **Brex** (agent layer, natural-language Q&A over spend), **Expensify** (Concierge AI, from $5/user), **Navan** | Receipt capture and auto-matching are expected. The pitch has moved from "scan receipts" to "no human touches routine expenses" |
| Small consumer expense trackers | **Expense AI** (Dec 2026: batch of 20 receipts, webhooks to Zapier/Make/Sheets), **TrackR** (voice + SMS detection + receipt OCR), **Outlai**, **ScanCompta** (receipt PWA with VAT and mileage) | The long tail now treats **AI receipt scanning, voice entry and SMS/notification capture** as basic features, not premium ones |

**What it means for Fingrom.** (1) Receipt OCR (§5 #4) is now standard even in tiny free trackers. It is Fingrom's
most visible gap next to new entrants. (2) The industry is moving from "AI answers" to "AI that edits after a preview"
(Monarch Goldi, accounting agents). Fingrom's opt-in write tools fit this pattern. A next step could be a preview or
"pending review" state for assistant-created records. (3) Freelancers are being pushed to paid accounting tiers. A
light business/tax split (§5 #22), with VAT, mileage and income-by-client tags, could catch the solo users who only need
simple tracking.

---

## 3. Feature Matrix

Legend: ✅ supported · ⚠️ partial/limited · ❌ missing

| Feature | Fingrom | Actual | Firefly III | Cashew | Wallet (BB) | Money Manager (Realbyte) | YNAB | Monarch |
| ------- | :-----: | :----: | :---------: | :----: | :---------: | :----------------------: | :--: | :-----: |
| Free with no paywall or ads | ✅ | ✅ (self-host) | ✅ (self-host) | ✅ | ❌ | ⚠️ (ads) | ❌ | ❌ |
| Android + iOS + Desktop + Web | ✅ | ⚠️ (no native mobile) | ⚠️ (web only) | ⚠️ (no desktop) | ✅ | ⚠️ | ✅ | ✅ |
| Works fully offline / local-first | ✅ | ✅ | ❌ | ✅ | ⚠️ | ✅ | ❌ | ❌ |
| Multi-currency + crypto | ✅ | ⚠️ | ✅ | ✅ | ✅ | ✅ | ❌ | ⚠️ |
| Device sync | ✅ P2P | ✅ server | ✅ server | ✅ GDrive | ✅ cloud | ⚠️ backup | ✅ | ✅ |
| Automatic bank sync | ⚠️ (regional/direct integrations) | ✅ | ⚠️ (importer) | ❌ | ✅ | ❌ | ✅ | ✅ |
| Notification/SMS auto-capture | ✅ Android notifications | ❌ | ❌ | ✅ | ❌ | ⚠️ | ❌ | ❌ |
| User-defined rules (auto-categorize/rename) | ⚠️ (prediction only) | ✅ | ✅ | ⚠️ | ✅ | ❌ | ⚠️ | ✅ |
| Tags / labels | ✅ | ✅ | ✅ | ⚠️ | ✅ | ❌ | ⚠️ (flags) | ✅ |
| Payees / merchants as entities | ❌ | ✅ | ✅ | ⚠️ | ✅ | ❌ | ✅ | ✅ |
| Split transaction | ✅ | ✅ | ✅ | ✅ | ✅ | ❌ | ✅ | ✅ |
| Receipt photo / attachments | ❌ | ❌ | ✅ | ⚠️ | ✅ | ✅ | ❌ | ✅ |
| Receipt OCR / AI scan | ❌ | ❌ | ❌ | ⚠️ | ⚠️ | ❌ | ❌ | ✅ |
| Envelope / zero-based budgeting | ❌ | ✅ | ⚠️ | ❌ | ❌ | ❌ | ✅ | ⚠️ |
| Budget rollover / carry-over | ❌ | ✅ | ⚠️ | ✅ | ⚠️ | ❌ | ✅ | ✅ |
| Recurring / scheduled transactions | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Bill reminders (push notifications) | ❌ | ❌ | ⚠️ | ✅ | ✅ | ✅ | ⚠️ | ✅ |
| Subscription detection | ❌ | ❌ | ❌ | ⚠️ | ⚠️ | ❌ | ❌ | ✅ |
| Loans / debts with schedule | ⚠️ (account type) | ⚠️ | ⚠️ | ✅ | ✅ | ⚠️ | ✅ | ✅ |
| Investments / holdings / net worth | ⚠️ (balances only) | ⚠️ | ⚠️ | ❌ | ⚠️ | ⚠️ | ❌ | ✅ |
| Goals | ✅ | ✅ | ✅ | ✅ | ✅ | ❌ | ✅ | ✅ |
| Reconciliation | ❌ | ✅ | ✅ | ❌ | ❌ | ❌ | ✅ | ❌ |
| Custom / ad-hoc reports | ⚠️ (fixed charts) | ✅ | ✅ | ⚠️ | ✅ | ⚠️ | ⚠️ | ✅ |
| Forecasting | ✅ Monte Carlo | ❌ | ❌ | ❌ | ⚠️ | ❌ | ❌ | ✅ |
| Shared household (multi-user) | ⚠️ (P2P same data) | ⚠️ | ⚠️ | ❌ | ✅ | ❌ | ✅ | ✅ |
| Import from other apps | ⚠️ (CSV/QIF/OFX) | ✅ (YNAB etc.) | ✅ | ✅ | ✅ | ⚠️ | ⚠️ | ✅ (Mint) |
| Export (CSV/JSON/open format) | ⚠️ (XLSX only) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Public API / automation hooks | ⚠️ (local MCP, desktop) | ✅ | ✅ | ⚠️ (app links) | ❌ | ❌ | ✅ | ❌ |
| AI assistant / natural-language queries | ⚠️ (bring your own, via MCP) | ❌ | ❌ | ❌ | ⚠️ | ❌ | ⚠️ (via MCP) | ✅ (Goldi) |
| Connector for external AI assistants (MCP) | ✅ (local, desktop) | ⚠️ (community) | ⚠️ (community) | ❌ | ❌ | ❌ | ✅ | ✅ |
| Home-screen widgets | ⚠️ (Android only) | ❌ | ❌ | ✅ | ✅ | ✅ | ✅ | ✅ |
| 2FA + biometrics + encryption | ✅ | ⚠️ | ⚠️ | ⚠️ | ⚠️ | ⚠️ | ⚠️ | ⚠️ |
| Many UI languages | ✅ ~27 | ⚠️ | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ |

*Cells for competitors reflect publicly documented features. "⚠️" often means the feature is paywalled, minimal, or
only on some platforms.*

---

## 4. Fingrom's Strong Points (keep and promote)

1. **Free with no paywall or ads, on every platform.** Few apps cover iOS, Android, macOS, Windows, Linux and Web at
   once. Most open-source competitors are web-only or mobile-only. Price is the #2 reason for negative reviews
   elsewhere (~22% of 1–3★ reviews), and "free like Mint was" is the most common post-Mint request.
2. **Serverless P2P sync.** You get privacy without self-hosting. Actual and Firefly need a server, Cashew needs Google.
3. **Analytics depth.** Monte Carlo forecasting, OHLC and income radar are unique among free apps. Forecasting usually
   costs money (Monarch Plus, Simplifi).
4. **Security set.** TOTP, recovery code, biometrics and encryption together are rare even in paid apps (Forbes 2026
   ranks "biometrics, MFA and encryption" as a scoring factor).
5. **Localization and accessibility.** ~27 languages incl. RTL, zoom up to 200%, keyboard shortcuts. US leaders are
   English-only.
6. **Engineering quality.** Unit, widget and E2E coverage. By contrast, the closest Flutter competitor (Cashew) has a
   103k-LOC codebase with zero tests, and Ivy Wallet is abandoned. Since Dec 2026, integration tests on Android and iOS
   also run in the CI quality gate (#260). This means Fingrom can credibly be a *maintained*
   successor for those users.
7. **Broad, privacy-conscious import options.** Beyond file formats, Fingrom now integrates 12 direct sources: FinTS,
   SimpleFIN, Teller, Enable Banking, Monzo, Starling, Investec, Up, Akahu, Wise, PrivatBank and Monobank, plus Android
   notifications. The new AI-assistant finance features (§2.4) are US-only or Plaid-only, so this coverage stays a
   differentiator. This combines regional bank coverage with a local-first and read-only import
   model instead of relying on one commercial account aggregator.
8. **Private connection to the user's own AI (new in v8.7.0).** YNAB's and Monarch's MCP servers are cloud endpoints
   that serve data from their servers. Fingrom's server runs on the user's own machine, binds only to loopback, needs a
   token, and is read-only unless the user allows writes. No other app in the matrix offers a local-first MCP
   connector. It also answers "can I ask Claude about my budget?" without a Plaid link (cf. Claude/ChatGPT Personal
   Finance, §2.4).

**Perception risks to address**

- **License.** CC BY-NC-ND is *source-available*, not OSI/FSF open source. Competitors advertise MIT/GPL/AGPL.
  F-Droid accepts only FLOSS licenses, which likely blocks issue #208 (Publish to F-DROID). Privacy-oriented
  communities (r/selfhosted, r/privacy, F-Droid users) are a core audience for local-first apps.
- **Trackers.** The app ships `firebase_analytics` and `firebase_crashlytics`. Users publicly criticised Ivy Wallet for
  exactly this. Consider an opt-in toggle or a tracker-free build flavor (for F-Droid/Flathub).

---

## 5. Missing Functionality (Gap Analysis)

Priority = user demand × competitive pressure × fit with Fingrom's privacy/offline positioning.

### P1: High demand, clear gap

| # | Gap | Evidence / who has it | Suggested approach for Fingrom | Related issue |
| - | --- | --------------------- | ------------------------------ | ------------- |
| 1 | **Automatic transaction capture** | Manual entry is the #1 friction. Bank sync is a "must-have" in every 2026 checklist, but it is also a major source of negative reviews because third-party aggregators break. | **Partially delivered:** Android Notification Listener capture, merchant and currency parsing, account keywords, custom income/balance/merchant patterns, and background/foreground auto-import are implemented. Broaden direct bank integrations, add share-intent/Shortcuts/Tasker and SMS support where permitted, and keep file/API fallbacks. | #120, #314, #252, #630, #677–#683 |
| 2 | **Payees** (tags delivered in #672) | Top request in Cashew ("Payer, Payee, and Tag functionality much needed", #birthday/#amazon tags) and Actual. Standard in Firefly, Wallet, Toshl, Monarch | **Tags done** (Nov 2026: free-form tags, tag filter, "Search by Tags"). Next: payees with a default category, which also feeds the prediction, and tag-based reports (Actual added these in 26.11) | #672 |
| 3 | **Rules engine** | Core to Actual, Firefly, Monarch, Lunch Money. Essential once imports or auto-capture exist | "If description/payee/amount matches → set category, tags, rename". Run on import and capture | #275 |
| 4 | **Receipt attachments and scanning** | Wallet, Money Manager, Firefly have attachments. Monarch shipped receipt scanning in Dec 2025. Requested in Ivy | Store images per bill (encrypted, synced via P2P), then add on-device OCR (ML Kit / Apple Vision) to prefill amount, date and merchant | #321, #293 |
| 5 | **Bill reminders and notifications** | Users complain about "missed renewal alerts". Ivy and Cashew users asked for notifications on planned payments. Money Lover, Bluecoins and Wallet have them | Local notifications for upcoming recurring payments, budget-limit thresholds (80%/100%), and goal milestones | — |
| 6 | **Budget rollover / envelope mode** | YNAB's and Actual's core value. Copilot and Monarch offer rollover. "Option to automatically hold income for next month" is a top Actual request | Optional per-category carry-over of leftover/overspend. Optional "zero-based" mode (assign income to categories) | — |
| 7 | **Loans and debts** | Ivy ("Debt/Loans borrowing/lending"), Actual ("Linked Loan Accounts"), Cashew (long-term loans), YNAB loan planner, PocketGuard debt payoff | Loan accounts with interest and amortization schedule, auto-split of payment into principal and interest, payoff projection (snowball/avalanche). Also lent/borrowed to people | #309 |

### P2: Competitive parity

| # | Gap | Evidence / who has it | Suggested approach |
| - | --- | --------------------- | ------------------ |
| 8 | **Custom reports** | **Most-voted Actual request ever (163 👍)**. Also "average expenditure by year" and fiscal-year periods | Report builder: group by category/tag/payee/account × period, chart type, save as a dashboard widget. Export to CSV/PDF |
| 9 | **Open export and migration importers** | Data portability is a top concern after Mint. Users of the abandoned Ivy and the stalled Cashew need a path in | CSV/JSON/QIF/OFX export. One-click importers for YNAB, Mint CSV, Cashew backup, Ivy CSV, Money Manager (Realbyte), Wallet |
| 10 | **Reconciliation** | Actual (47 👍 "lock transactions"), YNAB, Firefly | Mark transactions as cleared/reconciled against a statement balance, then lock them |
| 11 | **Household / shared budgets** | Monarch's top differentiator. Wallet, Money Lover and Spendee have shared wallets. Cashew request "share budgeting with my family/spouse". Forbes 2026 rates "sharing with family" | Build on P2P sync: per-user attribution ("added by"), shared vs. private accounts, a simple invite via QR |
| 12 | **Automatic cloud backups** | Ivy's #2 request ("scheduled automatic local backup"). Cashew request "sync with other than GDrive". Bluecoins and Realbyte use GDrive/Dropbox | Scheduled encrypted backups to local folder, WebDAV (existing), Google Drive, iCloud, Dropbox, Nextcloud |
| 13 | **Widgets and quick entry everywhere** | Widgets are standard in mobile trackers. Requests for an accounts widget and a cash-in/out widget. Voice entry | iOS widgets, Android quick-add, balance and budget widgets, Wear OS / Apple Watch quick entry, voice input | #121 |
| 14 | **Subscription tracking** | Rocket Money's core product. Copilot and Monarch detect subscriptions. Cashew request "view all overdue subscriptions" | A dedicated "Subscriptions" view over recurring payments with yearly cost and upcoming renewals. Later, auto-detection of repeated payees |
| 15 | **Investments / net worth** | Monarch, Sure, Ghostfolio, MoneyWiz. Net worth is a top metric in roundups | Holdings (ticker, qty, cost basis) with price refresh, an asset/liability net-worth timeline, manual assets (property, car) |

### P3: Differentiators and trends (2025–2026)

| # | Idea | Rationale |
| - | ---- | --------- |
| 16 | **Private AI assistant** | By Dec 2026 ChatGPT, Claude, Gemini and Perplexity all read bank data (§2.4), and Monarch (Goldi), Copilot and Cleo have in-app agents. Privacy-minded users still distrust cloud AI on financial data (only 18% would let AI decide alone). An **on-device/BYO-key** assistant ("how much did I spend on food in Q2?", "can I afford X?") fits Fingrom's positioning. **Bring-your-own assistant is now covered by the local MCP server (#701).** What remains: an in-app assistant for users without a desktop AI client (mobile), and offline categorization via the existing prediction |
| 17 | **Cash-flow calendar** | Wallet ("how payments will impact your cash flow"), Simplifi, Monarch. Project account balances forward from scheduled payments, which complements the Monte Carlo forecast |
| 18 | **"Safe to spend" summary** | PocketGuard's "In my pocket" and Simplifi's spending plan answer the most common question in one number |
| 19 | **Local API / MCP server** (✅ delivered for desktop in v8.7.0, #701) | Firefly's REST API, Actual's API (per-budget API keys in 26.12) and Lunch Money's API attract power users (Home Assistant, scripts). YNAB and Monarch now ship MCP servers so users can ask Claude/ChatGPT about their budget. **Done:** a local, opt-in MCP endpoint on desktop, read-only by default with optional add expense/income/transfer. Next: write access for budgets, goals and tags; a "created by assistant" marker or review queue (cf. Monarch Goldi's preview); MCP resources and prompts (e.g. a monthly review); a guide for connecting Claude Desktop and other clients; a mobile path (e.g. a desktop peer that proxies over P2P sync) |
| 20 | **Trips / events** | Money Lover events and Cashew tag requests: group spending for a trip in a foreign currency. Could be built on tags |
| 21 | **Need vs. want classification** | Cashew request. Supports 50/30/20 budgeting, which Monarch is recommended for |
| 22 | **Tax / business separation** | Monarch Plus (rental/business), Actual sales-tax split. Useful for freelancers |

---

## 6. What Users Are Looking For: Summary

Ranked from the strongest signals across surveys, review analyses and issue trackers:

1. **Ease of use and fast entry.** This is the #1 factor in Academy Bank's survey and Forbes 2026. Monefy and
   Realbyte win on speed of input.
2. **Low or no cost.** This is the #2 complaint category. Users moved from free Mint to $60–180/yr apps and resent it.
3. **Automatic import that does not break.** Bank sync is wanted, but its reliability is the top complaint. Users
   value graceful fallbacks (file import, notification capture).
4. **Flexible categorization:** custom categories and subcategories, tags, payees, rules.
5. **Clear reports and charts,** including custom ones.
6. **Sharing with a partner or family.**
7. **Privacy, security and data ownership:** biometrics, MFA, encryption, export, no data selling. Manual or
   local-first apps are seen as the low-risk option.
8. **Reminders for bills and renewals.**
9. **Debt, loan and goal tracking.**
10. **AI help** (categorization, Q&A). Adoption is now mainstream (~55% of Americans and ~61% of Gen Z use AI for
    money decisions, per TD Bank and BMO 2026 surveys as reported), but trust is low: only ~18% would let AI act alone.
    57% of US consumers say finance apps feel "too basic" for real life (Albert, Jan 2026). In the UK, 56% of adults
    used AI to help manage money in the past year (Lloyds).

---

## 7. Recommended Roadmap (proposal)

| Phase | Items | Why first |
| ----- | ----- | --------- |
| **Next** | Payees (#2; tags shipped in #672), rules (#3), bill/local notifications (#5), CSV/JSON export + importers for Ivy/Cashew/YNAB/Mint (#9), bulk edit/undo (#8.3), receipt attachments (#4, now standard in new trackers, §2.5) | Low effort, unblock everything else, and capture users of abandoned or stalled apps |
| **Then** | Expand direct integrations and notification coverage (#1), receipt OCR (#4, #321, #293), rollover (#6), loans (#7, #309), extend MCP tools and review of assistant-created records (#19) | High demand with an offline-first approach |
| **Later** | Custom reports (#8), household sharing (#11), investments (#15), in-app/on-device AI (#16), business/tax split for freelancers (#22) | Larger scope or external dependencies |
| **Positioning** | Reconsider the license for F-Droid/FLOSS perception. Add an analytics opt-out or a tracker-free flavor. Market Fingrom as "the maintained, free, cross-platform, private alternative to Mint/Ivy/Cashew", and as the budget app you can connect to your own AI with no cloud in between | Low cost, high trust impact |

---

## 8. AlternativeTo Deep Dive: the "personal-finance" tag (pages 1–33)

> Retrieved 2026-10-28 from [alternativeto.net/browse/all/?tag=personal-finance](https://alternativeto.net/browse/all/?tag=personal-finance).

**Method.** All 33 listing pages were crawled: 810 apps, not counting sponsored entries such as Quicken and PrivacyNotes.
The "about" page was opened for ~200 apps: every app on pages 1–3, every app with ≥3 likes on pages 4–8, ≥2 likes on
pages 9–15, and spot checks on pages 16–33. From those pages, **219 user comments** were collected and tagged by sentiment
and by what the user liked or disliked.

Caveats:
- The quotes come through a web-to-text extractor, so they may be slightly paraphrased.
- Many short 5★ reviews come from new accounts that AlternativeTo excludes from ratings. A few are self-promotion by the
  app's own developer and were discounted.
- Apps with 1 like were mostly not opened. These pages contain almost no comments.

### 8.1 Market landscape in numbers

| Metric | Value | Takeaway for Fingrom |
| ------ | ----- | -------------------- |
| Apps under the tag | 810 | A crowded category, but mostly long tail |
| Apps with ≤2 likes | 668 (82%); 387 have none | Only ~45 apps have more than 10 likes. With **11 likes, Fingrom is ~#46 by likes**, inside the visible head of the list |
| Comments by page | Pages 1–3: ~110; pages 4–15: ~110; pages 16–33: **1** | User attention sits on the first pages. Reviews and likes push an app up |
| Price model | Freemium 43% · Free 35% · Paid 22% | Free with no paywall is common in the list, but rare among apps that also cover many platforms |
| Open source (OSI license listed) | 117 (14%) | Most liked apps in the head are OSS: GnuCash, HomeBank, MMEX, Cashew, KMyMoney, Actual, Firefly |
| Platform coverage | Web/self-hosted only 39% · mobile only 28% · desktop only 12% · **mobile + desktop + web: 23 apps (3%)** | Fingrom's full coverage is a rare differentiator |
| Most common feature tags (of 202 opened apps) | Ad-free 90 · Dark mode 61 · Privacy focused 60 · Works offline 52 · Cash-flow analysis 46 · Multi-currency 42 · Recurring billing 41 · No registration 39 · Bank integration 37 · Cloud sync 32 | Privacy, offline use and ad-free have become the standard pitch. They are no longer a differentiator on their own |
| Themes in app descriptions (all 810) | Investments / net worth 18% · Privacy / no bank link 15% · Splitting / shared 14% · Subscriptions / bills 13% · Offline / local 8% · AI 6% · Debt 6% · Forecasting 5% · Receipt OCR 3% | New entrants on pages 16–33 cluster on: privacy (no bank login, import statements), splitting, subscription tracking, forecasting and AI categorization |

**Most-liked apps (head of the category)**

| Likes | App | Rating (n) | Model | License | What users praise most (from comments) |
| ----: | --- | :--------: | ----- | ------- | -------------------------------------- |
| 407 | GnuCash | 3.6 (16) | Free | GPL | Double-entry accuracy, OFX import with category suggestions. *Disliked:* clunky UI, no mobile/sync, week forced to start on Sunday |
| 145 | HomeBank | 3.5 (8) | Free | GPL | Simple, neat UI, dark theme, split transactions. *Disliked:* no bulk edit, no undo, CSV import without a column mapper |
| 126 | YNAB | — | Paid | Prop. | Sync, ease of use, bulk recategorize/rename. *Disliked:* limited reports |
| 118 | CountAbout | 4.0 (3) | Paid | Prop. | Easy setup, editable categories, Quicken import, Excel export, support. *Disliked:* no forecasting |
| 96 | MoneyManager Ex | 3.6 (7) | Free | GPL | Easy, CSV bank import, crypto/stock tracking, Syncthing sync. *Disliked:* dropped Android, Linux packaging, lost data on import |
| 90 | Cashew | **4.7 (14)** | Freemium | GPL | Modern Material You UI, "all tools work together", clean charts, Google Sheets/CSV, subscriptions, offline. *Disliked:* bill splitter can't record who paid |
| 47 | KMyMoney | 4.0 (3) | Free | GPL | Automatic payee creation, regex matching, bulk categorization, configurable dashboard, encryption |
| 39 | Buxfer | — | Paid | Prop. | Fast bug-fix support. *Disliked:* data loss, outages, refund issues |
| 38 | Actual Budget | 4.0 (5) | Free | MIT | Local-first, offline, clean design, sync, SimpleFIN. *Disliked:* no native mobile, CSV import without auto-categorization |
| 36 | Firefly III | 3.2 (8) | Free | AGPL | Feature-rich, private, PWA. *Disliked:* self-hosting skill needed, no sub-categories, budgets ignore refunds |
| 35 | Splitwise | 4.6 (7) | Freemium | Prop. | Trips, uneven splits, PayPal, reminders. *Disliked:* free tier cut back |
| 17 | Ivy Wallet | **4.8 (4)** | Freemium | GPL | "Best open source expense manager". *Disliked:* unmaintained, 2 embedded trackers (Firebase) |

### 8.2 What users like most (from 219 comments)

Sentiment: 142 positive · 41 negative · 36 mixed. The table below counts mentions per theme. A comment can count toward
more than one theme.

| # | Praised aspect | ~Mentions | Representative quotes / apps |
| - | -------------- | :-------: | ---------------------------- |
| 1 | **Ease of use, simplicity, quick start** | 49 | "Sweet and minimalistic. No menus to click-through to add an expense" (Buckwheat). "intuitive and simple for a senior citizen like me" (CountAbout). "more user-friendly than GnuCash" (Denaro, Grisbi) |
| 2 | **Import, sync, migration** | 32 | "Easy to download Quicken data" (CountAbout). "Importing bank transactions often suggests the right categories" (GnuCash). Sure + SimpleFIN. Cashew's Google Sheets. MMEX's Syncthing |
| 3 | **Modern, clean UI** | 31 | "fully featured modern Material You design" (Cashew). "best looking financial software for the Mac" (Banktivity) |
| 4 | **Charts, reports, insight and projections** | 18 | "Seeing your expenses projected for the year is the difference maker" (Neontra). "mainly its reports" (Moneydance). Overdraft warnings (Emma) |
| 5 | **Fast entry** | 17 | Voice "say and save" (Alloc8). A daily allowance from just "an amount and a date" (Buckwheat). "blitzingly fast" (Moneydance) |
| 6 | **Power and accuracy** | 16 | Double-entry, refunds, splits (Eqonomize!, GnuCash). Regex payee matching (KMyMoney) |
| 7 | **Free, no ads, no subscription** | 15 | "It is actually completely free" (Oinkoin). "No ads, most features are free. Registration is not mandatory" (Splital). "without worrying about monthly subscription fee" (Netfiscus) |
| 8 | **Responsive developer / active development** | 15 | "replied within minutes and fixed the issues" (Buxfer). "Development is active from 2006 to the present day" (Eqonomize!) |
| 9 | **Sharing and splitting** (trips, family, roommates) | 14 | "We use it with my family" (Moneon). "no-login part is THE killer-feature" (Kittysplit) |
| 10 | **Reminders and subscription overview** | 14 | "The renewal reminders alone are worth it" (Costloop). Bill reminders (Bobby). Automatic subscription detection (Emma) |
| 11 | **Multi-currency, investments, everything in one place** | 14 | "handles multiple currencies without breaking" (ECONOXI). Portfolio Performance, Capitally. A USD-only app was criticized (OneBudget) |
| 12 | **Cross-platform** | 13 | "It works on every platform. How wonderful!" (Cashew). Linux support (Denaro, Moneyspire). Android↔PC sync (MoneyMe) |
| 13 | **Privacy, local data, no login** | 12 | "Your data stays on your computer" (KMyMoney). "I do not want to give my bank data to third-party apps" (VestFin, Ashampoo) |
| 14 | **Attachments on records** | 2 | "attach one or more files to any record… really useful!" (Skrooge, Eqonomize!) |

**Top complaints (what makes users leave)**

| Complaint | ~Mentions | Examples |
| --------- | :-------: | -------- |
| Abandoned, unreliable or poor support | 16 | Ivy "no longer maintained", Buxfer data loss, Pibi "unfinished, abandoned", Quicken "bug-ridden" |
| Hard setup, learning curve, accounting knowledge needed | 13 | Firefly III (Docker, database), GnuCash and MMEX (bookkeeping), Portfolio Performance |
| No mobile app, no sync, missing platforms | 13 | GnuCash, Actual, Grisbi, MMEX (Android dropped), MoneyWiz (Apple only) |
| Missing features | 11 | No forecasting (CountAbout), no investments (HomeBank), no sub-categories (Firefly), no 4-weekly budget (Moneydance), fixed Sunday week start (GnuCash), no security in free tier (Toshl) |
| Import and editing friction | 10 | One-file-at-a-time QIF, no bulk edit, no undo, many clicks to categorize, CSV without auto-categorization |
| Limited bank coverage, distrust of third-party aggregators | 7 | Toshl/Kresus (bank coverage limited by country), PocketSmith (Yodlee), Ashampoo |
| Paywall, ads, billing | 7 | Splitwise free tier cut back, ads added to Splitser, PocketSmith surprise renewal, Financier sync costs extra |
| Trust: trackers, license, terms of service | 4 | Ivy (Firebase trackers), **Fingrom (license)**, MonkeyPeanuts (data-liability waiver) |

### 8.3 Implications for Fingrom

**Where Fingrom already answers the top praise and complaints:** free with no ads, cross-platform (only 3% of the
category), offline and private, no registration, multi-currency and crypto, forecasting (CountAbout users miss it), free
TOTP and biometrics (Toshl users miss these on the free tier), custom start of week and month (fixes GnuCash's Sunday-only
week and suits payday budgeting like Emma), CSV import with column mapping (HomeBank lacks it), and P2P sync without
self-hosting (Firefly's #1 barrier).

**Gaps confirmed by AlternativeTo comments** (these add evidence to §5):

| Gap | AlternativeTo evidence | Maps to |
| --- | ---------------------- | ------- |
| Payees, regex rules, auto-categorization on import | KMyMoney's most-praised feature. Actual and GnuCash comments ask for categorization on import | §5 #2, #3 |
| Bulk edit, multi-select, undo | HomeBank and KMyMoney complaints ("only edit one transaction at a time", "no undo") | **New**: add to P2 |
| Attachments on transactions | Skrooge and Eqonomize! praise | §5 #4 |
| Reminders for bills and renewals; a subscription view | Costloop, Bobby, Emma, Splitwise | §5 #5, #14 |
| Split with "who paid" | Cashew's only negative review, Splitwise's popularity | §5 #11 |
| Investment holdings | HomeBank criticism. Portfolio Performance, Capitally and Wealthfolio (35 likes) praise | §5 #15 |
| Daily allowance ("safe to spend per day") | Buckwheat's core praise | §5 #18 |
| Voice or quick entry | Alloc8 "say and save" | §5 #13 |
| Flexible budget periods (4-weekly, biweekly) | Moneydance complaint | **New**: extend the custom-period setting |
| Visible maintenance and fast support | The #1 complaint category. Ivy and Cashew users are looking for a maintained successor | Positioning |

**Listing and reputation actions (low effort, high impact)**

1. **Get reviews.** Fingrom has 11 likes but **zero positive reviews**. Its only two comments are negative and sit at
   the top of the page. Apps with 4–14 reviews (Cashew 4.7, Ivy 4.8) dominate social proof. Add an in-app "Rate us on
   AlternativeTo" link (e.g. in About or after a milestone) and ask existing users on GitHub/Discord.
2. **Fix the license perception.** The top comment says "This application is not open source". Either relabel the
   listing as *source-available / freeware* or move to an OSI license (see §4 perception risks, F-Droid #208).
   Answer the comment with a factual reply.
3. **Complete the feature tags.** The listing tags already include privacy, offline, E2E encryption and multi-currency.
   Missing tags: *Multiple languages*, *Keyboard shortcuts*, *Biometric / Two-factor authentication*, *Budgeting*,
   *Forecasting*, *Split bills*, *Peer-to-peer sync*, *Home-screen widget*, *Accessibility*, *Charts / Data
   visualization*. Users filter the list by these tags.
4. **Lead the description with ease of use.** Ease of use is the #1 praised aspect (49 mentions), well ahead of privacy
   (12). Keep privacy, but open with simplicity and fast entry: "simple, free, every platform, no account".
5. **Register Fingrom as an alternative to the apps people are leaving:** Ivy Wallet (unmaintained), Cashew, Mint,
   MoneyManager Ex (dropped Android), Toshl, Wallet, Money Lover, Monefy.

---

## 9. December 2026 Update (since 2026-11-24)

**Fingrom changes reflected above**
- Free-form tags with a tag filter and a "Search by Tags" page (#672, #696). §5 #2 is now about payees only.
- Six more direct bank integrations: Teller (US), Monzo and Starling (UK), Investec (South Africa), Up (Australia),
  Akahu (New Zealand) (#677–#683).

**Market changes**

| Date | Event | Impact |
| ---- | ----- | ------ |
| Nov 5 → Dec 3 | Claude Personal Finance beta, then all US paid users | AI assistants as a free-with-subscription tracker (§2.4) |
| Nov 12 | Perplexity Personal CFO in 17 EU countries | First AI finance assistant with bank data in Fingrom's EU markets |
| Nov 13 | Gemini reads Google Wallet; free for all US users | Subscription and price-hike detection becomes free for the mass market |
| Oct 21 → Nov 19 | Monarch MCP back; YNAB MCP for Claude/ChatGPT | "Connect your budget to your AI" becomes a standard feature for paid apps |
| Oct 27 | Copilot Money "Money Assistant" agent (iOS) | Still no Android, so Android users stay open to alternatives |
| Nov 30 | Monarch: Chance of Success forecast, YTD budgets, new Recurring (beta) | Forecasting competition. Fingrom's Monte Carlo stays free |
| Nov 2026 | YNAB new assign mode, Spending Breakdown, iOS file import | Faster entry and simpler reports in the category leader |
| Nov–Dec | Actual 26.11 (auto bank sync, tag reports), 26.12 (Enable Banking + Akahu GA, API keys) | Actual now covers EU and NZ banks, overlapping Fingrom's integrations |
| Nov 9 | New small Play Store trackers keep launching (e.g. "Budget App: Expense Tracker") | Long tail keeps growing. Reviews and listing quality decide visibility (§8.3) |

**New takeaways**
1. The baseline of "see my spending + subscriptions + upcoming bills" is becoming a free feature of AI assistants
   in the US. Fingrom should lean on what they lack: offline/local data, no Plaid, regional banks, budgeting control,
   and multi-platform apps (incl. Linux/desktop).
2. Price-hike detection on recurring payments (Gemini) is a cheap, high-value addition to the subscription view (§5 #14).
3. A read-only local MCP endpoint (§5 #19) is the privacy-preserving answer to "can I ask my AI about my budget?"
4. Actual Budget now overlaps on Enable Banking and Akahu. Fingrom's edge over it remains native mobile apps and
   serverless P2P sync.

---

## 10. Mid-December 2026 Update (since 2026-12-05)

**Fingrom changes reflected above**
- **AI Assistants (MCP), v8.7.0 (#701):** a local, token-protected MCP server on desktop with 7 read tools and opt-in
  write tools for Bills, Invoices and Transfers. The matrix (§3) now shows MCP ✅ and AI Q&A ⚠️. §5 #19 is delivered
  for desktop, and #16 is partly covered.
- Integration tests in the CI quality gate on Android and iOS (#260). Web form focus fix (#707). The Snap build no
  longer uses deep links (#706).

**Market changes**

| Date | Event | Impact |
| ---- | ----- | ------ |
| Dec 2 | Copilot for Households (shared access, per-user ownership, no extra fee) | Household sharing is now table stakes among paid US apps (Monarch, YNAB, Copilot). It raises the priority of §5 #11 |
| Dec 3 | Goodbudget: Face ID lock | Biometric lock is spreading. Fingrom already has TOTP + biometrics |
| Dec 15 | Monarch Goldi AI assistant (beta, all members), Recurring 2.0 (beta) | In-app agents move from answering to acting (with a preview). Recurring/subscription views keep improving (§5 #14) |
| Dec 15 | Vima Budget launches (indie envelope app, $99.99/yr) | New entrants copy YNAB at the same price. Free envelope/rollover (§5 #6) stays a gap that would set Fingrom apart |
| Dec 2026 | Actual 26.12: dashboards controllable via API, Amethyst theme | Actual keeps expanding automation. Fingrom's MCP covers a similar need locally |
| Nov–Dec | Wealthfolio 3.x (budgets, goals, mobile), Sure releases | Local-first investment trackers are adding budgeting. Pressure on §5 #15 |
| Dec 13 | Expense AI 2.1 (batch receipts, webhooks) | Receipt OCR and automation hooks are basic features of small trackers (§2.5) |
| 2026 | AI-accounting funding wave (Basis, Rillet, Accrual, Collective), QuickBooks/Xero agents, price rises | Freelancers face higher prices for simple tracking. Possible niche for §5 #22 |

**New takeaways**
1. Fingrom now has a privacy-first answer to "connect my budget to my AI". Promote it (store listings, AlternativeTo
   tags: *AI-powered*, *MCP*) before more local-first rivals copy it.
2. The next AI step in the market is **acting with confirmation**. Fingrom's write tools should leave an audit trail
   (who created a record) and possibly a review state.
3. Receipt scanning and household sharing are the two features most often shipped by competitors this month. Both are
   still open in §5 (#4, #11).

---

## Sources

- Fingrom implementation snapshot (2026-11-24): [README feature list](../README.md), notification parser/controller under `lib/_classes/integration/notification/`, direct integrations under `lib/_classes/integration/`.
- Android platform: [NotificationListenerService](https://developer.android.com/reference/android/service/notification/NotificationListenerService), including notification-access permission and listener callback behavior.
- Open banking providers: [Enable Banking documentation](https://enablebanking.com/docs/), [SimpleFIN specification](https://www.simplefin.org/), [Wise Platform documentation](https://docs.wise.com/).
- Current competitor update: [Monarch October 2026 product update](https://www.monarch.com/blog/october-product-update), including MCP, savings recommendations and transaction/report filters.
- December 2026 update (retrieved 2026-12-05):
  AI assistants — [TechCrunch: ChatGPT personal finance](https://techcrunch.com/2026/05/15/openai-launches-chatgpt-for-personal-finance-will-let-you-connect-bank-accounts/),
  [TechCrunch: Claude Personal Finance](https://techcrunch.com/2026/11/05/claude-can-now-analyze-your-spending-with-its-new-personal-finance-tool/),
  [Google: Google Wallet in Gemini](https://blog.google/innovation-and-ai/products/gemini-app/google-wallet-gemini-app/),
  [Plaid: Perplexity Personal CFO in Europe](https://plaid.com/en-eu/blog/perplexity-personal-cfo-europe/),
  [Era: agent-native finance](https://era.app/articles/what-is-agent-native-finance),
  [FF News: Era raises $6M](https://ffnews.com/newsarticle/funding/era-raises-6m-to-bring-ai-powered-wealth-care-to-every-american-partners-with-cerebras-to-pioneer-next-gen-financial-intelligence/);
  vendors — [Monarch What's New](https://www.monarch.com/whats-new), [YNAB What's New](https://www.ynab.com/whats-new),
  [YNAB: Connect to ChatGPT & Claude](https://www.ynab.com/whats-new/connect-ynab-to-chatgpt-claude),
  [9to5Mac: Copilot Money Assistant](https://9to5mac.com/2026/10/27/copilot-money-gets-even-better-with-new-ai-powered-money-assistant/),
  [Actual 26.11.0](https://actualbudget.org/blog/release-26.11.0), [Actual releases](https://actualbudget.org/blog/tags/release),
  [Firefly III on GitHub](https://github.com/firefly-iii/firefly-iii);
  pricing — [Treasury: Monarch cost (Nov 2026)](https://treasury.sh/learn/how-much-does-monarch-money-cost), [Treasury: Copilot cost (Nov 2026)](https://treasury.sh/learn/how-much-does-copilot-money-cost);
  roundups — [CNBC Select: Best budgeting apps 2026](https://www.cnbc.com/select/best-budgeting-apps/), [Finimize](https://finimize.com/content/best-budgeting-apps-of-2026-which-one-fits-the-way-you-handle-money);
  surveys — [Albert survey (Jan 2026)](https://www.morningstar.com/news/pr-newswire/20260129ny73894/new-survey-from-albert-the-personal-financial-assistant-app-reveals-americans-real-financial-struggles-and-launches-ai-assistant-to-help), [MoneyFlock: AI budgeting agents 2026 (TD Bank/Plaid figures)](https://www.moneyflock.com/contents/articles/ai-budgeting-agents-2026-how-to-automate-your-money);
  new apps — [IndieTower: Budget App: Expense Tracker](https://indietower.com/apps/android/com.budgetapp.expensetracker), [AlternativeTo: Ivy Wallet open-source alternatives](https://alternativeto.net/software/ivy-wallet--track-your-income-expenses-and-budget/?license=opensource)

- Mid-December 2026 update (retrieved 2026-12-19):
  Fingrom — `lib/_classes/integration/mcp/` (server, tools, settings), [README](../README.md), `assets/l10n/upgrade_en.md` (8.7.0);
  vendors — [PR Newswire: Monarch launches Goldi](https://www.prnewswire.com/news-releases/monarch-launches-goldi-an-ai-financial-assistant-that-finds-money-youre-missing-and-helps-you-act-on-it-302968229.html),
  [Monarch: Recurring 2.0 (beta)](https://help.monarch.com/hc/en-us/articles/56439150723732-Using-Recurring-2-0-Beta),
  [Monarch release notes (Releasebot)](https://releasebot.io/updates/monarch),
  [Copilot Dispatch](https://copilot.money/dispatch), [Finny: Copilot for couples](https://getfinny.app/blog/copilot-money-for-couples),
  [Goodbudget](https://goodbudget.com/), [EIN Presswire: Vima Budget](https://www.einnews.com/pr_news/960817208/after-years-on-ynab-indie-app-developer-launches-vima-budget-the-envelope-budgeting-app-he-wanted),
  [Actual 26.12.0](https://actualbudget.org/blog/release-26.12.0), [YNAB release notes](https://www.ynab.com/release-notes),
  [Wealthfolio download](https://wealthfolio.app/download/), [Sure (OpenTechHub)](https://www.opentechhub.io/sure/),
  [AppInstitute: budgeting apps 2026](https://appinstitute.com/budgeting-apps/), [Kiplinger: best budgeting apps 2026](https://www.kiplinger.com/personal-finance/how-to-save-money/best-budgeting-apps);
  bank assistants — [Starling Assistant press release](https://www.starlingbank.com/news/starling-launches-agentic-ai-assistant/),
  [Fintech.global: Starling for business](https://fintech.global/2026/08/24/starling-launches-ai-assistant-for-business-banking/),
  [Lloyds: agentic AI assistant](https://www.lloydsbankinggroup.com/insights/launching-the-uks-first-agentic-ai-financial-assistant.html);
  expense trackers — [Expense AI (Google Play)](https://play.google.com/store/apps/details?id=ai.myexpense.app&hl=en_US),
  [TrackR (Google Play)](https://play.google.com/store/apps/details?id=com.ritik.trackr&hl=en_US);
  accounting and spend management — [newmarketpitch: AI accounting funding tracker](https://newmarketpitch.com/blogs/news/ai-accounting-list-deals),
  [Agentpedia: QuickBooks vs Xero vs Digits vs Rillet](https://agentpedia.codes/blog/best-ai-financial-analysis-accounting-agents-2026),
  [Carly: AI accounting category map](https://www.usecarly.com/blog/ai-accounting-software/),
  [Agentic AI Accounting: MoneyCo](https://agenticaiccounting.com/article/f36a1a47-a0bb-4d7a-b688-4a0761276654),
  [FreelancerProfit: accounting for freelancers 2026](https://freelancerprofit.com/best-accounting-software-for-freelancers/),
  [TheGuideX: small-business accounting prices](https://theguidex.com/resources/best-accounting-software-small-business),
  [ChooseMyStack: Ramp vs Brex vs Divvy vs Expensify](https://choosemystack.com/blog/ramp-vs-brex-vs-divvy-vs-expensify),
  [AgentCFO: expense management with AI](https://agentcfo.org/guides/expense-management-software/)

- Roundups and pricing: [Penny Hoarder: Best budgeting apps 2026](https://www.thepennyhoarder.com/budgeting/best-budgeting-apps/),
  [Forbes Advisor: Best budgeting apps 2026](https://www.forbes.com/advisor/banking/best-budgeting-apps/),
  [Rocket Money: Best budgeting apps](https://rocketmoney.com/learn/personal-finance/best-budgeting-apps),
  [NerdWallet: Best budget apps](https://www.nerdwallet.com/finance/learn/best-budget-apps?advid=2),
  [WalletHub: Best budget apps](https://wallethub.com/best-budget-apps)
- Surveys: [Academy Bank: Role of budgeting apps (2025)](https://www.academybank.com/assets/files/PGxTMoi1/Role_of_Budgeting_Apps_in_Personal_Finance.pdf)
- Mint shutdown: [Tiller: Mint FAQ and alternatives](https://tiller.com/mint), [Yahoo Tech: Mint alternatives](https://tech.yahoo.com/article/the-best-budgeting-apps-to-replace-mint-143047346.html)
- Monarch: [Penny Hoarder review](https://www.thepennyhoarder.com/budgeting/monarch-money-review/), [Monarch release notes](https://releasebot.io/updates/monarch)
- YNAB: [YNAB complaints](https://pocketclear.app/blog/ynab-complaints-problems.html), [YNAB review 2026](https://envelopebudgeting.com/articles/ynab-review), [v26.20 backlash](https://mwm.ai/articles/ynab-v26-20-adds-ceo-book-ads-sparks-user-outrage-over-ui-changes-in-june-2026)
- Copilot: [Penny Hoarder review](https://www.thepennyhoarder.com/budgeting/budgeting-copilot-money-review/), [Envelope Budgeting review](https://envelopebudgeting.com/articles/copilot-money-review)
- Complaints analysis: [Unstar: budgeting apps ranked 2026](https://unstar.app/it/blog/ynab-vs-rocket-money-vs-monarch-budgeting-apps-ranked-2026), [Gerald: budgeting app limitations](https://joingerald.com/learn/financial-wellness/budgeting-apps-feature-limitations-guide)
- Wallet (BudgetBakers): [Release notes 9.2.12](https://www.apkmirror.com/apk/budgetbakers-com/wallet-budget-tracker/wallet-budget-expense-tracker-9-2-12-release/)
- Mobile trackers: [Neowin: best budgeting apps for Android](https://www.neowin.net/news/these-are-the-best-budgeting-apps-for-android/), [Android Headlines](https://www.androidheadlines.com/best-money-management-android-apps), [GummySearch: Reddit expense tracker reviews](https://gummysearch.com/tools/best-products/expense-tracker/)
- Toshl / Bluecoins / MoneyWiz: [Toshl alternatives](https://alternativeto.net/software/toshl/?p=6), [Bluecoins alternatives](https://alternativeto.net/software/bluecoins/?p=3), [MoneyWiz 2026 vs 3](https://help.wiz.money/en/articles/4563902-what-is-the-difference-between-moneywiz-2021-and-moneywiz-3), [Setapp reviews](https://setapp.com/de/apps/moneywiz/customer-reviews)
- Open source: [OpenAlternative: budgeting apps](https://openalternative.co/categories/productivity-utilities/personal-finance-management/budgeting-apps),
  [Firefly III docs](https://docs.firefly-iii.org/explanation/firefly-iii/about/introduction/),
  [Actual Budget: GoCardless](https://actualbudget.org/docs/advanced/bank-sync/gocardless/),
  [Code with Andrea: Cashew code review](https://codewithandrea.com/videos/code-review-cashew-app/),
  [Ivy Wallet on AlternativeTo](https://www.alternativeto.net/software/ivy-wallet--track-your-income-expenses-and-budget/about/),
  [Maybe alternatives](https://alternativeto.net/software/maybe)
- Feature-request trackers (sorted by 👍, retrieved via GitHub API on 2026-10-25):
  [actualbudget/actual](https://github.com/actualbudget/actual/issues?q=label%3Afeature+sort%3Areactions-%2B1-desc),
  [jameskokoska/Cashew](https://github.com/jameskokoska/Cashew/issues?q=sort%3Areactions-%2B1-desc),
  [Ivy-Apps/ivy-wallet](https://github.com/Ivy-Apps/ivy-wallet/issues?q=sort%3Areactions-%2B1-desc),
  [lyskouski/app-finance](https://github.com/lyskouski/app-finance/issues)
- AlternativeTo crawl (2026-10-28): [personal-finance tag, pages 1–33](https://alternativeto.net/browse/all/?tag=personal-finance),
  app "about" pages and user comments, e.g. [GnuCash](https://alternativeto.net/software/gnucash/about/),
  [Cashew](https://alternativeto.net/software/cashew--expense-budget-tracker/about/),
  [Fingrom](https://alternativeto.net/software/fingrom/about/)
