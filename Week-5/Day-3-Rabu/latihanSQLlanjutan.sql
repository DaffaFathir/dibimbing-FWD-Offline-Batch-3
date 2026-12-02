-- DROP DATABASE IF EXISTS bootcamp_db;
-- CREATE DATABASE bootcamp_db;
-- USE bootcamp_db;

-- CREATE TABLE mentors (
--   mentor_id  INT AUTO_INCREMENT PRIMARY KEY,
--   full_name  VARCHAR(100) NOT NULL,
--   email      VARCHAR(100) NOT NULL UNIQUE
-- );

-- CREATE TABLE students (
--   student_id  INT AUTO_INCREMENT PRIMARY KEY,
--   full_name   VARCHAR(100) NOT NULL,
--   email       VARCHAR(100) NOT NULL UNIQUE,
--   city        VARCHAR(50),
--   phone       VARCHAR(20),
--   created_at  DATETIME DEFAULT CURRENT_TIMESTAMP
-- );

-- CREATE TABLE classes (
--   class_id    INT AUTO_INCREMENT PRIMARY KEY,
--   class_name  VARCHAR(100) NOT NULL,
--   category    VARCHAR(30)  NOT NULL,
--   price       DECIMAL(12,2) NOT NULL,
--   start_date  DATE,
--   mentor_id   INT NOT NULL,
--   FOREIGN KEY (mentor_id) REFERENCES mentors(mentor_id)
-- );

-- CREATE TABLE enrollments (
--   enrollment_id  INT AUTO_INCREMENT PRIMARY KEY,
--   student_id     INT NOT NULL,
--   class_id       INT NOT NULL,
--   enrolled_at    DATE,
--   score          INT,
--   FOREIGN KEY (student_id) REFERENCES students(student_id),
--   FOREIGN KEY (class_id)   REFERENCES classes(class_id)
-- );

-- CREATE TABLE payments (
--   payment_id     INT AUTO_INCREMENT PRIMARY KEY,
--   enrollment_id  INT NOT NULL,
--   amount         DECIMAL(12,2) NOT NULL,
--   paid_at        DATE NOT NULL,
--   method         VARCHAR(20) NOT NULL,
--   FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
-- );

-- INSERT INTO mentors (full_name, email) VALUES
--   ('Umar Sahid',    'umar@mentor.id'),
--   ('Dewi Lestari',  'dewi@mentor.id'),
--   ('Fajar Nugroho', 'fajar@mentor.id'),
--   ('Maya Sari',     'maya@mentor.id'),
--   ('Rizky Pratama', 'rizky@mentor.id');

-- INSERT INTO students (full_name, email, city, phone, created_at) VALUES
--   ('Rina Putri',    'rina@mail.com',    'Medan',      '081211110001', '2026-11-01 09:00:00'),
--   ('Budi Santoso',  'budi@mail.com',    'Bandung',    '081211110002', '2026-11-02 10:15:00'),
--   ('Sari Dewi',     'sari@mail.com',    'Surabaya',   '081211110003', '2026-11-03 13:30:00'),
--   ('Andi Wijaya',   'andi@mail.com',    'Makassar',   NULL,           '2026-11-04 08:45:00'),
--   ('Siti Aminah',   'siti@gmail.com',   'Jakarta',    '081211110005', '2026-11-05 19:20:00'),
--   ('Agus Salim',    'agus@gmail.com',   'Bandung',    '081211110006', '2026-10-20 11:00:00'),
--   ('Nadia Putri',   'nadia@yahoo.com',  'Jakarta',    NULL,           '2026-10-22 16:10:00'),
--   ('Bayu Aji',      'bayu@gmail.com',   NULL,         '081211110008', '2026-11-10 07:30:00'),
--   ('Citra Lestari', 'citra@mail.com',   'Yogyakarta', '081211110009', '2026-10-25 14:00:00'),
--   ('Dimas Saputra', 'dimas@gmail.com',  'Jakarta',    '081211110010', '2026-10-26 20:05:00'),
--   ('Eka Pratiwi',   'eka@yahoo.com',    'Surabaya',   '081211110011', '2026-11-12 12:00:00'),
--   ('Fajar Nugroho', 'fajar@mentor.id',  'Semarang',   NULL,           '2026-11-15 09:10:00');

