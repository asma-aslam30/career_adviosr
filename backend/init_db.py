import sqlite3

DB_PATH = "career.db"

with open("models.sql", "r") as f:
    sql_script = f.read()

conn = sqlite3.connect(DB_PATH)
cur = conn.cursor()
cur.executescript(sql_script)
conn.commit()
conn.close()

print("✅ Database initialized successfully!")
