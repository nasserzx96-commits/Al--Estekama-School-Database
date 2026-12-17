import sqlite3

conn = sqlite3.connect("school.db")

cursor = conn.cursor()

cursor.execute("PRAGMA foreign_keys = ON")

cursor.execute("""

CREATE TABLE IF NOT EXISTS Class (

    class_id INTEGER PRIMARY KEY,

    class_name TEXT,

    grade_level INTEGER,

    classroom TEXT

)

""")

cursor.execute("""

CREATE TABLE IF NOT EXISTS Student (

    student_id INTEGER PRIMARY KEY,

    student_name TEXT,

    phone_number TEXT,

    class_id INTEGER,

    FOREIGN KEY (class_id) REFERENCES Class(class_id)

)

""")

conn.commit()

conn.close()

print("Database and tables created successfully.")
 