-- INSERT INTO classes (class_name, category, price, start_date, mentor_id) VALUES
--   ('SQL Fundamentals',   'Data',     1500000, '2026-12-01', 1),
--   ('Python for Data',    'Data',     2500000, '2026-12-08', 2),
--   ('Data Visualization', 'Data',     2000000, '2027-01-05', 2),
--   ('Web Development',    'Tech',     3000000, '2026-11-10', 3),
--   ('UI/UX Design',       'Design',   1750000, '2026-11-17', 4),
--   ('Digital Marketing',  'Business', 1250000, '2027-01-12', 1);

-- INSERT INTO enrollments (student_id, class_id, enrolled_at, score) VALUES
--   (1, 1, '2026-11-20', 88),
--   (2, 1, '2026-11-21', 75),
--   (3, 1, '2026-11-22', 92),
--   (4, 2, '2026-11-23', 68),
--   (5, 2, '2026-11-24', 81),
--   (1, 2, '2026-11-25', 95),
--   (6, 4, '2026-10-28', 55),
--   (7, 4, '2026-10-30', 79),
--   (9, 4, '2026-11-01', 84),
--   (10, 5, '2026-11-05', 90),
--   (3, 5, '2026-11-06', 62),
--   (5, 3, '2026-12-01', NULL),
--   (7, 3, '2026-12-02', NULL),
--   (8, 1, '2026-11-26', 70),
--   (10, 4, '2026-11-02', 45),
--   (2, 5, '2026-11-07', NULL);

-- INSERT INTO payments (enrollment_id, amount, paid_at, method) VALUES
--   (1,  1500000, '2026-11-20', 'transfer'),
--   (2,   750000, '2026-11-21', 'e-wallet'),
--   (2,   750000, '2026-11-28', 'e-wallet'),
--   (3,  1500000, '2026-11-22', 'credit_card'),
--   (4,  2500000, '2026-11-23', 'transfer'),
--   (5,  1250000, '2026-11-24', 'e-wallet'),
--   (6,  2500000, '2026-11-25', 'transfer'),
--   (7,  3000000, '2026-10-28', 'credit_card'),
--   (8,  1500000, '2026-10-30', 'transfer'),
--   (8,  1500000, '2026-11-15', 'transfer'),
--   (9,  3000000, '2026-11-01', 'e-wallet'),
--   (10, 1750000, '2026-11-05', 'e-wallet'),
--   (11, 1750000, '2026-11-06', 'transfer'),
--   (12, 1000000, '2026-12-01', 'e-wallet'),
--   (14, 1500000, '2026-11-26', 'credit_card'),
--   (15, 3000000, '2026-11-02', 'transfer');

-- SELECT 'mentors' AS tabel, COUNT(*) AS jumlah FROM mentors
-- UNION ALL SELECT 'students', COUNT(*) FROM students
-- UNION ALL SELECT 'classes', COUNT(*) FROM classes
-- UNION ALL SELECT 'enrollments', COUNT(*) FROM enrollments
-- UNION ALL SELECT 'payments', COUNT(*) FROM payments;

-- select * from students;
-- select * from classes;
-- select * from mentors;
-- select * from enrollments;
-- select * from payments;

-- select full_name as nama, email as surel, city as kota from students;

-- select c.class_name, c.price
-- from classes c
-- order by price desc
-- limit 3;

-- select c.class_name, c.price
-- from classes c
-- where c.price >= 2000000
-- order by c.price DESC

-- select * from students where city = 'jakarta' and phone is not null;

-- select * from classes c where c.price between 1500000 and 2000000;
-- select * from classes c where c.price >= 1500000 and c.price <= 2000000;
-- select * from classes c where c.price = 1500000 or c.price = 2000000;

-- select * from students s where s.city in ('surabaya', 'bandung') order by city ASC

-- select * from students s where city like '%a'
-- select * from students s where city like 'b%'
-- select * from students s where city like '%ba%'

