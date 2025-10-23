import sqlite3

# database connect
conn = sqlite3.connect("career.db")
cur = conn.cursor()

# table ka data fetch
cur.execute("SELECT * FROM careers;")
rows = cur.fetchall()

for row in rows:
    print(row)

conn.close()
