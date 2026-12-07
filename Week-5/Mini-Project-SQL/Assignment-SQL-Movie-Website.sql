-- Membuat Database
CREATE DATABASE movie_website;
USE movie_website;
SELECT DATABASE();

-- Membaut tabel users
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Membuat tabel genres
CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(50) NOT NULL UNIQUE
);

-- Membuat tabel movies
CREATE TABLE movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    release_year YEAR,
    duration INT,
    description TEXT,
    rating DECIMAL(3,1),

    CONSTRAINT fk_movies_genres
    FOREIGN KEY (genre_id)
    REFERENCES genres(genre_id),

    CONSTRAINT chk_movie_rating
    CHECK (rating IS NULL OR (rating >= 1 AND rating <= 10))
);

-- Membuat tabel reviews
CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    movie_id INT NOT NULL,
    comment TEXT,
    review_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_reviews_users
    FOREIGN KEY (user_id)
    REFERENCES users(user_id),

    CONSTRAINT fk_reviews_movies
    FOREIGN KEY (movie_id)
    REFERENCES movies(movie_id),

    CONSTRAINT uq_user_movie
    UNIQUE (user_id, movie_id)
);

-- Verifikasi dattabase dan TABLE
SHOW DATABASES;
SHOW TABLES;

-- Lihat strukur tabel
DESCRIBE users;
DESCRIBE genres;
DESCRIBE movies;
DESCRIBE reviews;

-- Insert ke tabel users
INSERT INTO users (username, email, password)
VALUES
('daffa', 'daffa@gmail.com', 'dummy_hash_001'),
('andi', 'andi@gmail.com', 'dummy_hash_002'),
('budi', 'budi@gmail.com', 'dummy_hash_003'),
('citra', 'citra@gmail.com', 'dummy_hash_004'),
('dewi', 'dewi@gmail.com', 'dummy_hash_005'),
('eko', 'eko@gmail.com', 'dummy_hash_006'),
('fajar', 'fajar@gmail.com', 'dummy_hash_007'),
('gina', 'gina@gmail.com', 'dummy_hash_008'),
('hadi', 'hadi@gmail.com', 'dummy_hash_009'),
('indah', 'indah@gmail.com', 'dummy_hash_010');

-- Insert ke tabel genres
INSERT INTO genres (genre_name)
VALUES
('Action'),
('Adventure'),
('Animation'),
('Comedy'),
('Crime'),
('Drama'),
('Fantasy'),
('Horror'),
('Romance'),
('Science Fiction');

-- Insert ke tabel movies
INSERT INTO movies (
    genre_id,
    title,
    release_year,
    duration,
    description,
    rating
)
VALUES
(1, 'John Wick', 2014, 101, 'An action film about a retired hitman.', 9.0),
(1, 'Mad Max: Fury Road', 2015, 120, 'A post-apocalyptic action adventure.', 8.5),
(2, 'Indiana Jones', 1981, 115, 'An adventure film about an archaeologist.', 8.0),
(3, 'Toy Story', 1995, 81, 'An animated film about living toys.', 9.5),
(4, 'The Hangover', 2009, 100, 'A comedy about an unforgettable trip.', 7.5),
(5, 'The Godfather', 1972, 175, 'A crime drama about a mafia family.', 9.5),
(6, 'The Shawshank Redemption', 1994, 142, 'A drama about friendship and hope.', 10.0),
(8, 'The Conjuring', 2013, 112, 'A horror film about paranormal events.', 8.5),
(9, 'Titanic', 1997, 194, 'A romance set aboard a famous ship.', 9.0),
(10, 'Interstellar', 2014, 169, 'A science fiction film about space exploration.', 9.5);

-- Insert ke tabel reviews
INSERT INTO reviews (
    user_id,
    movie_id,
    comment
)
VALUES
(1, 1, 'Great action movie!'),
(2, 1, 'Amazing fight scenes.'),
(3, 2, 'Excellent action and visuals.'),
(4, 3, 'A very enjoyable adventure.'),
(5, 4, 'A timeless animated movie.'),
(6, 5, 'A very interesting crime story.'),
(7, 6, 'One of the best crime films.'),
(8, 7, 'A truly inspiring movie.'),
(9, 8, 'A scary and interesting film.'),
(10, 9, 'A beautiful romantic story.');

-- Cek jumlah data tiap tabel 
SELECT COUNT(*) AS total_users FROM users;
SELECT COUNT(*) AS total_genres FROM genres;
SELECT COUNT(*) AS total_movies FROM movies;
SELECT COUNT(*) AS total_reviews FROM reviews;

-- -------- CASE STUDY ---------- --

-- 1. SQL Fundamentals
-- Tampilkan seluruh data movies
SELECT * FROM movies;

-- Tampilkan judul movie dan tahun rilis saja
SELECT title, release_year
FROM movies;

-- Tampilkan movie yang dirilis antara tahun 2015 sampai 2025
SELECT *
FROM movies
WHERE release_year >= 2015 AND release_year <= 2025;

-- Tampilkan movie dengan rating di atas 8 ATAU durasi lebih dari 150 menit
SELECT *
FROM movies
WHERE rating > 8 OR duration > 150;

-- Tampilkan 5 movie dengan rating tertinggi
SELECT *
FROM movies
ORDER BY rating DESC
LIMIT 5;

-- 2. AGGREGAE & CONDITIONAL LOGIC
-- Hitung total user yang terdaftar
SELECT COUNT(*)
FROM users;

-- Hitung total movie yang tersedia
SELECT COUNT(*)
FROM movies;

-- Hitung jumlah movie pada setiap genre
SELECT genres.genre_name, COUNT(movies.movie_id) AS total_movies
FROM genres
LEFT JOIN movies ON genres.genre_id = movies.genre_id
GROUP BY genres.genre_id;

-- Hitung rata-rata rating movie pada setiap genre
SELECT genres.genre_name, ROUND(AVG(movies.rating), 2) AS average_rating
FROM genres
INNER JOIN movies ON genres.genre_id = movies.movie_id
GROUP BY genres.genre_id;

-- Tampilkan genre yang memiliki lebih dari 3 movie
SELECT genres.genre_name, COUNT(movies.movie_id) AS total_movies
FROM genres
INNER JOIN movies ON genres.genre_id = movies.genre_id
GROUP BY genres.genre_id, genres.genre_name
HAVING COUNT(movies.movie_id) > 3;

-- 3. JOIN STATEMENTS
-- Tampilkan daftar movie beserta nama genre
SELECT movies.title, genres.genre_name, movies.release_year, movies.rating
FROM movies
INNER JOIN genres ON movies.genre_id = genres.genre_id;

-- Tampilkan semua genre meskipun belum memiliki movie
SELECT genres.genre_name, movies.title
FROM genres
LEFT JOIN movies ON genres.genre_id = movies.genre_id;

-- Tampilkan semua user meskipun belum pernah memberikan review
SELECT users.username, reviews.comment, reviews.review_date
FROM users
LEFT JOIN reviews ON users.user_id = reviews.user_id;

-- Tampilkan daftar review beserta nama user yang memberikan review
SELECT reviews.review_id, users.username, reviews.comment, reviews.review_date
FROM reviews
INNER JOIN users ON reviews.user_id = users.user_id;

-- Tampilkan daftar movie beserta rata-rata rating yang diperoleh
SELECT title, rating AS average_rating
FROM movies;