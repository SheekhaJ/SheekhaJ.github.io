# My Website - [sheekhaj.github.io](https://sheekhaj.github.io/)

Created using [Jekyll](http://jekyllrb.com/). 

Developed and hosted on [Github Pages](https://pages.github.com/). 

Using [Hyde](http://hyde.getpoole.com/) template by [@mdo](https://twitter.com/mdo)

Have questions or suggestions? Feel free to [open an issue on GitHub](https://github.com/SheekhaJ.github.io/issues/new) or [ask me on Twitter](https://twitter.com/ShikhaJariwla).

## Writing a new post

### One-time setup
Uses Homebrew Ruby (the macOS system Ruby is too old):
```sh
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
bundle install
```

### 1. Start a draft
```sh
scripts/new-post.sh "My post title" "Engineering"
```
Categories: `Engineering` (software, hands-on AI tips), `Career Growth` (mentoring, job search, growth in tech), `Productivity Blog`.
This creates `_drafts/my-post-title.md`. Fill in `description` (shown in search results and link previews) and `tags`.

### 2. Preview locally
```sh
bundle exec jekyll serve --drafts --livereload
```
Open http://localhost:4000. Drafts are only visible with `--drafts`; they are never published.
Local previews are not counted in Google Analytics.

### 3. Images
Put images in `assets/images/posts/<post-slug>/` and reference them as
`![Description of the image](/assets/images/posts/<post-slug>/image.png)`.

### 4. Publish
```sh
scripts/publish-post.sh _drafts/my-post-title.md
```
This moves the draft to `_posts/` with today's date. Commit and push; GitHub Pages rebuilds the site in a minute or two.
The post's URL will be `https://sheekhaj.github.io/YYYY/MM/DD/my-post-title/`.

### After publishing
- Per-post analytics: Google Analytics → Reports → Engagement → Pages and screens.
- New posts are added to `/sitemap.xml` and `/feed.xml` automatically.
- Old post URLs (before Dec 2026) redirect via `redirect_from` in each post's front matter; keep those lines.
