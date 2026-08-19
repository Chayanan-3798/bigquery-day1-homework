-- ข้อ 1: [babynames] ชื่อผู้หญิง (gender = 'F') ยอดนิยม 10 อันดับแรก พร้อมจำนวน
SELECT name, count
FROM `babynames.names_2014`
WHERE gender = 'F'
ORDER BY count DESC
LIMIT 10;

-- ข้อ 2: [babynames] แต่ละเพศมีกี่ชื่อ และยอด count รวมเท่าไร (GROUP BY gender)
SELECT 
    gender,
    COUNT(DISTINCT name) AS total_names,
    SUM(count) AS total_count
FROM `babynames.names_2014`
GROUP BY gender;

-- ข้อ 3: [babynames] หาชื่อ unisex — ชื่อที่มีทั้งเพศ M และ F (ชื่อเดียวกันปรากฏ 2 เพศ)
SELECT name
FROM `babynames.names_2014`
GROUP BY name
HAVING COUNT(DISTINCT gender) = 2;

-- ข้อ 4: [natality] น้ำหนักแรกเกิดเฉลี่ย (weight_pounds) แยกตามปี (year)
SELECT 
    year,
    ROUND(AVG(weight_pounds), 2) AS avg_weight_pounds
FROM `bigquery-public-data.samples.natality`
GROUP BY year
ORDER BY year ASC;

-- ข้อ 5: [natality] 10 รัฐ (state) ที่มีจำนวนบันทึกมากที่สุด (WHERE state IS NOT NULL)
SELECT 
    state,
    COUNT(*) AS record_count
FROM `bigquery-public-data.samples.natality`
WHERE state IS NOT NULL
GROUP BY state
ORDER BY record_count DESC
LIMIT 10;
