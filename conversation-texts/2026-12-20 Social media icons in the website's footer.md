# Social media icons in the website's footer

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Its images are in images\2026-12-20 Social media icons in the website's footer\, shown or linked where they came. Private: never commit or share.

---

### Dani · 2026-12-20 21:13

"C:\Users\someo\Dropbox\Studio\website\social media icons.png"
can you edit photoshop files?

![Dani's image 001](<../images/2026-12-20 Social media icons in the website's footer/001 Dani.png>)

---

### Claude · 2026-12-20 21:14

Yes. Photoshop 2027 is installed on your computer, so I can control it with scripts and edit the real file. Layers, effects and text all stay as they are, as if you had made the changes yourself.

For example, I could open `social media icons.psd`, change the green on every icon, and export each icon as its own PNG for the website.

Two things to know:
- Photoshop will open on your screen while I work.
- I'd keep a backup of the PSD before saving over it.

I also checked one icon close up. There's a thin grey line along its edge, between the green and the background. If that's what you want fixed, I can do it.

What would you like changed?

---

### Dani · 2026-12-20 21:20

can you make me a widget or a plegin for my website that contains these social media icons? the one on my website footer (the template or widget that creates a menu in my widget page doesn't show. either that or help me figure out why it ddo4sn't show

---

### Claude · 2026-12-20 21:21

I'm looking at your live site's footer to find why the icons don't show.

I found the cause. Now I'm checking the exact green in your icons so I can suggest a colour.

Your footer icons stopped showing because the plugin they came from is switched off.

**Why they don't show**

- The icons came from a widget called **OceanWP: Social**, which is part of a plugin called **Ocean Extra**.
- An old copy of your home page in the Internet Archive shows Ocean Extra was running on 17 August 2026. Today it's still installed, but switched off.
- When a widget's plugin is off, the widget shows nothing. That's why the third column of your footer is empty.
- WooCommerce is switched off too, which fits with closing the shop. Ocean Extra was probably switched off at the same time.

**What I recommend**

Leave Ocean Extra off. I'll make you a small plugin of your own, like DM Custom SEO, called **DM Social Icons**:
- It uses your own icons from `social media icons.psd`, redrawn as sharp outlines so they stay crisp at any size. This also removes the thin grey edge.
- It gives you a widget for the empty footer column. You can change its links yourself in the widget.
- It also gives you a short code, `[dm_social]`, for the pages where the new website texts put the icons: The game, About and Contact.
- Visitors can't send it anything, so it adds no new way into the site.
- I'll test it on a test copy of WordPress first. Your steps are to upload the zip and drag the widget into the empty column.

Turning Ocean Extra back on would also bring the icons back. But you'd get the old icons and the old accounts: X, Facebook, Instagram, LinkedIn, Pinterest and YouTube, all under danimillistudio.

**Before I start**

Q1. Which icons should it show? I recommend Instagram, YouTube and LinkedIn, as in the footer of the new website texts.

Q2. Which links? I recommend instagram.com/vildlykta and youtube.com/@vildlykta. For LinkedIn, I'd use the page your old footer linked to, linkedin.com/company/danimilli.

Q3. Which colour? I recommend your icons' own green, #bdd7a6, turning mustard (#c09320) when the mouse is over them, like your other footer links.

---

### Dani · 2026-12-20 21:26

instagram.com/vildlykta
tiktok.com/@vildlykta
facebook.com/vildlykta
pinterest.se/vildlykta
linkedin.com/in/danimilli
youtube.com/channel/UCL8ihsKJMz5_AL9FYdcUtGw

it shouls show icons for these links
i'd like to be able to change the color in the plugin file itself. i assume it will be php?

---

### Claude · 2026-12-20 21:27

Six icons, with the colours set at the top of the plugin's PHP file. This is about an hour's work: cut the icons from your PNG, redraw them as outlines, write the plugin, then test it on a test copy of WordPress.

Next I'll cut the six icons out of your PNG and redraw each one as an outline.

The redrawn icons match your drawing, with no grey edge. Next I'll write the plugin.

Now I'll tidy the colour fallback and move the tracing script into the tools folder, so it writes the icons straight into the plugin file.

The six icons are now in the plugin file. Next I'll test the plugin on a test copy of WordPress with your theme, OceanWP.

Git Bash rewrote the test copy's paths. I'll start it again with that turned off.

WordPress 7.2 with OceanWP is running, the same WordPress version as your site. The widget editor finds the widget. Now the pages themselves:

Next, a picture of how the icons will look in your real footer: your live home page, with the widget's output placed in the empty column.

Two layout problems. On tablets the row breaks 5 + 1, with YouTube alone underneath. And on phones the column is narrower than I expected. I'll measure the widths.

Now the rows break evenly: one row on phones and wide screens, 3 + 3 on tablets. Next I'll check that the colour changes when the mouse is over an icon.

Hovering turns the icon mustard; the others stay green. Last check: the older PHP version 7.4, which the plugin also promises to support.

While the PHP 7.4 copy starts, I'll pack the plugin into a zip for upload.

PHP 7.4 works too, with no warnings. I'll stop the test copy, then check one thing on YouTube: your new-website texts link to youtube.com/@vildlykta, but you gave me a channel address.

Both addresses lead to the same channel, so nothing conflicts. Now the README and the website texts.

The plugin is ready and tested, and yes, it's PHP. Nothing on your site has changed yet: you upload it yourself. Upload this file: `C:\Users\someo\Dropbox\Studio\website\tools\dm-social-icons.zip`.

**What it does**
- It shows your six icons, each linking to the address you gave me: Instagram, TikTok, Facebook, Pinterest, LinkedIn and YouTube.
- I redrew the icons from your PNG as sharp outlines, so they look the same as your drawing at any size, without the grey edge.
- On wide screens and phones they sit in one row. In the narrow tablet column they wrap 3 + 3.
- The colour changes to mustard when the mouse is over an icon.
- It adds a widget, **DM Social Icons**, for the footer. It also adds a short code, `[dm_social]`, if you want the icons on a page.

**Changing the colour**

The settings are at the top of `dm-social-icons.php`, under SETTINGS:

```php
'color'       => '#bdd7a6',   // the icons' own green
'hover_color' => '#c09320',   // under the mouse
```

The size, the space between icons and the links are in the same place.

In WordPress, you can change them under Plugins › Plugin File Editor › DM Social Icons, then press **Update File**. A new version from me would replace that file, so tell me your colours first and I'll keep them.

**Your steps**
1. Plugins › Add New Plugin › Upload Plugin: choose the zip, then Install Now and Activate.
2. Appearance › Widgets: in the footer's third column, delete the old OceanWP: Social widget.
3. In the same column, press **+**, choose **DM Social Icons**, then press **Update**.
4. If the footer doesn't change, clear the cache in one.com's Performance Tools.

**Tests**
- I tested it on test copies of WordPress 7.2, your version, with your theme, OceanWP. I used both a new and an old PHP version, and saw no errors.
- I also placed it in a copy of your live footer at four screen widths. To see that picture, open `C:\Users\someo\AppData\Local\Temp\claude\s\892656474385\scratchpad\pg\frames.png`.

**Other changes**
- The Footer section of `2026-12-19 new website texts.md` now lists the six icons instead of "Instagram · YouTube · LinkedIn".
- `tools\README.md` now describes the plugin and your steps.
- Your YouTube channel address and youtube.com/@vildlykta are the same channel, so the links on the site agree.

![Claude's image 002](<../images/2026-12-20 Social media icons in the website's footer/002 Claude to Dani.png>)

---

### Dani · 2026-12-20 21:39

Your YouTube channel address and youtube.com/@vildlykta are the same channel, so the links on the site agree.
the handle can chanage by id doesn't

---

### Claude · 2026-12-20 21:39

You're right: the handle can change, but the channel ID can't. So the ID address is the one to use anywhere a link has to keep working.

- **The plugin** already uses the ID address you gave me.
- **The new-website texts** used the handle in one place: the home page's Schema, the hidden list of your accounts that Google reads. I've changed it to `https://www.youtube.com/channel/UCL8ihsKJMz5_AL9FYdcUtGw`.
- **The live site** isn't affected: that Schema hasn't been uploaded yet, so it will go up with the ID address.

The page texts still say "as vildlykta". I left those as they are, since that's your name on YouTube, not a link.

---

### Dani · 2026-12-20 21:58

workd great thanks. lett's close

---

### Claude · 2026-12-20 21:58

I'll close the session: save the conversation, make the picture book, and commit and push claude-logs. First I'm checking how the scripts work and where the website's status is kept.

The plugin is live, but the plain home page address still serves the old cached page. I'm checking what visitors get.

Now the session's text.

---

Closed on 20 December 2026 at about 22:00: DM Social Icons 1.0.0, Dani's own WordPress plugin (Dropbox\Studio\website\tools), shows six of her icons in danimilli.com's footer, linking to Instagram, TikTok, Facebook and Pinterest as vildlykta, LinkedIn as danimilli and YouTube by its channel ID. It replaces the OceanWP: Social widget, empty since Ocean Extra was switched off. Dani installed it, and it works. The home page's Schema in the new website texts now uses the channel ID too; not uploaded yet. The plain home page address was still served from one.com's cache without the icons at 22:00.
