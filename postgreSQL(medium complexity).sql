-- A. QUERYING DATA

-- 1.SELECT

-- select all from a table statement
select * from sales_data;

-- select statement to retrieve customer_name and email
select sd.customer_name,sd.customer_email
from sales_data sd;

-- Concat in postgre
select
sd.customer_name, sd.customer_email , sd.customer_name ||''||sd.customer_id  as unique_id
from sales_data sd ;

-- NOW() FUNCTION -> USE FOR DATE AND TIME WHICH RETURN CURRENT DATE AND TIME

select now();

--2. Column Aliases-> temporary name of column
select
sd.customer_name as Manxeko_naam , sd.customer_email as Manxeko_email 
from sales_data sd ;

-- Concat
select
sd.customer_name as Manxeko_naam, sd.customer_email as Manxeko_email, sd.customer_name ||''|| sd.customer_id as Manxeko_unique_id
from sales_data sd ;


-- 3. Order By-> sort rows in ascending or descending order based on expression
-- order by has 2 field asc-> ascending desc-> descending
select * from sales_data sd ;

select
sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd
order by sd.total_amount desc ;

select
sd.customer_name,sd.customer_email,sd.customer_country
from sales_data sd
order by sd.customer_name;
select
sd.customer_name,sd.customer_email,sd.customer_country
from sales_data sd
order by sd.customer_country;


-- 4.Distinct->select only unique rows by comparing every column
-- if it get one column different then it return the row as a unique row
select
distinct(sd.customer_name),sd.customer_country,sd.total_amount
from sales_data sd
where sd.customer_name='Krista Williams'
order by sd.total_amount desc ;

-- 5.DISTINCT ON-> clause allows you to retrive unique rows based on specified columns.
--            include order by is not necessary but if you do include ORDER BY, its leftmost expressions must match DISTINCT ON or PostgreSQL will throw an error.
       
select
distinct on (sd.customer_name) sd.customer_name,sd.customer_country ,sd.customer_email
from sales_data sd
order by sd.customer_name;

-- B. FILTERING DATA
-- 1. WHERE -> select statement returns all rows from one or more columns in a table.
--              to retrieve rows that satisfy a specified condition, you use a where clause.
-- = equal
select * from sales_data sd;
select
sd.customer_name,sd.customer_country,sd.customer_city
from sales_data sd
where sd.customer_city='Port James';

-- >
select
sd.customer_id,sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd
where sd.total_amount>2000;
-- <
select
sd.customer_id,sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd
where sd.total_amount<2000;
-- >=
select sd.customer_id,sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd
where sd.total_amount>=384.20;
-- <=
select sd.customer_id,sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd
where sd.total_amount<=384.24;

-- <> or !=
select sd.customer_id,sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd
where sd.total_amount!='384.24';

select sd.customer_id,sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd
where sd.total_amount<>'384.24';

--2. AND OR
-- AND-> both the condition must be true to return rows
-- OR -> if one of the condition is true then it return rows
select sd.customer_id,sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd
where sd.customer_name='Lindsay Gonzalez' and sd.customer_country='Estonia';

select sd.customer_id,sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd
where sd.customer_name='Lindsay Gonzalez' or sd.customer_country='Turkmenistan';

--3. IN-> check whether the value in a list match or  not (value1,value2)
select sd.customer_id,sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd 
where sd.customer_id in(1,10);
-- gives customer whose id is 1 and 10

-- 4.between-> check if a value falls within a range of values.
select sd.customer_id,sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd 
where sd.total_amount between '1000' and '2000';

-- 5.like -> used for specified pattern
select
sd.customer_name,sd.customer_country
from sales_data sd
where sd.customer_name like 'A%';

select
sd.customer_name,sd.customer_country
from sales_data sd
where sd.customer_name like '_l%';

select
sd.customer_name,sd.customer_country
from sales_data sd
where sd.customer_country like 'C_ad';

select
sd.customer_name,sd.customer_country
from sales_data sd
where sd.customer_country like 'Co%';

-- a% ->  start with a , %a end with a 
-- a_c_b -> containing a at first c at third and b at fifth 
-- ilike -> remove case sensitivity 
select
sd.customer_name,sd.customer_country
from sales_data sd
where sd.customer_name ilike 'a%';

-- 6.ISNULL
select * from sales_data sd ;
select sd.customer_name,sd.customer_country,sd.shipping_date 
from sales_data sd 
where sd.shipping_date  is null;

