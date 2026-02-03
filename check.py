import duckdb
con = duckdb.connect()
con.execute("CREATE TABLE s AS SELECT * FROM read_csv_auto('service_requests.csv');")
print(con.execute("""
    SELECT 
        AVG(DATE_DIFF('hour', created_at, reviewed_at)) AS avg_rev,
        AVG(DATE_DIFF('hour', reviewed_at, approved_at)) AS avg_app,
        AVG(DATE_DIFF('hour', approved_at, completed_at)) AS avg_com
    FROM s WHERE completed_at IS NOT NULL
""").df())
