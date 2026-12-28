-- Our Task Board: database
-- Running this file again deletes all tasks and starts fresh.

DROP TABLE IF EXISTS tasks;

CREATE TABLE tasks (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  title      TEXT NOT NULL,
  details    TEXT NOT NULL DEFAULT '',
  priority   TEXT NOT NULL DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high')),
  status     TEXT NOT NULL DEFAULT 'todo'   CHECK (status IN ('todo', 'doing', 'done')),
  due_date   TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO tasks (title, details, priority, status, due_date) VALUES
  ('Update the home page banner', 'Use the new photo and the winter text.', 'high', 'todo', date('now', '+2 days')),
  ('Test the contact form on a phone', '', 'medium', 'doing', date('now', '+1 day')),
  ('Back up the website files', 'Keep one copy on the external disk.', 'low', 'done', NULL);
