/* RaBbLE-Aether — Firefox user.js
 * Managed by RaBbLE-OS: config/firefox/user.js
 * Deployed via: ansible/roles/apps/tasks/browsers.yml
 * Applied at every Firefox startup (values are locked until this file is removed).
 */

// ── Theme enablement ────────────────────────────────────────────────
// Allow userChrome.css and userContent.css to load
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Force dark mode for all web content rendering (respects prefers-color-scheme)
user_pref("ui.systemUsesDarkTheme", 1);

// Dark content rendering (0=dark, 1=light, -1=auto)
user_pref("browser.theme.content-theme", 0);

// The void, not Firefox grey, behind a blank tab and a page that has not painted yet (dark pages only).
// A pref takes only a value, so palette.py keeps it in step.
user_pref("browser.display.background_color.dark", "#0a0010");

// ── Density ─────────────────────────────────────────────────────────
// Normal density — tab height controlled by userChrome.css, not FF compact mode
user_pref("browser.uidensity", 0);

// ── Scale ───────────────────────────────────────────────────────────
// VSCodium runs at window.zoomLevel 1 = 1.2x. So that a px token (ring, gap, corner, font) is the same size in both apps,
// Firefox runs at 1.2x too. devPixelsPerPx is absolute, not a factor: it is the display scale times 1.2. The laptop panel is
// scale 2 (niri config), so 2.4. On an output at another scale, change it: 1.2 x scale (scale 1.3333 -> 1.6).
// Web pages scale with it, as VSCodium's editor does.
user_pref("layout.css.devPixelsPerPx", "2.4");

// ── New tab noise reduction ─────────────────────────────────────────
user_pref("browser.newtabpage.activity-stream.showSponsored",            false);
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites",    false);
user_pref("browser.newtabpage.activity-stream.feeds.topsites",           false);
user_pref("browser.newtabpage.activity-stream.feeds.section.highlights", false);
user_pref("browser.newtabpage.activity-stream.feeds.snippets",           false);

// ── Fonts ────────────────────────────────────────────────────────────
// Default page fonts to RaBbLE-Aether typefaces
user_pref("font.name.sans-serif.x-western",  "Exo 2");
user_pref("font.name.monospace.x-western",   "Share Tech Mono");
// Minimum font size guard
user_pref("font.minimum-size.x-western",     10);

// ── Scrollbars ───────────────────────────────────────────────────────
// Wayland/GTK overlay scrollbars (thin, matches userContent.css scrollbar-width:thin)
user_pref("widget.gtk.overlay-scrollbars.enabled", true);
