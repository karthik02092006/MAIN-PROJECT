CREATE TABLE IF NOT EXISTS users (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    role TEXT NOT NULL CHECK (role IN ('student', 'teacher')),
    grade TEXT,
    department TEXT,
    mother_tongue TEXT NOT NULL DEFAULT 'en',
    avatar TEXT,
    salt TEXT NOT NULL,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS lessons (
    id TEXT PRIMARY KEY,
    subject TEXT NOT NULL,
    subject_title TEXT NOT NULL,
    icon TEXT,
    title TEXT NOT NULL,
    read_time TEXT,
    level TEXT,
    summary TEXT,
    summaries JSONB NOT NULL DEFAULT '{}'::JSONB,
    key_concepts TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    content TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS quizzes (
    id TEXT PRIMARY KEY,
    subject TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS questions (
    id TEXT PRIMARY KEY,
    quiz_id TEXT NOT NULL REFERENCES quizzes(id) ON DELETE CASCADE,
    question TEXT NOT NULL,
    options JSONB NOT NULL CHECK (JSONB_TYPEOF(options) = 'array'),
    correct_option_index INTEGER NOT NULL CHECK (
        correct_option_index >= 0
        AND correct_option_index < JSONB_ARRAY_LENGTH(options)
    ),
    explanation TEXT,
    difficulty TEXT
);

CREATE TABLE IF NOT EXISTS assessments (
    id TEXT PRIMARY KEY,
    student_id TEXT REFERENCES users(id) ON DELETE SET NULL,
    student_name TEXT NOT NULL,
    student_email TEXT NOT NULL,
    subject TEXT NOT NULL,
    subject_label TEXT NOT NULL,
    score NUMERIC(5, 2) NOT NULL CHECK (score >= 0 AND score <= 100),
    total_questions INTEGER NOT NULL CHECK (total_questions > 0),
    correct_count INTEGER NOT NULL CHECK (
        correct_count >= 0 AND correct_count <= total_questions
    ),
    grade TEXT NOT NULL,
    taken_at TIMESTAMP NOT NULL,
    feedback TEXT
);

CREATE INDEX IF NOT EXISTS assessments_student_id_idx
    ON assessments (student_id);

CREATE INDEX IF NOT EXISTS assessments_student_email_idx
    ON assessments (LOWER(student_email));
