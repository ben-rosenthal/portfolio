# Benjamin Rosenthal portfolio

Personal portfolio site: about, career journey, case studies, and contact.

- **Edit the page:** `portfolio-prototype.html` (all copy lives in the `CASES` and `STOPS` blocks near the bottom).
- **Build:** run `.\tools\build.ps1` in PowerShell. It writes the deployable site to `docs/`, which GitHub Pages serves.
- **Resume PDF:** edit `tools/resume.html`, then print it to `assets/Benjamin-Rosenthal-Resume.pdf` (one Letter page).
- **Preview the build:** `.\tools\serve.ps1`, then open http://localhost:8787.
- **Publish:** commit and push to `main`. GitHub Pages serves `docs/` at https://benjamin-rosenthal.com within a minute or two. The domain is registered at Cloudflare, with DNS-only records pointing to GitHub Pages.
- **Decisions and copy inputs** live in the Obsidian vault (Projects/Career Portfolio), not here.
- **Share image:** `.\tools\make-share-image.ps1` redraws `assets/share.png`.