-- select count(amount) as total_transaksi,
--         sum(amount) as jumlah_transaksi,
--         avg(p.amount) as rata_rata
-- from payments p 

-- select p.'method'
--     count(p.amount) as total_transaksi,
--     sum(p.amount) as jumlah_transaksi
-- from payments p
-- group by 'method'

-- select *,
--     CASE
--         WHEN score >= 75 then 'A'
--         WHEN score >= 60 then 'B'
--         WHEN score < 60 then 'C'
--         ELSE 'Belum dinilai'
--     END as grade
-- from enrollments e

-- SELECT class_id,
--   CASE WHEN score >= 70 THEN 1 ELSE 0 END AS lulus,
--   CASE WHEN score < 70 THEN 1 ELSE 0 END AS belum_lulus,
--   CASE WHEN score IS NULL THEN 1 ELSE 0 END AS belum_dinilai
-- FROM enrollments;

-- BENTUK KALAU MAKE GROUP BY

-- SELECT class_id,
--   SUM(CASE WHEN score >= 70 THEN 1 ELSE 0 END) AS lulus,
--   SUM(CASE WHEN score < 70 THEN 1 ELSE 0 END) AS belum_lulus,
--   SUM(CASE WHEN score IS NULL THEN 1 ELSE 0 END) AS belum_dinilai
-- FROM enrollments
-- group by class_id;

-- JOIN

-- select * from enrollments e;
-- select e.*, s.full_name, c.class_name
-- from enrollments e
-- join students s on s.student_id - e.student_id;
-- join classes c on c.class_id - e.class_id;


-- Tabel baru Day-41: log kunjungan halaman website bootcamp.
-- Tabel log biasanya TIDAK diberi foreign key / index supaya insert cepat.
-- student_id NULL = pengunjung yang belum login (tamu), sekitar 90% dari total.

-- CREATE TABLE page_views (
--   view_id     INT AUTO_INCREMENT PRIMARY KEY,
--   student_id  INT,
--   page        VARCHAR(100) NOT NULL,
--   device      VARCHAR(20)  NOT NULL,
--   viewed_at   DATETIME     NOT NULL
-- );

-- Isi 200.000 baris otomatis dengan recursive CTE (butuh ±2–10 detik).
-- SET SESSION cte_max_recursion_depth = 200000;
-- INSERT INTO page_views (student_id, page, device, viewed_at)
-- WITH RECURSIVE seq (n) AS (
--   SELECT 1
--   UNION ALL
--   SELECT n + 1 FROM seq WHERE n < 200000
-- )
-- SELECT
--   CASE WHEN (h DIV 20) % 10 = 0 THEN 11 - FLOOR(SQRT((h DIV 200) % 121)) END,
--   ELT(1 + h % 20,
--       '/', '/', '/', '/', '/', '/kelas', '/kelas', '/kelas', '/kelas',
--       '/kelas/sql-fundamentals', '/kelas/sql-fundamentals', '/kelas/sql-fundamentals',
--       '/kelas/python-for-data', '/kelas/python-for-data', '/kelas/web-development',
--       '/kelas/web-development', '/blog', '/blog', '/checkout', '/login'),
--   ELT(1 + (h DIV 7) % 5, 'mobile', 'mobile', 'desktop', 'mobile', 'tablet'),
--   TIMESTAMP('2026-11-01') + INTERVAL ((n * 53) % 43200) MINUTE
-- FROM (SELECT n, (n * 48271) % 2147483647 AS h FROM seq) AS acak;

-- 1A Subquery di WHERE: siapa yang nilainya di atas rata-rata?
-- Langkah 1: lihat dulu rata-ratanya
SELECT AVG(score) FROM enrollments;

-- Langkah 2: jadikan subquery
SELECT s.full_name, e.score
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
WHERE e.score > (SELECT AVG(score) FROM enrollments)
ORDER BY e.score DESC;

-- 1B IN / NOT IN: daftar hasil subquery
-- Siswa yang pernah membayar pakai kartu kredit
SELECT full_name
FROM students
WHERE student_id IN (
  SELECT e.student_id
  FROM enrollments e
  JOIN payments p ON p.enrollment_id = e.enrollment_id
  WHERE p.method = 'credit_card'
);
 
