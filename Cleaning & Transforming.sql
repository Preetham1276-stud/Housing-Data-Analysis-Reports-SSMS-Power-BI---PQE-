create database Project

select * from [dbo].[Housing Data]

SELECT column_name, data_type, character_maximum_length
FROM information_schema.columns
WHERE table_name = 'Housing Data';

SELECT sales_type, AVG(CAST(purchase_price AS DECIMAL(18, 2))) AS avg_purchase_price
FROM [dbo].[Housing Data]
GROUP BY sales_type;

-- as per business needs for houses haveing 3 rooms the sqm must be changed to 100

Update [dbo].[Housing Data] set sqm=100 where no_rooms=3

select sqm from [Housing Data] where no_rooms = 3
select distinct sqm from [Housing Data] where no_rooms = 3

