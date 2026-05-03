CREATE DATABASE EDU_PRO_DAY4;
USE EDU_PRO_DAY4;

CREATE TABLE teachers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(15, 2) CHECK (salary > 0)
);

CREATE TABLE courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    teacher_id INT,
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(15, 2) CHECK (tuition_fee > 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(10)
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE,
    score DECIMAL(4, 2) CHECK (score >= 0 AND score <= 10),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (id, full_name, salary) VALUES
(1, 'Nguyen Van A', 15000000),
(2, 'Tran Thi B', 18000000),
(3, 'Le Quang IT', 20000000);

INSERT INTO courses (id, course_name, teacher_id, credits, tuition_fee) VALUES
(1, 'Lap trinh C', 3, 3, 3000000),
(2, 'Co so du lieu', 3, 3, 3500000),
(3, 'Kinh te vi mo', 1, 2, 2000000),
(4, 'Tieng Anh giao tiep', 2, 4, 4000000),
(5, 'Ky nang mem', 2, 2, 1500000),
(6, 'Tri tue nhan tao', NULL, 4, 5000000);

INSERT INTO students (id, full_name, date_of_birth, gender) VALUES
(1, 'SV An', '2004-01-01', 'Nam'), (2, 'SV Binh', '2004-05-12', 'Nu'),
(3, 'SV Cuong', '2003-11-20', 'Nam'), (4, 'SV Dung', '2004-03-15', 'Nu'),
(5, 'SV Em', '2005-09-09', 'Nam'), (6, 'SV Giang', '2003-02-28', 'Nu'),
(7, 'SV Hai', '2004-12-10', 'Nam'), (8, 'SV Khanh', '2005-07-07', 'Nu'),
(9, 'SV Lam', '2003-06-18', 'Nam'), (10, 'SV Minh', '2004-10-25', 'Nu');

INSERT INTO enrollments (id, student_id, course_id, enroll_date, score) VALUES
(1, 1, 1, '2025-01-01', 8.5), (2, 2, 1, '2025-01-01', 7.0),
(3, 3, 2, '2025-01-02', 9.0), (4, 4, 2, '2025-01-02', 6.5),
(5, 5, 3, '2025-01-03', 8.0), (6, 6, 3, '2025-01-03', 5.5),
(7, 7, 4, '2025-01-04', 7.5), (8, 8, 4, '2025-01-04', 9.5),
(9, 9, 5, '2025-01-05', 10.0), (10, 10, 5, '2025-01-05', 4.5),
(11, 1, 6, '2025-01-06', NULL), (12, 2, 6, '2025-01-06', NULL),
(13, 3, 1, '2025-01-07', 8.0), (14, 4, 3, '2025-01-07', 7.0),
(15, 5, 5, '2025-01-08', 6.0), (16, 1, 3, '2025-01-10', 5.0);

UPDATE enrollments 
SET score = 3.0 
WHERE course_id = 5;

UPDATE teachers
SET salary = salary * 1.1
WHERE full_name LIKE '%IT%';

-- day2
SELECT courses.course_name AS 'Tên Khóa Học', teachers.full_name AS 'Tên Giảng Viên'
FROM courses
LEFT JOIN teachers ON courses.teacher_id = teachers.id;

SELECT * 
FROM students 
WHERE date_of_birth LIKE '2005%';

SELECT students.id AS 'Mã SV', students.full_name AS 'Tên SV', enrollments.score AS 'Điểm thi'
FROM enrollments
JOIN students ON enrollments.student_id = students.id
JOIN courses ON enrollments.course_id = courses.id
WHERE courses.course_name = 'Lập trình Web'
ORDER BY enrollments.score DESC;

SELECT 
    students.full_name AS 'Tên Sinh Viên', 
    courses.course_name AS 'Tên Khóa Học', 
    teachers.full_name AS 'Giảng Viên Phụ Trách'
FROM enrollments
JOIN students ON enrollments.student_id = students.id
JOIN courses ON enrollments.course_id = courses.id
LEFT JOIN teachers ON courses.teacher_id = teachers.id;

-- day 3
SELECT 
    teachers.full_name AS 'Tên Giảng Viên', 
    COUNT(courses.id) AS 'Số lượng khóa học'
FROM teachers
LEFT JOIN courses ON teachers.id = courses.teacher_id
GROUP BY teachers.id, teachers.full_name;

SELECT 
    courses.course_name AS 'Tên Khóa Học', 
    COUNT(enrollments.id) * courses.tuition_fee AS 'Tổng doanh thu'
FROM courses
LEFT JOIN enrollments ON courses.id = enrollments.course_id
GROUP BY courses.id, courses.course_name, courses.tuition_fee;

SELECT 
    students.full_name AS 'Tên Sinh Viên', 
    COUNT(enrollments.course_id) AS 'Số lượng môn học'
FROM students
JOIN enrollments ON students.id = enrollments.student_id
GROUP BY students.id, students.full_name
HAVING COUNT(enrollments.course_id) >= 3;

SELECT 
    courses.course_name AS 'Tên Khóa Học', 
    AVG(enrollments.score) AS 'Điểm trung bình'
FROM courses
JOIN enrollments ON courses.id = enrollments.course_id
GROUP BY courses.id, courses.course_name
HAVING AVG(enrollments.score) < 5.0;

-- day 4
SELECT * 
FROM students
WHERE date_of_birth > (SELECT date_of_birth FROM students WHERE id = 1);

SELECT s.full_name, s.id, e.score
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tieng Anh giao tiep' AND e.score = (
      SELECT MAX(score) 
      FROM enrollments 
      WHERE course_id = (SELECT id FROM courses WHERE course_name = 'Tieng Anh giao tiep')
  );
  
SELECT * 
FROM students
WHERE id NOT IN (SELECT DISTINCT student_id FROM enrollments);

DELETE FROM enrollments 
WHERE course_id = (SELECT id FROM courses WHERE course_name = 'Triet hoc');
DELETE FROM courses 
WHERE course_name = 'Triet hoc';