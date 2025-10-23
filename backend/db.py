# import sqlite3

# DB_PATH = "career.db"

# def get_conn():
#     conn = sqlite3.connect(DB_PATH)
#     conn.row_factory = sqlite3.Row
#     return conn

# def fetch_all_careers():
#     conn = get_conn()
#     cur = conn.cursor()
#     cur.execute("SELECT id, title, required_skills, avg_salary FROM careers")
#     rows = [dict(r) for r in cur.fetchall()]
#     conn.close()
#     return rows

# def insert_student(name, skills, education="", interests=""):
#     conn = get_conn()
#     cur = conn.cursor()
#     cur.execute(
#         "INSERT INTO students (name, skills, education, interests) VALUES (?, ?, ?, ?)",
#         (name, ",".join(skills), education, interests)
#     )
#     sid = cur.lastrowid
#     conn.commit()
#     conn.close()
#     return sid

# def save_recommendation(student_id, career_id, score):
#     conn = get_conn()
#     cur = conn.cursor()
#     cur.execute(
#         "INSERT INTO recommendations (student_id, career_id, match_score) VALUES (?, ?, ?)",
#         (student_id, career_id, score)
#     )
#     conn.commit()
#     conn.close()

import sqlite3

DB_PATH = "career.db"

def get_conn():
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    return conn

def fetch_all_careers():
    conn = get_conn()
    cur = conn.cursor()
    cur.execute("SELECT id, title, required_skills, avg_salary FROM careers")
    rows = [dict(r) for r in cur.fetchall()]
    conn.close()
    return rows

def insert_student(name, skills, education="", interests="", experience=0):
    conn = get_conn()
    cur = conn.cursor()
    cur.execute(
        "INSERT INTO students (name, skills, education, interests, experience) VALUES (?, ?, ?, ?, ?)",
        (name, ",".join(skills), education, interests, experience)
    )
    sid = cur.lastrowid
    conn.commit()
    conn.close()
    return sid

def save_recommendation(student_id, career_id, score):
    conn = get_conn()
    cur = conn.cursor()
    cur.execute(
        "INSERT INTO recommendations (student_id, career_id, match_score) VALUES (?, ?, ?)",
        (student_id, career_id, score)
    )
    conn.commit()
    conn.close()