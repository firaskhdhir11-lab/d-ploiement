-- initialization script for PostgreSQL
CREATE TABLE IF NOT EXISTS tasks (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  status TEXT NOT NULL DEFAULT 'pending'
);

INSERT INTO tasks (title, description, status) VALUES
('Buy groceries','Milk, eggs, bread','pending'),
('Finish report','Due end of week','in-progress');