--  7.not(<>)-> not in a list
select sd.customer_name,sd.customer_country,sd.customer_email
from sales_data sd
where sd.customer_name <> 'Nancy Gonzalez'

-- 8.postgresql LIMIT
-- the number of rows return by the query

select * from sales_data sd
limit 5;

select * from sales_data sd 
limit 10;

 select * from sales_data sd 
 limit 30;
 
 -- 9. FETCh
 -- postgresql supports the fetch clause to skip 
 -- a certain number of rows then fetch a sepecific number of rows.
 
select sd.customer_name,sd.customer_country,sd.customer_email
from sales_data sd
fetch first row only;

select sd.customer_name,sd.customer_country,sd.customer_email
from sales_data sd
fetch next 10 rows only;

-- last 10 rows
select sd.customer_name,sd.customer_country,sd.customer_email
from sales_data sd
order by sd.customer_name desc
fetch next 10 rows only;


 -- C. Group Data
 -- 1.GROUP BY-> it divides the rows returned from the select statement into groups
 select sd.customer_country,sd.customer_name,sd.product_name
 from sales_data sd
 group by sd.customer_country,sd.customer_name,sd.product_name;
 
 -- 2. HAVING
 -- the having clause specifies a search condition for a group. the havong 
 -- clause is often used with the group by clause to filter groups based on a specified
 -- condition
 select
 sd.customer_name,
 sd.customer_state,
 sd.total_amount
 from sales_data sd
 group by sd.customer_name ,sd.customer_state,sd.total_amount 
 having sd.total_amount > 2000;

  -- 3. GROUPING SETS
 --  A grouping set is denoted by a comma-separated list of columns placed inside
 -- parentheses;(column1,column2)
 select
 sd.customer_name,
 sd.customer_state,
 sd.total_amount
 from sales_data sd
 group by (sd.customer_name ,sd.customer_state,sd.total_amount)
 having sd.total_amount > 2000
 order by customer_name ;
 
 -- 4. CUBE
  -- cube is a subclause of the group by clause. the cube allows you to 
  -- generate multiple grouping set
 select
 sd.customer_name ,sd.customer_country ,sd.total_amount 
 from sales_data sd
 group by cube (sd.customer_name ,sd.customer_country,sd.total_amount)
 order by sd.customer_name ;
 
 -- 5. ROLL UP
 --> Roll up is a subclause of the group by clause that offers a shorthand
 -- for defining multiple grouping sets.
 -- ROLL UP is an extension of group by that adds subtotals and grand total to
 -- your results in a single query(PostgreSQL 9.5 and later)
 
 select * from sales_data sd;
 select order_date,customer_country,sum(total_amount) as Total
 from sales_data sd 
 group by rollup (order_date,customer_country)
 order by order_date,customer_country;
 
 -- D. Set Operation
 -- 1.UNION-> without dublicates
 select c.id,c.name,c.email from customers c
 union 
 select c.id,c.name,c.email from customers c
 -- 2.union all -> with dublicates
 select c.id,c.name,c.email from customers c
 union all
 select c.id,c.name,c.email from customers c
 
 -- 3.Intersect -> combines the result sets a and b
 --> remove duplicates
 select c.id,c.name,c.email from customers c
 intersect
 select c.id,c.name,c.email from customers c
 
 -- 4. EXCEPT
 --> except returns distinct rows from the first (left) query
 -- that are not in the second (right)  query . only extract data of
 -- left table which are not matching with right row
 select c.id,c.name,c.email from customers c
 except
 select c.id,c.name,c.email from customers c
 
 -- E. CTE (Common Table Expression)
 -- 1.CTE
 /*
  * a cte helps you to enhance the readability of complex query by breaking it down into smaller and more reusable parts 
  * . WITH CLAUSE-> introduce the common table expression(CTE). it is followed by 
  * the name of the cte and a list of column names in parentheses.
  * */
 
 with cte_create as (
 select sd.customer_name,sd.customer_phone,sd.customer_city
 from sales_data sd
 where sd.customer_name ilike 'a%'
 )
 select * from cte_create;
 
 -- 2.Recursive CTE
 with recursive recursive_cte as (
 select sd.customer_name,sd.customer_phone,sd.customer_city
 from sales_data sd
 union
 select sd.customer_name,sd.customer_phone,rc.customer_city
 from sales_data sd
 join recursive_cte rc
 on sd.customer_name= rc.customer_name
 )
 select * from recursive_cte;
 
 
 
 
 
 
 
 
 
 
 
 