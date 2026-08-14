# StudySphere — CBSE Class 12 Study Materials

A static-first, responsive educational platform built with vanilla HTML, CSS and JavaScript. It deliberately avoids paid services and avoids presenting unverified material as official CBSE content.

## Features
- Responsive homepage and subject directory
- Data-driven subjects, chapters, resources and quizzes
- Client-side resource search and filtering
- Reusable MCQ quiz engine with scoring and explanations
- Light/dark/system theme with localStorage persistence
- Chapter notes, formulae, practice and FAQ sections
- One real generated PDF demonstrating the download flow
- Honest unavailable/demo states
- 404 fallback, legal/information pages and mailto contact
- Sitemap, robots.txt and manifest
- GitHub Pages-compatible `404.html`

## Tech stack
The app uses plain HTML/CSS/JavaScript to keep the deployment simple, fast and free. No framework or API is required for the core experience.

## Local installation
1. Install Python 3 (or use any static web server).
2. Open a terminal in this project folder.
3. Run `python -m http.server 5173`.
4. Open `http://127.0.0.1:5173/`.
5. Stop the server with Ctrl+C.

No `npm install` is required.

## Build check
Run:

`python3 scripts/build.py`

This validates required files and generates `404.html` from `index.html` for static SPA fallback hosting.

Run source checks with:

`python3 scripts/test.py`

## Content architecture
For this compact starter build, structured content is currently centralized in `src/app.js` as arrays/objects so the whole project can be understood easily. As the library grows, move these structures into `src/content/subjects`, `src/content/resources`, `src/content/questions` and `src/content/quizzes` without changing the reusable UI functions.

### Add a subject
Add an object to `subjects`:

```js
{
  id: 'example-subject',
  name: 'Example Subject',
  stream: 'Science',
  icon: 'Ex',
  description: 'Short original description.',
  chapters: [['chapter-slug', 'Chapter Name']]
}
```

### Add a chapter
Add a slug/name pair to the subject's `chapters` array and add matching detail data to `chapterDetails`.

### Add a resource
Add an object to `resources` with `id`, `title`, `subject`, `chapter`, `type`, `difficulty`, `tags`, `description`, `contentStatus` and `available`. If a PDF exists, add `fileUrl` pointing to a real file under `public/`.

### Add a PDF
Put the real PDF in `public/pdfs/...`, then set `fileUrl` to `/pdfs/...`. Do not mark an unavailable file as downloadable.

### Add a quiz
Add question objects to `quizBank`:

```js
{
  id: 'unique-id',
  subject: 'physics',
  chapter: 'electric-charges-and-fields',
  question: 'Original question text',
  options: ['A','B','C','D'],
  answer: 1,
  explanation: 'Original explanation',
  difficulty: 'Medium'
}
```

### Add a verified PYQ
Only use `contentStatus: 'VERIFIED_OFFICIAL'` after checking the actual primary source. Store source metadata with the question/resource, including source name, source URL, year, verification date and verification status. Never infer a year from memory or generate a plausible question and label it a PYQ.

### Change colors
Design tokens are at the top of `src/styles.css` in the `:root` block and dark-theme variables in `[data-theme=dark]`.

## Deployment
### GitHub Pages
1. Create a GitHub repository.
2. Upload the project files.
3. Enable Pages for the repository's deployment branch.
4. Because this is a client-side router, keep `404.html` in the published root; it mirrors `index.html` so deep links can fall back to the app.
5. Open the generated GitHub Pages URL.

### Cloudflare Pages / Netlify / Vercel
Upload/connect the repository as a static site. Publish the project root. If the provider supports rewrite rules, rewrite unknown routes to `/index.html` for the cleanest SPA deep-link behavior.

## Contact
The contact page intentionally uses a `mailto:` link. It does not claim a message was sent by a backend.

## Content integrity
This starter contains original study text, original practice questions and clearly labelled demo content. It contains no question labelled as an official CBSE PYQ. Official CBSE information should be added only after source verification.

## Known limitations
- The starter content set is intentionally small.
- The current implementation keeps data in one JS module for simplicity; a larger deployment should split content into files.
- No user accounts, cloud bookmarks or server-side submissions are implemented.
- Browser automation/Lighthouse scoring is not included in this environment; source-level checks and local HTTP serving were performed.
