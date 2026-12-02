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
select e.*, s.full_name, c.class_name
from enrollments e
join students s on s.student_id - e.student_id;
join classes c on c.class_id - e.class_id;

