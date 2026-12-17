clh.io
======

This repo contains the sourcecode for my website, [clh.io](http://clh.io)

Site is built using [Hugo](http://gohugo.io/)

## Layout

- `config.toml` – site config, including the author "about" card (bio, job, location), menus and theme params
- `content/` – posts (`content/post/`) and pages (`content/page/`). Anything with `draft: true` is excluded from a normal build
- `themes/hugo-tranquilpeak-theme-custom/` – a customized, vendored copy of the [Tranquilpeak](https://github.com/kakawait/hugo-tranquilpeak-theme) theme, committed in this repo
  - `layouts/partials/consulting.html` – the intro text on the home page ("I am a Green Bay, Wisconsin based...")
  - `layouts/partials/about.html` – the about card that reads from `[author]` in `config.toml`
- `static/` – images and other files copied as-is into the site
- `public/` – generated site output, committed (see Deploying)
- `CNAME` – custom domain (`clh.io`) for GitHub Pages

## Dependencies

- **Hugo** (the only build dependency). The site was built with a 2018-era Hugo and the theme is old (`min_version = 0.20`). Hugo **0.55.6** is known to build it correctly; newer versions may break the theme templates, so if a build fails, try that version first. Download a binary from the [Hugo releases page](https://github.com/gohugoio/hugo/releases/tag/v0.55.6); no install is needed.
- **git** and push access to `git@github.com:codyhanson/codyhanson.github.com.git`, for deploying.
- **Node/Grunt** – *only* if you change the theme's source in `themes/hugo-tranquilpeak-theme-custom/src/` (SCSS and JS). Its `package.json` and `Gruntfile.js` compile that into the theme's `static/` folder, which is committed. Plain content edits do not need Node. Scripts: `npm start` (dev build), `npm run prod` (production build).
- External services referenced by the site: Google Analytics (`UA-` ID in `config.toml`, a legacy ID), and the Gravatar and iconfinder images for the author picture.

## Preview locally

Run from the repo root:

    hugo server --destination /tmp/clh-preview --baseURL http://localhost:1313/

Then open <http://localhost:1313/>. The `--destination` flag keeps the preview out of the committed `public/` folder. Add `-D` to also show drafts.

## Deploying

Branches:

- `hugo` – the source branch (what you work and commit on)
- `master` – the published site, which GitHub Pages serves. It is a subtree of `public/`
- `gh-pages` and `source` – older branches, not used by the current process

`deploy.sh` does the following:

1. `hugo` builds the site into `public/`
2. commits `public/` to the `hugo` branch and pushes it
3. `git subtree push --prefix public origin master` publishes `public/` as the `master` branch

Run it from the repo root on the `hugo` branch with a clean working tree, because it commits with `git add public` and pushes without asking. Commit your content changes first.
