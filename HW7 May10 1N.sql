--1
CREATE TABLE categories (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT UNIQUE NOT NULL
);

--2
CREATE TABLE posts (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  category_id INTEGER NOT NULL,
  title TEXT,
  views INTEGER DEFAULT 0,
  FOREIGN KEY (category_id) REFERENCES categories(id)
  	ON DELETE RESTRICT
);

--3
INSERT INTO categories (title)
VALUES ('Technology'), ('Travel'), ('Food');


INSERT INTO posts (category_id, title, views)
VALUES
  (1, 'Getting Started with Python',  1200),
  (1, 'Top 10 VS Code Extensions',     850),
  (2, 'A Weekend in Rome',             430),
  (2, 'Backpacking Southeast Asia',    970),
  (3, 'The Perfect Sourdough Loaf',    610);

--4
SELECT 
  c.title,
  p.title
FROM posts p
JOIN categories c ON p.category_id = c.id
GROUP BY p.title
ORDER BY c.title ASC;

--5
SELECT 
  c.title,
  COUNT(p.category_id) AS post_amount
FROM categories c
LEFT JOIN posts p ON c.id= p.category_id
GROUP BY c.title;

--6
SELECT
  c.title,
  SUM(p.views) AS total_views
FROM categories c
JOIN posts p ON c.id = p.category_id
GROUP BY c.title
ORDER BY total_views DESC 
LIMIT 1;
  
  