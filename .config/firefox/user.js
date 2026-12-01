// Applied on every Firefox start. Tracked in yadm (public); link into a profile with:
//   P=~/Library/Application\ Support/Firefox/Profiles/<profile>
//   ln -s ~/.config/firefox/user.js "$P/user.js"; ln -s ~/.config/firefox/chrome "$P/chrome"
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
user_pref("sidebar.revamp", true);
user_pref("sidebar.verticalTabs", true);
// Launcher always present and collapsed; userChrome.css hides it until hover.
user_pref("sidebar.visibility", "always-show");
user_pref("browser.compactmode.show", true);
user_pref("browser.uidensity", 1); // compact
// Enables Firefox's ⌃U "Open Tabs" panel, which userChrome.css uses as the pin switch.
user_pref("sidebar.openTabsPanel.enabled", true);

// ---- Startup and new tab ----
user_pref("browser.startup.homepage", "chrome://browser/content/blanktab.html");
user_pref("browser.newtabpage.enabled", false);
user_pref("browser.newtabpage.activity-stream.widgets.sportsWidget.enabled", false);
user_pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons", false);
user_pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features", false);
user_pref("browser.disableResetPrompt", true);

// ---- Tabs, find, zoom, fonts ----
user_pref("browser.ctrlTab.sortByRecentlyUsed", true);
user_pref("findbar.highlightAll", true);
user_pref("toolkit.zoomManager.zoomValues", "0.3,0.5,0.67,0.8,0.9,1,1.05,1.1,1.2,1.33,1.5,1.7,2,2.4,3");
user_pref("font.size.variable.x-western", 15);

// ---- Address bar ----
user_pref("browser.urlbar.suggest.quicksuggest.sponsored", false);
user_pref("browser.ml.chat.provider", "https://chatgpt.com");

// ---- Passwords and autofill (handled by a password manager) ----
user_pref("signon.rememberSignons", false);
user_pref("extensions.formautofill.addresses.enabled", false);
user_pref("extensions.formautofill.creditCards.enabled", false);

// ---- Privacy and prefetching ----
user_pref("privacy.globalprivacycontrol.enabled", true);
user_pref("network.dns.disablePrefetch", true);
user_pref("network.prefetch-next", false);
user_pref("network.http.speculative-parallel-limit", 0);

// ---- DevTools ----
user_pref("devtools.toolbox.host", "right");
user_pref("devtools.editor.keymap", "vim");
user_pref("devtools.cache.disabled", true);
user_pref("devtools.netmonitor.persistlog", true);
user_pref("devtools.dom.enabled", true);
