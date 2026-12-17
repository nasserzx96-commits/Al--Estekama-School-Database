import sqlite3

conn = sqlite3.connect("school.db")

cursor = conn.cursor()

cursor.execute("PRAGMA foreign_keys = ON")

cursor.execute("""

INSERT INTO Class VALUES

(1, 'Class A', 10, 'Room 101'),

(2, 'Class B', 11, 'Room 102'),

(3, 'Class C', 12, 'Room 103')

""")

cursor.execute("""

INSERT INTO Student VALUES

(101, 'Ahmed', '00000001', 1),

(102, 'Ali', '00000002', 2),

(103, 'Mohammed', '00000003', 3)

""")

conn.commit()

conn.close()

print("Data inserted successfully.")
 
