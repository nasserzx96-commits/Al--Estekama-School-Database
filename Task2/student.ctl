OPTIONS (SKIP=1)

LOAD DATA

INFILE 'C:\School\student.csv'

INTO TABLE Student

FIELDS TERMINATED BY ','

OPTIONALLY ENCLOSED BY '"'

(

    student_id,

    student_name,

    phone_number,

    class_id

)
 
