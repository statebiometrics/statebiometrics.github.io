# Forest Biometrics Lab website

A static website for GitHub Pages. It uses plain HTML and CSS, with no build tools and no Jekyll.

## Folder layout

| Path | Page |
|---|---|
| `index.html` | Home |
| `people/index.html` | People |
| `research/index.html` | Research (current and completed projects) |
| `publications/index.html` | Publications |
| `resources/index.html` | Resources (useful links) |
| `news/index.html` | News (replaces "Blog") |
| `style.css` | All colors, fonts and layout |
| `images/people/` | Lab member photos, named `lastname.jpg` |
| `home/`, `projects/`, `useful-links/`, `blog/` | Redirects, so links to the old Google Sites pages still work |

## Publish on GitHub Pages (about 15 minutes)

1. **Photos (optional, 2 min).** Open R, run `setwd()` on this folder, then `source("get_photos.R")`. This downloads the lab photos from the old Google Site into `images/people/`. If a photo is missing, the page shows the person's initials in a circle instead.
2. **Create a GitHub account** at https://github.com.
3. **Create a repository.** Click **+** and then **New repository**. Name it `YOURUSERNAME.github.io`, set it to **Public**, and click **Create repository**.
4. **Upload the files.** On the new repository page, click **uploading an existing file**. Drag in *everything inside this folder*, including the subfolders. Don't drag the folder itself. Then click **Commit changes**.
   - `.nojekyll` is a hidden file and may not show up for dragging. The site works without it.
5. **Turn on Pages.** Go to **Settings**, then **Pages**. Under **Source**, choose **Deploy from a branch**. Set the branch to `main` and the folder to `/ (root)`, then click **Save**.
6. After 1–2 minutes, the site is live at `https://YOURUSERNAME.github.io`.

## Use www.statebiometrics.com (optional)

1. In **Settings**, then **Pages**, then **Custom domain**, enter `www.statebiometrics.com` and click **Save**.
2. At your domain registrar's DNS settings, remove the Google Sites records and add the following:
   - `CNAME` record: host `www`, value `YOURUSERNAME.github.io`
   - `A` records: host `@`, with the values `185.199.108.153`, `185.199.109.153`, `185.199.110.153` and `185.199.111.153`
3. Once GitHub shows the DNS check as successful, tick **Enforce HTTPS**. DNS changes can take from a few minutes up to 48 hours.

## Editing later

- **Edit text:** open a file on GitHub, click the pencil icon, make your changes, and click **Commit changes**. The site updates in about a minute.
- **Add a publication:** in `publications/index.html`, copy one `<li>...</li>` line under the right year and edit it.
- **Add a person:** in `people/index.html`, copy one `<li class="person">...</li>` block, change the text and the photo name, and upload the photo to `images/people/`. Keep the `alt="Portrait of ..."` text accurate.
- **Add a news post:** `news/index.html` contains a commented template you can copy.
- **Change colors:** edit the variables at the top of `style.css`. The current colors meet WCAG AA contrast.

## Accessibility features

The site includes a skip link, semantic landmarks (header, nav, main, footer), one `h1` per page with a logical heading order, and `aria-current` on the active menu item. It also has visible focus outlines, descriptive link text, alt text on images, AA color contrast, a responsive layout, and support for the reduced-motion setting.
