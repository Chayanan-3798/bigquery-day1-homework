from google.cloud import bigquery

def run_analysis():
    # สร้าง BigQuery client
    client = bigquery.Client()

    # Query ข้อ 4: คำนวณน้ำหนักแรกเกิดเฉลี่ยแยกตามปี
    query = """
        SELECT 
            year,
            ROUND(AVG(weight_pounds), 2) AS avg_weight_pounds
        FROM `bigquery-public-data.samples.natality`
        GROUP BY year
        ORDER BY year DESC
        LIMIT 5
    """

    print("Running Query via BigQuery Python Client...")
    query_job = client.query(query)
    results = query_job.result()

    print("\n--- Average Birth Weight by Year (Top 5 Recent Years) ---")
    for row in results:
        print(f"Year: {row.year} | Avg Weight: {row.avg_weight_pounds} lbs")

if __name__ == "__main__":
    run_analysis()
