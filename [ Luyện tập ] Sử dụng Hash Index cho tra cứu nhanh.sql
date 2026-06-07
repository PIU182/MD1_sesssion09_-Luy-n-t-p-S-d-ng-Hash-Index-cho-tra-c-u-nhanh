CREATE TABLE  users (
    user_id SERIAL PRIMARY KEY ,
    email VARCHAR(100),
    username VARCHAR(100)
);

CREATE INDEX idx_users_email ON users USING HASH (email);

EXPLAIN ANALYSE SELECT * FROM Users WHERE email = 'example@example.com';