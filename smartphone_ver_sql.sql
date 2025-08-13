CREATE TABLE smartphones_cleaned (
	brand_name VARCHAR,
	model VARCHAR,
	price INT,
	rating INT,
	has_5g	BOOLEAN,
	has_nfc	BOOLEAN,
	has_ir_blaster	BOOLEAN,
	processor_brand	VARCHAR,
	num_cores INT,	
	processor_speed	FLOAT,
	battery_capacity INT,	
	fast_charging_available	INT,
	fast_charging INT,	
	ram_capacity INT,	
	internal_memory	 INT,
	screen_size	FLOAT,
	refresh_rate INT,
	num_rear_cameras INT,	
	num_front_cameras INT,	
	os	VARCHAR,
	primary_camera_rear	FLOAT,
	primary_camera_front FLOAT,	
	extended_memory_available INT,	
	extended_upto INT,	
	resolution_width INT,	
	resolution_height INT
)

SELECT *
FROM smartphones_cleaned

DROP TABLE smartphones_cleaned

--- 1.แสดง brand_name, model, price ของมือถือทั้งหมด ---

SELECT brand_name,
	   model,
	   price
FROM smartphones_cleaned

--- 2.แสดงมือถือที่ราคา น้อยกว่า 10,000 ---

SELECT model,
	   price
FROM smartphones_cleaned
WHERE price <= 10000 ORDER BY price ASC

--- 3.แสดงมือถือที่มี 5G และ NFC พร้อมทั้งราคาของมัน ---

SELECT model,
	   has_5g,
	   has_nfc,
	   price
FROM smartphones_cleaned

--- 4.แสดงมือถือ 10 รุ่นราคาสูงสุด พร้อมชื่อแบรนด์ ---

SELECT brand_name,
	   model,
	   price
FROM smartphones_cleaned ORDER BY price DESC
Limit 10;

--- 5.แสดงมือถือที่ใช้ processor_brand = 'snapdragon' และมี RAM ≥ 8 GB ---

SELECT brand_name,
	   model,
	   price,
	   processor_brand,
	   ram_capacity
FROM smartphones_cleaned
WHERE processor_brand = 'snapdragon' AND ram_capacity >= 8 ORDER BY price ASC

--- 6.หาจำนวนรุ่นมือถือในแต่ละแบรนด์ ---

SELECT brand_name,
	   COUNT(model)
FROM smartphones_cleaned
GROUP BY 1

--- 7.หาค่า ราคาเฉลี่ย (avg) ของแต่ละแบรนด์ ---

SELECT brand_name,
	   ROUND(AVG(price), 2) as average_price
FROM smartphones_cleaned
GROUP BY 1

--- 8.หารุ่นที่ มีจำนวนกล้องหลังเยอะที่สุด ในแต่ละแบรนด์ ---

SELECT brand_name,
	   model,
	   num_rear_cameras
FROM smartphones_cleaned 
WHERE num_rear_cameras = (
	SELECT MAX(num_rear_cameras)
	FROM smartphones_cleaned 
);

--- 9.หาสัดส่วน (%) ของรุ่นที่มี 5G ต่อจำนวนรุ่นทั้งหมดในแต่ละแบรนด์ ---

SELECT brand_name,
	   SUM(CASE WHEN has_5g = TRUE THEN 1 ELSE 0 END) as num_with_5g,
	   COUNT(*) as total_models,
	   ROUND(SUM(CASE WHEN has_5g = TRUE THEN 1 ELSE 0 END) * 100.0/COUNT(*), 2) as pct_with_5g  
FROM smartphones_cleaned 
GROUP BY brand_name ORDER BY pct_with_5g DESC;

--- 10.ค่าเฉลี่ยความเร็ว CPU แยกตาม processor_brand ---

SELECT processor_brand,
	   AVG(processor_speed) as speed_cpu 
FROM smartphones_cleaned 
GROUP BY 1 ORDER BY speed_cpu DESC

--- 11.แบรนด์ที่มีมือถือแพงที่สุด ---

SELECT brand_name,
	   model,
	   price 
FROM smartphones_cleaned 
ORDER BY price DESC
LIMIT 1;

--- 12.มือถือที่ rating สูงสุดในแต่ละแบรนด์ ---

SELECT brand_name,
	   model,
	   rating
FROM smartphones_cleaned 
WHERE rating = (
	SELECT MAX(rating)
	FROM smartphones_cleaned 
)

--- 13.จัดอันดับ PPI เฉลี่ยต่อแบรนด์ ---

SELECT brand_name,
	   AVG(SQRT(POWER(resolution_width, 2) + POWER(resolution_height, 2)) / screen_size) AS avg_ppi
FROM smartphones_cleaned
GROUP BY brand_name
ORDER BY avg_ppi DESC;

--- 14.จำนวนรุ่นที่รองรับการเพิ่มหน่วยความจำ ---

SELECT COUNT(*)
FROM smartphones_cleaned
WHERE extended_memory_available = 1

--- 15.ค่าเฉลี่ย battery ของมือถือ fast charging ≥ 50W ---

SELECT ROUND(AVG(battery_capacity), 2)
FROM smartphones_cleaned
WHERE battery_capacity >= 50

--- 16.จัดอันดับมือถือในแต่ละแบรนด์ตามราคา ---

SELECT brand_name,
	   model,
	   price,
	   RANK() OVER (PARTITION BY brand_name ORDER BY price DESC) as price_rank
FROM smartphones_cleaned;

--- 17.รุ่นที่แพงกว่าราคาเฉลี่ยของแบรนด์ ---

SELECT brand_name, model, price, ROUND(avg_price, 2) as avg_price
FROM (
	SELECT brand_name,
	   model,
	   price,
	   AVG(price) OVER (PARTITION BY brand_name) as avg_price
	FROM smartphones_cleaned
)
WHERE price > avg_price

--- 18.มือถือที่ rating สูงกว่าค่าเฉลี่ยของแบรนด์ ---

SELECT brand_name, model, rating, ROUND(avg_rating, 2) as avg_rating
FROM (
	SELECT brand_name, 
		model, 
		rating,
		AVG(rating) OVER (PARTITION BY brand_name) as avg_rating
	FROM smartphones_cleaned
)
WHERE rating > avg_rating

--- 19.CTE – เลือกรุ่นที่เกินทุกค่าเฉลี่ย (RAM, battery, price) ---

WITH avg_values as (	
	SELECT AVG(ram_capacity) as avg_ram,
	   	   AVG(battery_capacity) as avg_battery,
	   	   AVG(price) as avg_price
	FROM smartphones_cleaned
)
SELECT s.*
FROM smartphones_cleaned s
JOIN avg_values a
ON s.ram_capacity > a.avg_ram
AND s.battery_capacity > a.avg_battery
AND s.price > a.avg_price

--- 20.วิเคราะห์สเปคต่อราคา ---

SELECT brand_name,
	   model,
	   (ram_capacity + battery_capacity + primary_camera_rear)/price as spec_ratio
FROM smartphones_cleaned	   
ORDER BY spec_ratio ASC