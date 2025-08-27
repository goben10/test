CREATE TABLE students(
  student_id INT PRIMARY key,
  student_name VARCHAR(50),
  student_class VARCHAR(50),
  student_email VARCHAR(50)
  
  );

INSERT INTO students(student_id, student_name, student_class, student_email)
  VALUES(1, 'samuel', 'ss3', 'sam@gmail.com'),
        ( 2, 'Alex', 'ss2', 'alex@gmail.com'),
		( 3, 'Moses', 'ss2', 'moses@gmail.com'),
		( 4, 'kourtcy', 'ss3', 'kout@gmail.com'),
		( 5, 'Benedict', 'ss3', 'ben@gmail.com');

ALTER TABLE students add student_grade CHAR

--update multiple rows with same VALUE
UPDATE students
SET student_grade = 'A'
WHERE students.student_id in (1, 2, 3, 4, 5)

--updating a single row and a single column
UPDATE students
SET student_grade = 'C'
WHERE students.student_id = 4

UPDATE students
SET student_email = 'benedictus@gmail.org'
WHERE students.student_id = 5

--update multiple colums with diff. values in a single row
UPDATE students
SET student_name = 'LEXI',
    student_class = 'SS5',
	student_grade = 'B',
	student_email = 'lexi@gmail.com'
WHERE students.student_id = 2

--updating multiple rows with diff. values in a single column

UPDATE students
SET

   student_name = CASE
   WHEN student_id = 1 THEN 'BENZINO'
   WHEN student_id = 2 THEN 'SAMMIESWIFT'
   WHEN student_id = 3 THEN 'LEXIMOTOS'
   WHEN student_id = 4 THEN 'TAMIFITS'
   ELSE student_name
END,

    student_class = CASE
	WHEN student_id = 1 THEN 'SS2B'
	WHEN student_id = 2 THEN 'SS3C'
	WHEN student_id = 3 THEN 'SS2D'
	WHEN student_id = 4 THEN 'SS3A'
	ELSE student_class
END,

student_email = CASE
	WHEN student_id = 1 THEN 'ben@gmail.com'
	WHEN student_id = 2 THEN 'sam@gmail.com'
	WHEN student_id = 3 THEN 'lexiautos@gamil.com'
	WHEN student_id = 4 THEN 'tamifit@gmail.com'
	ELSE student_email
	
END;

select * FROM students
order by student_id ASC


