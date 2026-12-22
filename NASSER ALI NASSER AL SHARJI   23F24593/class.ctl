OPTIONS (SKIP=1)

LOAD DATA

INFILE 'C:\School\class.csv'

INTO TABLE Class

FIELDS TERMINATED BY ','

OPTIONALLY ENCLOSED BY '"'

(

    class_id,

    class_name,

    grade_level,

    classroom

)
 
