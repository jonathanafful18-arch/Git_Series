-- Checking Dataset
SELECT *
FROM cleaned_retail_sales;

-- Dataset Count
SELECT COUNT(*) AS Total_Records
From cleaned_retail_sales;

-- Check the table structure
DESCRIBE cleaned_retail_sales;

SELECT
    Transaction_Date_Clean,
    Unit_Price,
    Purchase_Amount,
    Expected_Purchase_Amount,
    Amount_Difference
FROM cleaned_retail_sales
LIMIT 10;

-- Convert Purchase_Amount to Decimal
SELECT
    Purchase_Amount,
    CAST(
        NULLIF(
            TRIM(
                REPLACE(
                    REPLACE(Purchase_Amount, 'GHS ', ''),
                    ',',
                    ''
                )
            ),
            ''
        ) AS DECIMAL(12,2)
    ) AS Cleaned_Purchase_Amount
FROM cleaned_retail_sales;

-- Convert Expected_Purchase_Amount to Decimal
SELECT
	Expected_Purchase_Amount,
    CAST(
		NULLIF(
			TRIM(
				REPLACE(
					REPLACE(Expected_Purchase_Amount, 'GHS ', ''),
                    ',', ''
                )
            ),
            ''
        ) AS DECIMAL(12,2)
    ) AS Cleaned_Expected_Amount
FROM cleaned_retail_sales;

-- Convert Amount_Difference to Decimal
SELECT 
	Amount_Difference,
    CAST(
		NULLIF(
			TRIM(
				REPLACE(
					REPLACE(Amount_Difference, 'GHS ', ''),
                    ',', ''
                )
            ),
            ''
        ) AS DECIMAL(12,2)
    ) AS Cleaned_Amount_Difference
FROM cleaned_retail_sales;

-- Convert Unit_Price to Decimal
SELECT
	Unit_Price,
    CAST(
		NULLIF(
			TRIM(
				REPLACE(
					REPLACE(Unit_Price, 'GHS ', ''),
                    ',', ''
                )
            ),
            ''
        ) AS DECIMAL(12,2)
    ) AS Cleaned_Unit_Price
FROM cleaned_retail_sales;

-- Convert Transaction_ID to VARCHAR
ALTER TABLE cleaned_retail_sales
MODIFY COLUMN Customer_Name VARCHAR(100),
MODIFY COLUMN Email VARCHAR(150),
MODIFY COLUMN City VARCHAR(100),
MODIFY COLUMN Product VARCHAR(100),
MODIFY COLUMN Correct_Category VARCHAR(100),
MODIFY COLUMN Payment_Method VARCHAR(50),
MODIFY COLUMN Order_Status_Clean VARCHAR(50),
MODIFY COLUMN Email_Validation VARCHAR(50),
MODIFY COLUMN Amount_Status VARCHAR(50);

DESCRIBE cleaned_retail_sales;

-- Convert Monetary Columns to Decimal
-- New Column For Unit Price
ALTER TABLE cleaned_retail_sales
ADD COLUMN Unit_Price_New DECIMAL(12,2);

UPDATE cleaned_retail_sales
SET Unit_Price_New =
    CAST(
        NULLIF(
            TRIM(
                REPLACE(
                    REPLACE(Unit_Price, 'GHS ', ''),
                    ',',
                    ''
                )
            ),
            ''
        ) AS DECIMAL(12,2)
    );

-- New Column For Purchase Amount
ALTER TABLE cleaned_retail_sales
ADD COLUMN Purchase_Amount_New DECIMAL(12,2);

UPDATE cleaned_retail_sales
SET Purchase_Amount_New =
	CAST(
		NULLIF(
			TRIM(
				REPLACE(
					REPLACE(Purchase_Amount, 'GHS ', ''),
                    ',', ''
                )
            ),
            ''
        ) AS DECIMAL(12,2)
    );

-- New Column For Expected Purchase Amount
ALTER TABLE cleaned_retail_sales
ADD COLUMN Expected_Purchase_Amount_New DECIMAL(12,2);

UPDATE cleaned_retail_sales
SET Expected_Purchase_Amount_New =
	CAST(
		NULLIF(
			TRIM(
				REPLACE(
					REPLACE(Expected_Purchase_Amount, 'GHS ', ''),
                    ',', ''
                )
            ),
            ''
		) AS DECIMAL(12,2)
    );

-- New Column For Amount Difference
ALTER TABLE cleaned_retail_sales
ADD COLUMN Amount_Difference_New DECIMAL(12,2);

UPDATE cleaned_retail_sales
SET Amount_Difference_New = 
	CAST(
		NULLIF(
			TRIM(
				REPLACE(
					REPLACE(Amount_Difference, 'GHS ', ''),
                    ',', ''
                )
			),
            ''
        ) AS DECIMAL(12,2)
    );

SELECT *
FROM cleaned_retail_sales;

-- CONVERT DATE to date
SELECT 
	Transaction_Date_Clean,
    STR_TO_DATE(
		NULLIF(TRIM(Transaction_Date_Clean), ''), '%d/%m/%Y'
    ) AS Converted_Date
FROM cleaned_retail_sales
LIMIT 20;

UPDATE cleaned_retail_sales
SET Transaction_Date_Clean =
    STR_TO_DATE(
        NULLIF(TRIM(Transaction_Date_Clean), ''),
        '%d/%m/%Y'
    );

ALTER TABLE cleaned_retail_sales
MODIFY COLUMN Transaction_Date_Clean DATE;

DESCRIBE cleaned_retail_sales;
    

    






