


--- Duplicate 
select try_cast(Order_ID as float) as Order_id ,count(*) as DuplicateCount from [dbo].[Chocolate_Sales]
group by Order_ID
having count(*)>1
select * from [dbo].[Chocolate_Sales]

---2. Show unique countries
SELECT DISTINCT Country
FROM Chocolate_Sales;

----3. Total sales amount
select Sum(try_cast(Amount as float)) as Total_Sales_Amount 
FROM Chocolate_Sales;

---4. Average discount
select Avg(try_cast(Discount_Pct as float)) as Avg_Discount
FROM Chocolate_Sales;

-----5. Highest sales amount
select Max(try_cast(Amount as float)) as Highest_Amount FROM Chocolate_Sales;


---6. Sales from India

select * 
from Chocolate_Sales
where Country = 'India'

---7. Sales above 5000
select * from Chocolate_Sales
where try_cast(Amount as Float)>5000;


---8. Discount greater than 10%
select * from Chocolate_Sales
where Try_Cast(Discount_pct as Float) >=10

----9. Sales between two amounts
select * from Chocolate_Sales
where Try_cast(Amount as Float) between 2000 and 5000;

---second Highest_Salary
select 
max(try_cast(Amount as float)) as SecondHighestSale
from [dbo].[Chocolate_Sales]
 where try_cast(Amount as float)<
 (
select 
max(try_cast(Amount as float))
from [dbo].[Chocolate_Sales]
)

---checking isnull 
select * from Chocolate_Sales
where Order_ID is null
or Product is null
or Country is null 
or Channel is null 
or Salesperson is null
or try_cast(Order_Date as Date) is null 
or try_cast(Discount_Pct as float) is null
or try_cast(Price_per_Box as float) is null
or try_cast(Marketing_Spend as float) is null 
or try_cast(Boxes_Shipped as float) is null 
or try_cast(Amount as float) is null 

---show all column_name 
select column_name from INFORMATION_SCHEMA.COLUMNS
where table_name = 'Chocolate_Sales'

--10. Sales by product
select Product,sum(try_cast(Amount as float)) as Sales from Chocolate_Sales
group by Product 

---11. Average sales by channel
select * from Chocolate_Sales

select Channel, Avg(try_cast(Amount as float)) as Amount from Chocolate_Sales
group by Channel

----ORDER BY
---12. Top sales records
select Top 10 *  from Chocolate_Sales
order by try_cast(Amount as float) desc

----Aggregate Functions
----13. Highest sales amount

Select max(try_cast(Amount as float)) as Amount from Chocolate_Sales
order by max(try_cast(Amount as float)) desc

--14. Lowest sales amount
Select min(try_cast(Amount as float)) as Amount from Chocolate_Sales
order by min(try_cast(Amount as float)) desc

----Date Functions
---15. Extract year
select *,Year(try_cast(order_Date as Date)) as Order_Year from Chocolate_Sales

---16. Monthly sales
select  Month(try_cast(order_date as Date)) as Order_month , sum(try_cast(Amount as float)) as sales  from Chocolate_Sales
group by Month(try_cast(order_date as Date))

----
select count(*) as isnull_count from  Chocolate_Sales  where try_cast(order_date as Date) is null

update Chocolate_Sales set order_date  = 00-0-0000 where Month(try_cast(order_date as Date)) is null

---CASE Statement
---17. Sales category

select Order_id,try_cast(Amount as Float),
Case
    when try_cast(Amount as Float)>10000 Then 'High'
	when try_cast(Amount as Float)>5000  Then 'Mediam'
else 'Low'
END as Sales_category
From Chocolate_Sales;

-----ISNULL
---18. Replace null marketing spend
select count(*) as IS_null from Chocolate_Sales
where try_cast(marketing_Spend as float) is null

update Chocolate_Sales set marketing_Spend = 0 where marketing_Spend  is null

select * from Chocolate_Sales

---VIEW
---19. Create sales summary view

create view vw_sales_summary 
as 
select Country,
sum(try_cast(Amount as float)) as Sales
from Chocolate_Sales
group by Country
---create also 
select * from  vw_sales_summary 


---STORED PROCEDURE
---21. Procedure for country sales

Create Procedure sp_CountrySales
as
Begin
select Country,
Sum(try_cast(Amount as float)) as Sales from Chocolate_Sales
group by Country 
END

---Executive also 
Exec sp_CountrySales

----PARAMETERIZED PROCEDURE

---23. Sales by country

create procedure SP_Country_Sales
   @CountryName varchar(50) 
as
Begin 
select * from Chocolate_Sales
where Country=@CountryName;
END;

exec SP_Country_Sales 'india'

---CTE
-----25. CTE total sales

With CTETotal_sales 
as
( select Country,
sum(try_cast(Amount as float)) as TotalSales from Chocolate_Sales
group by country
)
select * from CTETotal_sales 


