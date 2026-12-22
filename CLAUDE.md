# CV website — notes for Claude

Static CV site on GitHub Pages: https://lionellam.github.io/cv/ (repo `lionellam/cv`, branch `main`).
How the site works is in `SITE_SPEC.md`; themes are in `THEMES.md`.

## Working rules

- Content lives in `content.js` (`RESUME_DATA`). Bump `lastUpdated` with every CV content change.
- Commit and push only when the owner asks, one approval each time. After a push, check that the live file matches the local one.
- Commit with the Git name and email already set on this machine. Never set or override them, and never use a placeholder or made-up address: GitHub credits a commit to whoever's account has that address. To credit an AI assistant, use a `Co-Authored-By` line. Before pushing, `git log @{u}.. --format='%ae%n%ce' | grep -vxcF "$(git config user.email)"` should print 0. If Git has no email set, stop and ask the owner.
- Leave the untracked `.claude/` folder alone.

## The CV PDF and its Claude Design source

The **Download CV** button (`index.html`, `js/layout-sidebar.js`) opens `files/lionellam-cv.pdf`.

- **Source:** the owner's Claude Design file "LionelLam-CV-2027-v2-Master": https://claude.ai/artifact/LCFymfX2DZC7jJBNLiybfV
  It's private, so it only opens for the owner when signed in to Claude.
  It has five fixed A4 artboards: `project/Main.dc.html` (page 1) and `project/Page-2.dc.html` to `Page-5.dc.html`, with the layout in `project/canvas.json`.
- **Editing:** the owner edits the design by hand, so read the latest version before every change and keep their edits. Text doesn't flow between pages, so check that each page still fits after a change. If a page is added or removed, update the "Page x of y" footers, the "Continues on the next page..." lines and `canvas.json`.
- **The CV and the website differ on purpose in these ways:**
  - the CV has no Languages skills;
  - the CV lists the Azure Fundamentals certification, and the website leaves it out;
  - the CV's PMI volunteer heading is "PMI Singapore Chapter", without dates;
  - under the NEA role, the CV names the division ("Meteorological Observations and Systems Division, Meteorological Service Singapore, National Environment Agency"); the website names only the employer;
  - the CV shows the owner's mobile number and personal email, by their choice.

  Facts must match in both: roles, employers, dates, skills, certifications and credential IDs. The wording doesn't have to match. The CV is meant to be more detailed, and many of its bullets are fuller versions of the website's. Neither is the authoritative version; which one leads depends on the change. When one changes, ask the owner whether the other should change too, and which way.

### Making the PDF

Claude Design's own PDF export makes each page a picture with invisible text behind it, at about 3.8 MB. The site uses a real-text version (about 0.2 MB) made from the same pages:

1. Read the design's five `.dc.html` files and save them into one folder, outside the repo.
2. Run this command, replacing `<that folder>` with the folder from step 1:
   ```bash
   swift tools/make-cv-pdf.swift <that folder> files/lionellam-cv.pdf
   ```
   This needs an internet connection for the Google Fonts (Hanken Grotesk). Each page should report its fonts as loaded, and page 1 should report 9 links.
3. Check the result before committing:
   - the page count is right and every page is A4;
   - every word in the design appears in the PDF;
   - the links are the same;
   - words with "ffi" or "ff", like "Office" and "Traffic", read back correctly;
   - nothing is cut off or overlapping when the pages are rendered.
4. The owner also keeps a copy in their OneDrive CV folder (`…/Career/CVs/LionelLam-CV-2027/`, for example `LionelLam-CV-2027-v1.pdf`). Ask before adding to or renaming anything there.
