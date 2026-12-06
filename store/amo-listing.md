# Firefox Add-ons (AMO) listing: Tab Rehab

Copy-paste source for addons.mozilla.org → Developer Hub → Submit a New Add-on. Keep in sync with `listing.md`.

## Upload
- File: `dist/tab-rehab-<version>-firefox.zip` (run `./build.sh`).
- Distribution: **On this site** (listed on addons.mozilla.org).
- Platforms: Firefox desktop only (the dashboard is built for a desktop browser).
- "Do you need to submit source code?": **No.** The zip is the plain, unminified source. No build step, bundler or transpiler.
- Add-on ID (fixed forever once published): `tab-rehab@tabrehab`. Minimum Firefox: 140.

## Listing
**Name:** Tab Rehab
**URL slug:** tab-rehab
**Summary (max 250 chars):**
Too many tabs? A free tab manager for chronic tab hoarders. Close, park or snooze tabs with undo, turn them into to-dos, and watch your tab count go down. Nothing leaves your device.

**Categories:** Tabs · Productivity
**Tags:** tabs, tab manager, productivity, focus, to-do
**Homepage:** https://jorgesousa.github.io/tab-rehab/
**Support site:** https://github.com/jorgesousa/tab-rehab/issues
**License:** MIT (LICENSE in the repo)
**Privacy policy:** https://jorgesousa.github.io/tab-rehab/privacy.html

**Description:**

Hi. I have 347 tabs open.

If that sounds familiar, welcome. Tab Rehab is a free, open-source tab manager for people with too many tabs: recovery for chronic tab hoarders, one tab at a time. A gentler OneTab alternative that never makes you lose a tab.

You don't keep tabs open because you like clutter. You keep them because you're afraid of losing them, and because half of them are secretly a to-do list. Tab Rehab answers that fear: everything you close can be undone, parked, snoozed or turned into a to-do. Nothing gets lost.

WHAT IT DOES
• See every tab in one dashboard, grouped by site or window. Search with "/".
• Rehab session: one tab at a time, oldest first. Keep (K), To-do (T), Snooze (S), Bookmark (B), Park (P) or Close (C).
• Quick wins: close duplicates, empty tabs, old searches and error pages in one click.
• Stale tabs: find what you haven't opened in 1 to 30 days and park it all at once.
• Park: save tabs to a list and close them. Restore them later, back into the window they came from.
• Snooze: close a tab now and have it reopen by itself tonight, tomorrow or next week.
• To-dos: turn "I kept this open so I don't forget" into a note with a reminder.
• Bookmarks: save tabs worth keeping for good, in the folder you choose.
• Hall of Shame: your 5 longest-ignored tabs, ranked and roasted.
• Relapse alerts: one gentle nudge when you climb back up, measured against your own best. Quiet hours, easy to pause.
• Windows: spot lonely and forgotten windows and merge them into one.
• Right-click any tab (or several) to park it, turn it into a to-do or snooze it.
• Recovery: your own progress. "You started at 347. Today: 41." and "You've let go of 812 tabs. You needed 6 back."
• Tab count on the toolbar icon (green, amber, red), right-click to park or save as to-do, Alt+Shift+T to open.

SAFETY NET
• Undo after every close, park or to-do.
• A progress bar on big closes, so you always know it's working.
• "Recently closed" log of everything Tab Rehab closed.
• Asks before parking more than 10 tabs.
• Export and import a JSON backup any time.

PRIVACY
What happens in rehab stays in rehab. Everything is stored on your device. No accounts, no servers, no analytics, no telemetry. Tab Rehab never sends your tabs, URLs or anything else anywhere.

Works in Chrome, Edge, Brave, Arc and Firefox. Free and open source: github.com/jorgesousa/tab-rehab

Built by Jorge Sousa.

## Data collection
The manifest declares `data_collection_permissions: { required: ["none"] }`. Tab Rehab collects and transmits nothing; all data stays in local extension storage.

## Notes to reviewer
Tab Rehab is a local-only tab manager. No network requests, no remote code, no analytics. All data is kept in storage.local.
- Permissions: tabs (list and close tabs), storage + unlimitedStorage (parked lists, to-dos, settings), alarms (snooze and reminders), notifications (reminders and an optional nudge), contextMenus (right-click "Park" / "Save as to-do"), bookmarks (only when the user clicks "Bookmark").
- innerHTML: lists are rendered with template strings; every tab- or user-supplied value (title, URL, names) goes through `esc()` (dashboard.js, line 16), which escapes & < > " '.
- To try it: open a few tabs, click the toolbar icon, try "Rehab session", "Close all" on a site group (then Undo), and "Park all".

## Firefox differences
- Notifications have no buttons in Firefox: clicking the relapse alert opens a Rehab session ("Later today" is Chrome only).
- Site icons come from the open tab with the same site; parked items without an open tab show a plain globe.

## Screenshots
Reuse `store/screenshot-*.jpg` (1280×800).
