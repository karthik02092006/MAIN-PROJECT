# Quick Learn - Multilingual Learning & Assessment Portal ⚡

Welcome to **Quick Learn**, a clean, modern, and neat multilingual web application designed to empower students and teachers with interactive lessons, quizzes, and instant translation across 6 languages.

---

## 🌟 Key Features

1. **User Login (Separate Student & Teacher Portals)**
   - **Student Access**: Study lessons, take quizzes, view instant grades and answer breakdowns.
   - **Teacher Access**: Monitor student assessment results, review class KPI statistics (average scores, submission logs), and publish study announcements.
   - Passwords are hashed and stored by the Node.js server; login state uses an HTTP-only session cookie.
   - Dedicated sign in and sign up for both **Students** and **Teachers**, verified and authenticated by the backend.
   - **One-Click Demo Credentials**:
     - **Student**: `student@quicklearn.com` / `student123`
     - **Teacher**: `teacher@quicklearn.com` / `teacher123`

2. **Language Selection (Preferred Mother Tongue)**
   - Choose your preferred mother tongue from the persistent navbar selector anytime:
     - 🇬🇧 **English**
     - 🇮🇳 **Bengali (বাংলা)**
     - 🇮🇳 **Santali (ᱥᱟᱱᱛᱟᱲᱤ)**
     - 🇮🇳 **Hindi (हिन्दी)**
     - 🇮🇳 **Tamil (தமிழ்)**
     - 🇮🇳 **Telugu (తెలుగు)**
     - 🇮🇳 **Marathi (मराठी)**
     - 🇪🇸 **Spanish (Español)**
     - 🇫🇷 **French (Français)**
     - 🇩🇪 **German (Deutsch)**
   - Lesson summaries and UI labels dynamically adapt to your selected mother tongue.

3. **Text Translation Studio**
   - Translate text between any of the **10 supported languages**.
   - Includes real-time translation, language swap, text-to-speech audio pronunciation, and one-click clipboard copying.
   - Pre-loaded with educational sample phrases.

4. **Learning Materials**
   - **Mathematics**: Linear Equations, Pythagorean Theorem, Percentages & Ratios.
   - **Science**: Photosynthesis, Newton's Laws of Motion, Atomic Structure & Periodic Table.
   - **English**: Parts of Speech, PEEL Essay Writing, Contextual Idioms & Vocabulary.
   - Includes live keyword search, step-by-step formulas, and audio reading.

5. **Quiz & Assessment Studio**
   - Conduct interactive timed quizzes for Math, Science, and English.
   - Instant answer verification with detailed conceptual explanations.
   - Visual scorecard featuring percentage, letter grade (A+, A, B, C), and question-by-question review.
   - Automatically records submissions to the teacher log.

---

## 📂 Project Structure & Separate Pages

| Page | URL / File | Purpose |
| :--- | :--- | :--- |
| **Home** | `index.html` | Overview, user welcome banner, subject previews |
| **Login** | `login.html` | Dedicated Student & Teacher login tabs + registration |
| **Lessons** | `lessons.html` | Math, Science, English lessons with mother tongue summary |
| **Quiz** | `quiz.html` | Timed assessments, instant scoring, grade badges |
| **Translator** | `translate.html` | 6-Language text translation studio with audio speech |
| **Teacher Portal** | `teacher.html` | Class analytics, assessment score logs, announcements |

---

## 🔌 Full-Stack Backend Modules & REST APIs

Quick Learn features a complete, standalone Node.js backend (`server.js`) powering the application:

| Module | Backend Endpoint | Method | Functionality |
| :--- | :--- | :---: | :--- |
| **Authentication & Accounts** | `/api/login`<br>`/api/register`<br>`/api/session`<br>`/api/logout` | `POST`<br>`POST`<br>`GET`<br>`POST` | Scrypt password hashing with unique salts, HTTP-only session cookies, student & teacher registration. |
| **Lesson & Content Management** | `/api/lessons`<br>`/api/lessons/:id` | `GET`<br>`POST`<br>`DELETE` | Dynamic retrieval of curriculum filtered by subject (`data/lessons.json`), with teacher content creation. |
| **Translation Service** | `/api/translate` | `POST` | Server-side translation engine across 10 languages with dictionary lookup and external API integration. |
| **Quiz Evaluation & Grading** | `/api/quizzes`<br>`/api/quiz/evaluate` | `GET`<br>`POST` | Server-side question bank (`data/quizzes.json`), server-side answer evaluation, score %, grade calculation (A+, A, B, C), and submission logging. |
| **Learning Progress Dashboard** | `/api/assessments`<br>`/api/assessments/:id` | `GET`<br>`DELETE` | Centralized assessment store (`data/assessments.json`) powering Teacher KPI metrics and student progress history. |

---

## 🚀 How to Run the Website

### Option 1: Run with npm (Recommended)
Open the VS Code integrated terminal and run either:
```bash
npm start
```
or:
```bash
npm run dev
```
Both commands start the local server on `http://localhost:5500` and automatically launch your browser!

### Authentication data

The server creates `data/users.json` on first startup and stores password hashes there. Keep this file private and back it up if you need to preserve registered accounts. Demo accounts are added only when the file is first created. Deleting the file resets the user store to the demo accounts.

Open the site through `http://localhost:5500/login.html`; opening the HTML file directly does not provide server authentication or sessions. The built-in file store and in-memory sessions are intended for this local demo, not production deployment.

### PostgreSQL table schema

The PostgreSQL table definitions for users, lessons, quizzes, questions, and assessments are in `data/schema.sql`. Create a database, then run `psql -d quicklearn -f data/schema.sql` to create the tables. The current Node.js server still reads and writes JSON files; applying this schema alone does not connect the application to PostgreSQL.
