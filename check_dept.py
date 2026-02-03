import duckdb
con = duckdb.connect()
con.execute("CREATE TABLE s AS SELECT * FROM read_csv_auto('service_requests.csv');")
print(con.execute("""
    SELECT 
        department,
        COUNT(*) AS vol,
        AVG(DATE_DIFF('hour', created_at, completed_at)) AS avg_time
    FROM s WHERE completed_at IS NOT NULL
    GROUP BY department ORDER BY avg_time DESC
""").df())
