# Mini Project SQL - Movie Website

Database ini memodelkan website film menggunakan empat tabel: `users`, `genres`, `movies`, dan `reviews`. Contoh data SQL lengkap tersedia di [Assignment-SQL-Movie-Website.sql].

## 1. ERD, Primary Key, Relationship, dan Cardinality

ERD berikut dapat ditempel ke [dbdiagram.io](https://dbdiagram.io):

```dbml
// MOVIE WEBSITE

table users {
  user_id int
  username varchar(100) [pk, increment]
  email varchar(100) [not null, unique]
  password varchar(50) [not null, unique]
  created_at datetime
}

table genres {
  genre_id int [pk, increment]
  genre_name varchar(50) [not null, unique]
}

table movies {
  movie_id int [pk, increment]
  genre_id int [not null]
  title varchar(100) [not null]
  release_year year
  duration int
  rating decimal(3, 1) [not null]
  description text
}

table reviews {
  review_id int [pk, increment]
  user_id int [not null]
  movie_id int [not null]
  comment text
  review_date datetime

  indexes {
    (user_id, movie_id) [unique]
  }
}

// RELATIONS

ref: movies.genre_id > genres.genre_id
ref: reviews.user_id > users.user_id
ref: reviews.movie_id > movies.movie_id

```

| Tabel | Primary key | Foreign key |
|---|---|---|
| `users` | `user_id` | — |
| `genres` | `genre_id` | — |
| `movies` | `movie_id` | `genre_id` → `genres.genre_id` |
| `reviews` | `review_id` | `user_id` → `users.user_id`; `movie_id` → `movies.movie_id` |

Semua primary key menggunakan `INT AUTO_INCREMENT`.

### Relationship dan cardinality

- **Genres ke Movies: 1-to-many (1:N).** Satu genre dapat memiliki nol atau banyak film; setiap film harus memiliki tepat satu genre.
- **Users ke Reviews: 1-to-many (1:N).** Satu pengguna dapat memiliki nol atau banyak ulasan; setiap ulasan dimiliki tepat satu pengguna.
- **Movies ke Reviews: 1-to-many (1:N).** Satu film dapat memiliki nol atau banyak ulasan; setiap ulasan membahas tepat satu film.
- **Users ke Movies: many-to-many (M:N) melalui Reviews.** Tabel `reviews` menjadi tabel penghubung. Constraint `UNIQUE (user_id, movie_id)` membatasi satu ulasan per pengguna untuk setiap film.

## 2. Data Contoh (DML)

Setiap tabel diisi **10 record** (total 40 record), sesuai jumlah minimal 10 record per tabel. Jalankan INSERT dengan urutan berikut agar semua foreign key merujuk ke data yang sudah tersedia.

### Users

```sql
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
```

### Genres

```sql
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
```

### Movies

```sql
INSERT INTO movies (genre_id, title, release_year, duration, description, rating)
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
```

### Reviews

```sql
INSERT INTO reviews (user_id, movie_id, comment)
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
```

Jalankan file [Assignment-SQL-Movie-Website.sql](./Assignment-SQL-Movie-Website.sql) untuk menyiapkan database dan memuat seluruh data contoh.