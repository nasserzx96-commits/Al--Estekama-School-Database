CONNECT school_user

CREATE TABLE Class (

    class_id NUMBER PRIMARY KEY,

    class_name VARCHAR2(30),

    grade_level NUMBER,

    classroom VARCHAR2(20)

);

CREATE TABLE Student (

    student_id NUMBER PRIMARY KEY,

    student_name VARCHAR2(50),

    phone_number VARCHAR2(15),

    class_id NUMBER,

    FOREIGN KEY (class_id)

    REFERENCES Class(class_id)

);

SELECT table_name FROM user_tables;

SELECT * FROM Class;

SELECT * FROM Student;

CREATE VIEW student_class_view AS

SELECT s.student_id, s.student_name,

       c.class_name, c.grade_level, c.classroom

FROM Student s

JOIN Class c

ON s.class_id = c.class_id;

SELECT * FROM student_class_view;

GRANT SELECT ON student_class_view TO school_role;
 
