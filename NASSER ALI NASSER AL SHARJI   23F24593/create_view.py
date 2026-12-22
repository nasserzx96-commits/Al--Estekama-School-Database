import sqlite3

conn = sqlite3.connect("school.db")

cursor = conn.cursor()

cursor.execute("""

CREATE VIEW IF NOT EXISTS student_view AS

SELECT student_id, student_name, class_id

FROM Student

""")

conn.commit()

conn.close()

print("Simple view created successfully.")
 
