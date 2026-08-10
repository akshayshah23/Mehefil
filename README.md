# Daru Wala — Mehfil

Mobile-responsive static site for GitHub Pages.

## Important YouTube limitation

YouTube IFrame API error **150** means the video owner has disabled embedding. This cannot be bypassed by JavaScript, a playlist parameter, or a YouTube API key.

This version:
- is responsive on phones/tablets/desktops
- adds explicit PREV/NEXT controls
- attempts playlist controls through the YouTube IFrame API
- detects an embedding restriction and gives an "Open playlist in YouTube Music" fallback
- keeps the single playlist ID:
  `PLeatb7hupNV_AWUl_7ttbsKeCQh8tF5N4`

For reliable custom mood buttons, the best approach is to use six known video IDs that allow embedding. A YouTube Data API key can retrieve playlist item IDs/titles, but it does NOT override embedding restrictions.

## GitHub Pages

Upload `index.html` (and any assets) to a GitHub repository. GitHub Pages can publish static HTML/CSS/JS directly from a repository.

Example repository:
`daru-wala-mehfil`

Then:
1. GitHub → repository → Settings → Pages
2. Source: GitHub Actions, or Deploy from a branch
3. Publish the branch containing `index.html`
4. Your site will be at:
   `https://YOUR-USERNAME.github.io/daru-wala-mehfil/`

Do not upload a YouTube API key to a public repository unless it is appropriately restricted. For this version, no API key is required.
