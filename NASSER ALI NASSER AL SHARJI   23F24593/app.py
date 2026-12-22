from flask import Flask

import sqlite3

app = Flask(__name__)

@app.route("/")

def display_records():

    conn = sqlite3.connect("school.db")

    cursor = conn.cursor()

    cursor.execute("SELECT * FROM Class")

    classes = cursor.fetchall()

    cursor.execute("SELECT * FROM Student")

    students = cursor.fetchall()

    cursor.execute("SELECT * FROM student_view")

    view = cursor.fetchall()

    conn.close()

    return {

        "Class Records": classes,

        "Student Records": students,

        "Student View": view,

    }

app.run()
 
