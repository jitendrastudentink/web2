# Studentink main site (web2)

Static HTML site for https://studentink.octopod.co.in/. There is no build step: the files in this folder are the site.

## Make the upload zip

You need git and zip. macOS and Linux have both. On Windows use WSL, because Git Bash has no `zip`.

```bash
git pull
./make-zip.sh                # the zip goes to ~/Desktop
./make-zip.sh ~/Downloads    # or to any folder you name
```

You get a file like `studentink-main-site-upload-v12-2026-12-04-b221cac.zip`:

- `v12` is one more than the highest `vN` zip already in that folder, so the number only counts zips on your own machine.
- `b221cac` is the git commit the zip was made from. Use it to tell which code is inside.

The zip contains every file git tracks, placed at the root of the zip (`index.html`, `.htaccess`, `assets/...`). These are left out:

| Left out | Why |
|---|---|
| `community.html`, `blog/` | Served from octopod.co.in by the StudentinkWeb Laravel repo |
| `README.md`, `make-zip.sh` | Developer files, not for the server |

If you have uncommitted changes, the script lists them and asks before it continues. Edited files go in as they are on your disk. New files go in only after `git add`.

## Before you make the zip

- **Changed a CSS or JS file?** Bump its `?v=` in every page that loads it, for example `assets/css/index.css?v=20261021.3` to `?v=20261204`. The server tells browsers to keep CSS and JS for a year (see `.htaccess`), so without a new `?v=` visitors keep seeing the old file.
- **Added a page?** Add its URL to `sitemap.xml`.
- **Champions page content** (championships, videos, Instagram posts) comes from `https://octopod.co.in/api/champions` and is edited in the Faculty dashboard under Champions, not in `studentink-champions.html`.
- **Changed `community.html`, `blog.css` or `blog.js`?** Make the same change in the StudentinkWeb Laravel repo by hand. Its `community.css` has extra rules of its own, so edit it rather than replacing it.

## Upload

1. Upload the zip to the folder that serves studentink.octopod.co.in and extract it there, replacing the existing files.
2. Delete the zip from the server.
3. Extracting never deletes anything. If you removed a file from the repo, delete it on the server by hand.
4. Open the pages you changed with a hard refresh (Cmd+Shift+R or Ctrl+Shift+R) and check them.
