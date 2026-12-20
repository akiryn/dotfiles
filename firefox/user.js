// Firefox 启动时重新应用这些偏好。删除条目后，可在 about:config 重置已保存的值。

// Interface
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
user_pref("browser.compactmode.show", true);
user_pref("browser.uidensity", 1);

// Toolbar
user_pref("browser.toolbars.bookmarks.visibility", "never");

// Tabs
user_pref("sidebar.verticalTabs", false);
user_pref("browser.tabs.closeWindowWithLastTab", false);

// One-line layout
user_pref("userchrome.navbar-tabs-oneliner.tabs-on-right.enabled", true);

// Automatically hide the downloads button
user_pref("browser.download.autohideButton", true);

// Firefox Home
user_pref("browser.startup.homepage", "about:home");
user_pref("browser.newtabpage.enabled", true);

// Homepage appearance
user_pref("browser.newtabpage.activity-stream.hideLogo", false);
user_pref("browser.newtabpage.activity-stream.showSearch", true);

// Homepage content
user_pref("browser.newtabpage.activity-stream.feeds.topsites", false);
user_pref("browser.newtabpage.activity-stream.feeds.section.topstories", false);
user_pref("browser.newtabpage.activity-stream.feeds.section.highlights", false);
user_pref("browser.newtabpage.activity-stream.widgets.enabled", false);
user_pref("browser.newtabpage.activity-stream.showWeather", false);

// Sponsored content
user_pref("browser.newtabpage.activity-stream.showSponsoredCheckboxes", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
user_pref("browser.newtabpage.activity-stream.showSponsored", false);

// Session
user_pref("browser.sessionstore.max_tabs_undo", 50);
user_pref("browser.sessionstore.max_windows_undo", 5);
user_pref("browser.startup.page", 3);

// 显示完整网址。仅开启 trimURLs 时才需要考虑 trimHttps
user_pref("browser.urlbar.trimURLs", false);
user_pref("browser.urlbar.trimHttps", true);
user_pref("browser.urlbar.trending.featureGate", false);

// 跟踪保护与 GPC
user_pref("browser.contentblocking.category", "strict");
user_pref("privacy.globalprivacycontrol.enabled", true);

// 数据上报
user_pref("datareporting.policy.dataSubmissionEnabled", false);
user_pref("datareporting.healthreport.uploadEnabled", false);
user_pref("datareporting.usage.uploadEnabled", false);
user_pref("toolkit.telemetry.enabled", false);

// 实验
user_pref("app.shield.optoutstudies.enabled", false);

// 扩展、功能推荐与新标签页赞助内容
user_pref("browser.discovery.enabled", false);
user_pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons", false);
user_pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features", false);

// 书签菜单、页内查找与 PDF
user_pref("browser.bookmarks.openInTabClosesMenu", false);
user_pref("findbar.highlightAll", true);
user_pref("browser.download.open_pdf_attachments_inline", true);

// AI 功能与本地机器学习
user_pref("browser.ai.control.default", "blocked");
user_pref("browser.ml.enable", false);
user_pref("browser.ml.chat.enabled", false);
user_pref("browser.ml.chat.menu", false);
user_pref("browser.tabs.groups.smart.enabled", false);
user_pref("browser.ml.linkPreview.enabled", false);

// 平滑滚动。垂直滚轮倍率以 100 为基准
user_pref("apz.overscroll.enabled", true);
user_pref("general.smoothScroll", true);
user_pref("general.smoothScroll.msdPhysics.enabled", true);
user_pref("mousewheel.default.delta_multiplier_y", 300);
