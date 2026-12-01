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