-- Kelas yang belum punya siswa
SELECT class_name
FROM classes
WHERE class_id NOT IN (SELECT class_id FROM enrollments);

-- 1C Subquery di FROM (tabel sementara)
SELECT ROUND(AVG(jml_kelas), 2) AS rata2_kelas_per_siswa
FROM (
  SELECT student_id, COUNT(*) AS jml_kelas
  FROM enrollments
  GROUP BY student_id
);

-- 1D Jebakan NOT IN + NULL
-- Versi NOT IN
SELECT full_name
FROM students
WHERE student_id NOT IN (SELECT student_id FROM page_views);
 
-- Versi NOT EXISTS
SELECT s.full_name
FROM students s
WHERE NOT EXISTS (
  SELECT 1 FROM page_views pv
  WHERE pv.student_id = s.student_id
);

-- 1E Correlated subquery: di atas rata-rata kelasnya sendiri
SELECT s.full_name, c.class_name, e.score
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN classes  c ON c.class_id   = e.class_id
WHERE e.score > (
  SELECT AVG(e2.score)
  FROM enrollments e2
  WHERE e2.class_id = e.class_id
)
ORDER BY c.class_name;

-- Langkah 2 — Ranking dengan window function
-- 2a. GROUP BY vs OVER
SELECT class_id, AVG(score) AS rata_kelas
FROM enrollments
WHERE class_id IN (1, 2)
GROUP BY class_id;
 
SELECT class_id, score,
       AVG(score) OVER (PARTITION BY class_id) AS rata_kelas
FROM enrollments
WHERE class_id IN (1, 2);

-- 2b. ROW_NUMBER vs RANK vs DENSE_RANK
SELECT payment_id, amount,
  ROW_NUMBER() OVER (ORDER BY amount DESC) AS row_num,
  RANK()       OVER (ORDER BY amount DESC) AS rnk,
  DENSE_RANK() OVER (ORDER BY amount DESC) AS dense_rnk
FROM payments;

-- 2c. PARTITION BY: juara tiap kelas
SELECT class_name, full_name, score
FROM (
  SELECT c.class_name, s.full_name, e.score,
         RANK() OVER (PARTITION BY c.class_name
                      ORDER BY e.score DESC) AS peringkat
  FROM enrollments e
  JOIN students s ON s.student_id = e.student_id
  JOIN classes  c ON c.class_id   = e.class_id
  WHERE e.score IS NOT NULL
) AS ranking
WHERE peringkat = 1;

-- 2d. Total berjalan & LAG
SELECT paid_at,
       SUM(amount) AS harian,
       SUM(SUM(amount)) OVER (ORDER BY paid_at) AS kumulatif,
       LAG(SUM(amount)) OVER (ORDER BY paid_at) AS sebelumnya
FROM payments
GROUP BY paid_at;

-- Langkah 3 — Other SQL operations
-- 3a. CTE (WITH): juara kelas versi rapi
WITH ranking AS (
  SELECT c.class_name, s.full_name, e.score,
         RANK() OVER (PARTITION BY c.class_name
                      ORDER BY e.score DESC) AS peringkat
  FROM enrollments e
  JOIN students s ON s.student_id = e.student_id
  JOIN classes  c ON c.class_id   = e.class_id
  WHERE e.score IS NOT NULL
)
SELECT class_name, full_name, score
FROM ranking
WHERE peringkat = 1;

-- 3b. Fungsi teks & tanggal
SELECT full_name,
       UPPER(full_name)                    AS kapital,
       SUBSTRING_INDEX(email, '@', -1)     AS domain,
       DATE_FORMAT(created_at, '%d %b %Y') AS tgl_daftar,
       DATEDIFF('2026-12-02', created_at)  AS hari
FROM students
LIMIT 4;
 
-- Jebakan CONCAT dengan NULL (Bayu Aji tidak punya kota)
SELECT full_name,
       CONCAT(full_name, ' - ', city)                  AS versi_concat,
       CONCAT_WS(' - ', full_name, city)               AS versi_concat_ws,
       CONCAT(full_name, ' - ', COALESCE(city, '?'))   AS versi_coalesce
