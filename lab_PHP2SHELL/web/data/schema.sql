CREATE TABLE users (
 id INTEGER PRIMARY KEY AUTOINCREMENT,
 username TEXT UNIQUE NOT NULL,
 password TEXT NOT NULL,
 role TEXT NOT NULL
);
INSERT INTO users(username,password,role) VALUES
('operator','northstar-demo','user'),
('analyst','reporting-2026','user'),
('admin','portal-admin-2026','admin');
