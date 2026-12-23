# Plandalf for Camaleon CMS

Setup guide with screenshots: https://plandalf.com/docs/websites/camaleon

Sellers need a Plandalf account. Free for your first $2k in sales.

Download [v1.0.0](https://github.com/plandalf/cama_plandalf/releases/download/v1.0.0/cama_plandalf-1.0.0.gem) into your Rails project. Run `gem install --local cama_plandalf-1.0.0.gem`, add `gem "cama_plandalf", "1.0.0"` to Gemfile, run `bundle install --local` with your other dependencies installed and restart Rails. In Plugins choose Install for Plandalf on each site. Open Settings and save your shop's Plandalf host for Deadline timers. Defaults are admin.plandalf.dev, Live and Load on every page off.

An administrator or author with content_shortcodes permission can paste these shortcodes into a post or page. Put each on its own line.

    [plandalf_buy_button link='course' label='Buy now' frame='modal' size='standard' align='left' css='plandalf-button' timer='spring']
    [plandalf_checkout link='course' mode='test']
    [plandalf_deadline_timer slug='spring' frame='bar']

The Buy button opens a Checkout. The inline Checkout takes payment in the page. The Deadline timer shows time remaining. Replace course with a Checkout link (last path segment) or slug. Replace spring with a Timer slug. Use letters, digits, underscores and hyphens. Omit timer on the button if unused. Invalid links hide the element.

* Button text uses label. Alignment uses align with left, center or right. CSS class uses css.
* Opens as uses frame with modal (Centred box), slideout (Panel from the side), bottom (Sheet from the bottom) or fullscreen (Full screen). Checkout size uses size with standard, compact, wide or fullscreen.
* Shows as uses frame with inline (In the page), bar (Floating bar) or banner (Strip at the top of the page).
* Mode uses mode with live or test. Omit for the site default. Add your site's address in Plandalf under Settings > Advanced > Test domains and connect a Stripe test account. Without both the checkout is live even when you choose Test.

Themes must render the_content and the_head. The browser loads https://<host>/js/plandalf-sdk.js once asynchronously on pages with elements or optionally every public page. The script can request Checkout and timer data. No API key or server calls to Plandalf. Remove duplicate scripts. See https://plandalf.com/docs/help/troubleshooting#csp.

Remove the shortcodes before uninstalling to prevent leftover text. Uninstall in Plugins, clear Front Cache using its cache action, remove the Gemfile entry, run bundle install, restart Rails and purge any CDN cache.

Tested 23 December 2026 with Camaleon CMS 2.9.4, Rails 8.1.4.1, Ruby 3.4.8 and SQLite in Chrome: settings, a refused host, pages written in the visual editor, a bad link and the default theme at 1280 and 390 wide with all three elements. Install, removal and reinstall were tested too. No test payment. MIT licence.