----26. Top countries using CTE
with Country_sales 
as
(
Select Country ,sum(try_cast(Amount as float)) as Total_Sales 
from Chocolate_Sales
group by Country
)
select Top 3 * from Country_sales 
order by Total_Sales  desc

----WINDOW FUNCTIONS
---27. Row number

select *,row_number() over(order by try_cast(Amount as float) desc) as Row_number from Chocolate_Sales


---28. Rank sales
select *,rank() over(order by try_cast(Amount as float) desc) as rank_number from Chocolate_Sales


----CASE WHEN
---29. Sales category

----34. Dense rank by country

select * from [dbo].[Chocolate_Sales]

select Country,try_cast(Amount as float) as Amount,
DENSE_RANK() over(partition by Country order by try_cast(Amount as float) desc) as Dense_rank_Amount
from [dbo].[Chocolate_Sales]

-----Subqueries
----35. Orders above average sales

select * 
from  [dbo].[Chocolate_Sales]
where try_cast(Amount as float) >
(
select Avg(try_cast(Amount as float)) as Sales_Amount
from  [dbo].[Chocolate_Sales]
)

---CTE
---36. CTE example

with cteSales as
(
select Country,
Sum(try_Cast(Amount as Float)) as Sales
from [dbo].[Chocolate_Sales]
group by Country
)
select * from [dbo].[Chocolate_Sales]

----Views
---37. Create sales view
create view vw_Total_Sales as 
Select Country, 
Sum(try_cast(Amount as Float)) as Sales
from  [dbo].[Chocolate_Sales]
group by Country

---Stored Procedure
---38. Stored procedure example
Create Procedure GetCountrySales 
As
Begin 
Select Country,
      sum(try_cast(Amount as float)) as Total_Sales
from [dbo].[Chocolate_Sales]
group by Country
End

----Index
---39. Create index

Create Index idx_country on 
Chocolate_Sales(Country);

---Advanced Queries
--40. Top salesperson
select * from [dbo].[Chocolate_Sales]

select  top 1 Salesperson,
sum(Try_Cast(Amount as float)) as Sales from [dbo].[Chocolate_Sales]
group by Salesperson
order by sum(Try_Cast(Amount as float)) desc;

---41. Sales after discount

Select *,
( try_cast(Discount_Pct as float) * try_cast(Amount as float)/100) as Sales_After_Discount 
from [dbo].[Chocolate_Sales]

---42. Profit assumption query

select *, 
  (TRY_CAST(Marketing_Spend as float) - try_cast(amount as float)) as  Profit_Assumption
from [dbo].[Chocolate_Sales]

----43. Running total sales
select Order_Date,try_cast(Amount as float) as Amount,
    Sum(try_cast(Amount as float)) over(order by try_cast(order_date as Date)) as Running_Total_Sales
from [dbo].[Chocolate_Sales]


----44. Previous sale amount
select *,LAG(try_cast(Amount as float)) over(order by try_cast(order_date as Date)) as Previous_Sale_Amount
from [dbo].[Chocolate_Sales]

---45. Next sale amount
select *, Lead(try_cast(Amount as float)) over(order by try_cast(order_date as Date)) as Next_Sale_Amount from 
[dbo].[Chocolate_Sales]

---46. Create temp table


select *
into #TempSales from [dbo].[Chocolate_Sales] 
where try_cast(Amount as float) >5000


----Sales contribution %
select Country,sum(try_cast(Amount as float)) *100.0/
(select sum(try_cast(Amount as float))) AS Sales_Coutribution from [dbo].[Chocolate_Sales]
group by Country

---Create index
create index idX_Country on Salesdata(Country) from [dbo].[Chocolate_Sales]

CREATE INDEX idx_country
ON SalesData(Country);


select * from idx_country
select * from [dbo].[Chocolate_Sales]

---Pivot sales by channel

select * 
from ( 
select Country,Channel,try_cast(Amount as float) from Chocolate_Sales
)
src
Pivot 
(
sum(try_cast(amount as float)) as Amount  for channel IN ([Online],[Retail])
)piv;

----LEAD FUNCTION
--- Next sales amount

select Order_id,try_cast(Amount as float),
    Lead(TRY_CAST(amount as float)) over(order by try_cast(Order_date as date)  desc) as Next_Amount
from Chocolate_Sales

---LAG FUNCTION
----Previous sales amount

select Order_id ,try_cast(Amount as float) as Amount,
   Lag(try_cast(amount as float)) over( order by try_cast(order_date as date) desc) as Privies_Amount from Chocolate_Sales


---NTILE
--- Divide sales into quartiles
select order_id ,TRY_CAST(amount as float) as Amount,
    Ntile(5) over(order by try_cast(Amount as float) desc) as Quartile
	from Chocolate_Sales