FROM students
WHERE student_id IN (7, 8);

-- 3c. VIEW: simpan query status bayar
CREATE OR REPLACE VIEW v_status_bayar AS
SELECT s.student_id, s.full_name, c.class_name, c.price,
       COALESCE(SUM(p.amount), 0) AS dibayar,
       CASE
         WHEN COALESCE(SUM(p.amount), 0) >= c.price THEN 'Lunas'
         WHEN COALESCE(SUM(p.amount), 0) = 0 THEN 'Belum bayar'
         ELSE 'Cicilan'
       END AS status_bayar
FROM enrollments e
JOIN students s      ON s.student_id = e.student_id
JOIN classes  c      ON c.class_id   = e.class_id
LEFT JOIN payments p ON p.enrollment_id = e.enrollment_id
GROUP BY e.enrollment_id, s.student_id, s.full_name, c.class_name, c.price;
 
SELECT full_name, class_name, dibayar, status_bayar
FROM v_status_bayar
WHERE status_bayar <> 'Lunas';

-- Langkah 4 — Optimasi query
-- 4a. Lihat rencana kerja dengan EXPLAIN
EXPLAIN
SELECT view_id, student_id, viewed_at
FROM page_views
WHERE page = '/checkout';

-- 4b. Ukur waktunya dengan EXPLAIN ANALYZE
EXPLAIN ANALYZE
SELECT view_id, student_id, viewed_at
FROM page_views
WHERE page = '/checkout';

-- 4c. Buat index, lalu bandingkan
CREATE INDEX idx_pv_page ON page_views (page);
 
EXPLAIN
SELECT view_id, student_id, viewed_at
FROM page_views
WHERE page = '/checkout';
 
EXPLAIN ANALYZE
SELECT view_id, student_id, viewed_at
FROM page_views
WHERE page = '/checkout';

-- 4d. Index gabungan (composite)
-- Aktivitas siswa 7 sejak 28 November. Sebelum index:
EXPLAIN
SELECT view_id, page FROM page_views
WHERE student_id = 7 AND viewed_at >= '2026-11-28';
 
CREATE INDEX idx_pv_student_time ON page_views (student_id, viewed_at);
 
-- Sesudah index:
EXPLAIN
SELECT view_id, page FROM page_views
WHERE student_id = 7 AND viewed_at >= '2026-11-28';
 
-- Hanya filter viewed_at: index gabungan tidak bisa dipakai
EXPLAIN
SELECT view_id, page FROM page_views
WHERE viewed_at >= '2026-11-28';

-- 4e. Fungsi di kolom membuat index sia-sia
CREATE INDEX idx_pv_time ON page_views (viewed_at);
 
-- Lambat: DATE() dihitung untuk setiap baris
EXPLAIN
SELECT COUNT(*) FROM page_views
WHERE DATE(viewed_at) = '2026-11-15';
 
-- Cepat: ditulis sebagai rentang
EXPLAIN
SELECT COUNT(*) FROM page_views
WHERE viewed_at >= '2026-11-15' AND viewed_at < '2026-11-16';

-- Langkah 5 — Text2SQL dengan ChatGPT
-- 5a. Prompt asal-asalan
SELECT
    s.student_id,
    s.full_name,
    SUM(p.amount) AS total_bayar
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN payments p
    ON e.enrollment_id = p.enrollment_id
GROUP BY
    s.student_id,
    s.full_name
ORDER BY total_bayar DESC;

-- 5b. Prompt dengan 4 bagian
SELECT
    s.student_id,
    s.full_name,
    COALESCE(SUM(p.amount), 0) AS total_pembayaran
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.student_id = e.student_id
LEFT JOIN payments AS p
    ON e.enrollment_id = p.enrollment_id
GROUP BY
    s.student_id,
    s.full_name
ORDER BY
    total_pembayaran ASC;

-- 5c. Catat di AI prompt log
-- qwertyuiopasdfghjklzxcvbnm






