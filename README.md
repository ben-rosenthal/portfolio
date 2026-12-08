# Benjamin Rosenthal portfolio

Personal portfolio site: about, career journey, case studies, and contact.

- **Edit the page:** `portfolio-prototype.html` (all copy lives in the `CASES` and `STOPS` blocks near the bottom).
- **Build:** run `.\tools\build.ps1` in PowerShell. It writes the deployable site to `docs/`, which GitHub Pages serves.
- **Resume PDF:** the site serves a public copy with no phone number or email. The source of truth is still the vault's `Artifacts/Career/Benjamin Rosenthal 2026 Resume.md`; when it changes, mirror the text into `tools/resume-public.html` and run `.\tools\make-resume-pdf.ps1`, which writes `assets/Benjamin-Rosenthal-Resume.pdf`. Never copy the vault PDF here: it has the phone and email. (`tools/resume.html` is the older hand-built version.)
- **Contact form:** posts to Web3Forms, which emails each message to Ben. Set `FORM_KEY` in `portfolio-prototype.html` to the access key from web3forms.com; until then the form is hidden on the live site and shows a draft note locally.
- **Preview the build:** `.\tools\serve.ps1`, then open http://localhost:8787.
- **Publish:** commit and push to `main`. GitHub Pages serves `docs/` at https://benjamin-rosenthal.com within a minute or two. The domain is registered at Cloudflare, with DNS-only records pointing to GitHub Pages.
- **Decisions and copy inputs** live in the Obsidian vault (Projects/Career Portfolio), not here.
- **Share image:** `.\tools\make-share-image.ps1` redraws `assets/share.png`.
