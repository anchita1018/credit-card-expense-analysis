LOAD DATA LOCAL INFILE "D:/Power Bi Project/credit_card.csv"
INTO TABLE cc_detail
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

USE ccdb;

/* 1. Optional: check where MySQL allows file import */
SHOW VARIABLES LIKE 'secure_file_priv';

/* 2. Load new CSV data into existing table */
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/cc_add.csv'
INTO TABLE cc_detail
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

/* 3. Verify rows were appended */
SELECT COUNT(*) AS total_rows
FROM cc_detail;

/* 4. Verify latest records */
SELECT *
FROM cc_detail
ORDER BY transaction_date DESC
LIMIT 10;
