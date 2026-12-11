# Academic Quiz & Automated Certificate Generation Portal

A full-stack Academic Quiz and Certificate Generation web application built for **Nandha Arts and Science College (B.Sc. Information Technology)**.

## Key Features

- **Unified Portal Login (`Student Name` + `Register Number`)**:
  - **No separate Admin Login page or tab**: Students enter Name + Register Number cleanly without passwords.
  - **Admin + Participant Access (`NISHANTH BL` / `25UINT033`)**: Signing in with `25UINT033` on the same login form grants **both** full quiz participation (taking topics/250-Q exam and earning certificates) **and** the private **Admin Control Panel** inside the dashboard.
- **10 Academic Topics (25 Questions Each) + Full 250-Question Exam**:
  1. Indian Knowledge System
  2. National Education Policy
  3. Ethics & Culture
  4. Tamilians and Their Literature
  5. General Science, Technology and Education
  6. Computer Science
  7. Economics and Commerce
  8. History & Freedom Struggle
  9. Sports
  10. Current Affairs
  - Take any individual topic (25 questions, 30-minute independent countdown + red alert & extra-time tracking) **or** take **All 10 Topics — Comprehensive Quiz (250 Questions)** at once with elapsed `HH:MM:SS` tracking.
- **Selectable Certificate Designs & Instant PDF**:
  - Preview and select between **Royal Black & Gold** and **Purple Marble & Gold** certificate templates directly in the dashboard.
  - Passing (`>= 50%`) automatically generates a Certificate of Achievement with **only** the 7 permitted fields (no signatures or signature lines), supporting **Download PDF (A4 Landscape)** and **Print**.
- **Integrated Admin Control Panel**:
  - Manage all student results, registered students, delete/reset attempts, export CSV, and view/add/edit/delete questions across all 10 topics (250 questions).

## Project Structure

```text
├── index.html                  # Main entry page (GitHub Pages & Live Server root)
├── css/styles.css              # Responsive Navy Blue & White academic theme
├── js/
│   ├── config.js               # API base URL auto-detection + GitHub Pages backend config
│   ├── pdf.js                  # Offline-capable binary PDF 1.4 generator (A4 Landscape)
│   ├── certificate.js          # Dynamic certificate canvas renderer
│   └── app.js                  # Application controller, quiz timer, dashboard, admin UI
├── assets/
│   ├── certificate-template.png
│   └── nasc-logo.png
├── data/
│   └── seed_questions.json     # 10 topics x 25 curated academic MCQs (server-only)
├── server/
│   ├── QuizServer.cs           # Zero-install Windows HTTP + API + persistent DB server
│   ├── QuizServer.ps1          # PowerShell runner (loads QuizServer.cs natively)
│   └── node/server.js          # Node.js + Express backend for cloud deployment
├── supabase/schema.sql         # PostgreSQL / Supabase relational schema & RLS policies
├── start-server.bat            # One-click Windows server launcher
├── package.json                # Node.js backend manifest
├── .env.example                # Environment variable template
└── .vscode/                    # VS Code Tasks & Live Server configuration
```

## Running in VS Code (Windows — Zero Extra Installs Required)

1. Open this folder in **Visual Studio Code**.
2. Copy `.env.example` to `.env` if `.env` is not present and verify `ADMIN_ID`, `ADMIN_PASSWORD`, and `TOKEN_SECRET`.
3. Run the backend server using either:
   - **VS Code Task**: Press `Ctrl+Shift+B` (runs `Start Academic Quiz Portal Server`), **or**
   - Double-click `start-server.bat`, **or**
   - In VS Code terminal: `.\start-server.bat`
4. Open `http://localhost:3000/` in your browser (or use **VS Code Live Server** on port `5500` — `js/config.js` automatically connects Live Server to `http://localhost:3000`).

### Running with Node.js (Optional / Cross-Platform)

```bash
npm install
cp .env.example .env
npm start
```

## GitHub & Online Publishing Instructions

> **Important:** GitHub Pages hosts **static files only** (`index.html`, CSS, JS, images) and **cannot execute backend APIs or write to a database**. To publish online with full multi-student database persistence and server-side grading:

1. **Deploy the Backend (`server/node/server.js`)** to a Node.js host such as **Render**, **Railway**, or **Fly.io** (set environment variables from `.env.example`: `ADMIN_ID`, `ADMIN_ALIAS_ID`, `ADMIN_NAME`, `ADMIN_PASSWORD`, `TOKEN_SECRET`).
   - Optionally connect **Supabase PostgreSQL** using `supabase/schema.sql` for managed Postgres storage.
2. **Update `js/config.js`**:
   Set `window.PORTAL_API_BASE_URL = 'https://your-backend-url.onrender.com';` inside the `.github.io` branch.
3. **Publish Frontend on GitHub Pages**:
   - Push the repository to GitHub (`.gitignore` automatically excludes `.env`, `node_modules/`, and local `data/portal_db.json`).
   - Go to **Repository Settings → Pages → Deploy from branch (`main` / `/ (root)`)**.
   - Because `index.html` and `.nojekyll` are at the repository root, GitHub Pages serves the site cleanly without 404 or blank screen errors.

## Security Notes

- **Answer Key Protection**: `data/seed_questions.json` and `/api/admin/*` are blocked from public static access and student API responses. Scores are calculated exclusively on the server.
- **Student Login Limitation**: Because student login uses only **Student Name + Register Number** (no student password), it provides session convenience rather than cryptographic identity verification. Production deployments should pair register numbers with institutional SSO or passcodes if high-stakes exam proctoring is required.
- **Admin Protection**: Administrator access requires server-verified credentials (`ADMIN_ID` + `ADMIN_PASSWORD`) and an HMAC-SHA256 signed `role=admin` token.
