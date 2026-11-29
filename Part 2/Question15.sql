--part 1
CREATE TABLE Students(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    age INT NOT NULL CHECK(age>=17)
);
CREATE TABLE Courses(
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    duration_months INT NOT NULL CHECK(duration_months>0)
);
CREATE TABLE enrollments(
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL FOREIGN KEY REFERENCES Students(student_id),
    course_id INT NOT NULL FOREIGN KEY REFERENCES Courses(course_id),
    enrollment_status VARCHAR(20) NOT NULL DEFAULT 'Activate'
);
INSERT INTO Students(student_id,student_name,email,age)
VALUES
(501,'Arun Prakash','arun@example.com',20),
(502,'Kavya Devi','kavya@example.com',19),
(503,'Rohit Kume','rohit@example.com',21);
INSERT INTO enrollments(enrollment_id,student_id,course_id)
VALUES
(701,501,601),
(702,502,601),
(703,503,602);
INSERT INTO Courses(course_id,course_name,duration_months)
VALUES
(601,'Python Programming',6),
(602,'Data Science',8);