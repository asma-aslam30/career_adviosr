import sqlite3

DB_PATH = "career.db"  # ensure ye path correct hai, backend folder me

def add_experience_column():
    conn = sqlite3.connect(DB_PATH)
    cur = conn.cursor()
    
    # Check karo column already hai ya nahi
    cur.execute("PRAGMA table_info(students)")
    columns = [col[1] for col in cur.fetchall()]
    
    if "experience" not in columns:
        cur.execute("ALTER TABLE students ADD COLUMN experience INTEGER DEFAULT 0;")
        print("✅ 'experience' column added successfully!")
    else:
        print("ℹ️ 'experience' column already exists.")
    
    conn.commit()
    conn.close()

if __name__ == "__main__":
    add_experience_column()
