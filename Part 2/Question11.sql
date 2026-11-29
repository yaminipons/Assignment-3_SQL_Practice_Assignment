CREATE TABLE CollegeCourseCatalog (
    course_id INT,
    course_name VARCHAR(100),
    duration_months INT,
    course_fee DECIMAL(10,2)
);
INSERT INTO CollegeCourseCatalog(course_id, course_name, duration_months, course_fee)
VALUES
    (101, 'Python Programming', 6, 25000.00),
    (102, 'Data Science', 8, 35000.00),
    (103, 'Machine Learning', 10, 45000.00);