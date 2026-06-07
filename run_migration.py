import oracledb
import re

# Database connection parameters
USER = 'sys'
PASSWORD = 'MeuProject2026#'
DSN = 'localhost:1521/FREEPDB1'
SCRIPT_PATH = 'hms_script.sql'

def run_sql_script():
    print("Connecting to Oracle Database via port 1521...")
    # Connect directly as SYSDBA over the mapped port
    connection = oracledb.connect(user=USER, password=PASSWORD, dsn=DSN, mode=oracledb.SYSDBA)
    cursor = connection.cursor()
    print("Connected successfully! Parsing script...")

    with open(SCRIPT_PATH, 'r', encoding='utf-8') as f:
        sql_content = f.read()

    # Split the script into individual statements using standard SQL blocks
    statements = re.split(r';\s*\n|/\s*\n', sql_content)
    
    success_count = 0
    for statement in statements:
        cleaned = statement.strip()
        if not cleaned or cleaned.upper().startswith('SET ') or cleaned.upper().startswith('WHENEVER '):
            continue
        
        try:
            cursor.execute(cleaned)
            success_count += 1
        except Exception as e:
            print(f"\n[!] Error executing statement:\n{cleaned[:100]}...")
            print(f"Reason: {e}")

    connection.commit()
    cursor.close()
    connection.close()
    print(f"\n[+] Migration complete! Successfully executed {success_count} statements.")

if __name__ == '__main__':
    run_sql_script()