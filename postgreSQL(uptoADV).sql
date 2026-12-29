-- SUBQUERY
/*
 * a subquery is a query nested within another query. A subquery is also known as an
 * inner query or nested query
 */
-- in where clause(corelated sub query)
select
sd.customer_name,sd.customer_country,sd.total_amount
from sales_data sd
where sd.total_amount>(select avg(sd2.total_amount)
from sales_data sd2)

-- in from clause
select customer_id,customer_name,total_spent
from (select customer_id,customer_name,sum(total_amount) as total_spent
from sales_data group by customer_id,customer_name
order by customer_id)as customer_details
where total_spent>1000;




-- in select clause
select
c.name,
(select count(*) from orders o where o.customer_id =c.id)
as order_count
from customers c

-- ANY OPERATOR
/*any operator in postgresql compares a scaler value against a set of values
 * returned by a subquery or against an array and return true if the comparison
 * holds for at least one 
 * element.its syntax is exp any(subquery) or exp any(array_expression)
 * 
 * */
select * from sales_data ;

select * from sales_data
where order_status=any(array['Returned','Cancelled']);

select customer_name,customer_email
from sales_data
where customer_name ilike any(array['a%','b%']);

-- ALL OPERATOR
/*
 * The postgresql all operator allows you to compare a value with all values in a set returned by a subquery.
 * 
 * all compare each value and if its match or fullfill the criteria then only return the result
 * */

-- with subquery

select * from sales_data sd 
where sd.total_amount > all (select sd2.total_amount from sales_data sd2
where sd2.customer_name ='Amanda Roy');

-- with arrays
select * from sales_data sd 
where sd.order_status ilike all(array['Cancelled']);

-- EXIST OPERATOR
/*
 * the exist operator is a boolean operator that checks the exitence of rows in a subquery.
 * if the subqury returns at least one row the exists operator returns true. if the 
 * subqury reuturns no row the exists returns false .
 * 
 * */
select * from customers c 
where exists(select 1 from orders o 
where c.id =o.customer_id )

-- not exists
select * from customers c 
where not exists(select 1 from orders o 
where c.id =o.customer_id )


-- SELECT INTO
/*
 * select into has two completely different meanings depending on whether
 * you run it in standard sql or inside a PL/pgSQL block (Functions/procedures).
 * 
 * */
select * from sales_data sd ;
select customer_id,customer_name,customer_email,customer_phone,customer_city,customer_country
into customer_details
from sales_data;

select * from customer_details;
-- this conflicts with sql so

create table customer_details_new as
select customer_id,customer_name,customer_email,customer_phone,customer_city,customer_country
from sales_data;

select * from customer_details_new;
CREATE TABLE contacts (
    contact_id uuid DEFAULT gen_random_uuid(),
    first_name VARCHAR NOT NULL,
    last_name VARCHAR NOT NULL,
    email VARCHAR NOT NULL,
    phone VARCHAR,
    PRIMARY KEY (contact_id)
);
INSERT INTO contacts ( first_name, last_name, email, phone)
VALUES
  ('John', 'Smith', 'john.smith@example.com',  '408-237-2345'),
  ('Jane', 'Smith', 'jane.smith@example.com', '408-237-2344'),
  ('Alex', 'Smith', 'alex.smith@example.com', '408-237-2343')
RETURNING *;

select * from contacts;
/*
057d5af9-a6cf-4cc2-82e2-0b74794f0456
d74dd767-d4a1-431d-b762-2fdb8342de56
eee7f2ef-a158-4bfe-b93d-74e0f1e27d6b
*/

-- POSTGRESQL JSON
/*
 * JSON stands for javaScript object Notation.JSON is a lightweight data
 * interchange format that is readable for humans and simple for computers to parse.
 * 
 * JSON is based on two main data structure objects and arrays.
 * */
--a.OBJECTS
/*
 * An objects is defined as an unordered collection of key-value pairs enclosed in 
 * curly braces {}. Each pair includes:
 * - a key which is a string surrounded by double quotes(").
 * - a colon : that seperates the key and value.
 * - a value that can be a string, a number, or even an objects.
 * */

-- EG:- {"Title":"Chamber Italian", "release_year":2006,"length":117}

-- b.ARRAYS
/*
 * an array is an ordered list of values enclosed in square brackets []. the values do
 * not have to be the same type.additionally, an array may contain values of any valid
 * json data type including objects and arrays.
 * 
 * 
 * */

-- EG:- ["Chamber Italian","Grosse Wonderful","Airport Pollock"]

-- DATA Type in JSON 
/*
 * JSON supports some data type including:
 * -String:"joe"
 * -Number:100,9.99,...
 * -Boolean;True and False
 * -Null:null
 *
 * */

 -- PostgreSQL JSON data types 
/*
 * postgreSQL offers two data types for storing JSON:
 * -JSON- Store an exact copy of the JSON text.
 * -JSONB-Store the JSON data in binary format.
 * 
 * */

create table products(
id serial primary key,
name varchar(255) not null,
properties JSONB
);

insert into products(name,properties)
values
('Ink Fusion T-shirt','{"color":"white","size":["S","M","L","XL"]}')
returning *;


insert into products(name,properties)
values
('ThreadVerse T-Shirt','{"color":"black","size":["S","M","L","XL"]}'),
('Design Dynamo T-Shirt','{"color":"blue","size":["S","M","L","XL"]}')
returning *;

select id,name,properties
from products;

select id,name,properties -> 'color' as color,properties -> 'size' as size
from products;


-- Storing JSON Array
create table contacts2(
id serial primary key,
name varchar(255) not  null,
phones jsonb
);

insert into contacts2(name,phones)
values
('Jhon Doe','["408-111-2222","408-111-2223"]'),
('Jane Doe','["212-111-2222","212-111-2223"]')

returning *;


 select
 name,
 phones ->> 0 "work phone"
 from
 contacts2;
 
 -- HSTORE
 /*
  * the hstore modele implements the hstore data type for storing
  * keu-value pairs in a single value. The keys and values are text string only.
  * 
  * */
 -- before working with the hstore data type you need to enable the hstore extension
 -- which loads the contrib module to your postgreSQL instance.
 create extension hstore;
 
  create table books(
  id serial primary key,
  title varchar (255),
  attr hstore
  );

  insert into books(title,attr)
  values
  ('postgreSQL Tutorial','"paperback"=> "243",
"publisher"=> "postgreSQLtutorial.com",
"language"=> "English",
"ISBN-13"=> "978-1449345993845",
"weight" => "11.2 ounces"'
 );

INSERT INTO books (title, attr)
VALUES
  (
    'PostgreSQL Cheat Sheet', '
"paperback" => "5",
"publisher" => "postgresqltutorial.com",
"language"  => "English",
"ISBN-13"   => "978-1449370001",
"weight"    => "1 ounces"'
  );

select attr from books;
---
SELECT
	attr -> 'ISBN-13' AS isbn
FROM
	books;
--- 
SELECT
	title, attr -> 'weight' AS weight
FROM
	books
WHERE
	attr -> 'ISBN-13' = '978-1449370001';


-- ARRAY
/*
 * Array can be one-dimensional, multidimesional, or even nested arrays.
 * 
 * Every data type has its companion array types eg. integer has an integer[]
 * array type, character has character[] array type.
 * */

create table contact3(
id serial primary key,
name varchar (100),
phones text []
);

insert into contact3(name,phones)
values
('John Doe',array['(408)-589-5846','(408)-589-5555']);

insert into contact3(name,phones)
values
('lily Bush','{"(408)-589-5841"}'),
('William Gate','{"(408)-589-5842","(408)-589-58423"}');

-- querying array data
select name,phones
from contact3;

select
name,
phones[1]
from contact3;

-- ENUM
/*in postgresql an enum type is a custom data type that allows you to define
a list of possible values for a column*/
-- for creating enum in pg we have to create enum firstly not like sql where 
-- we directly create enum variable

create type order_status as enum ('Pending','paid','shipped');

create table customers_orders(
customer_name VARCHAR(50),
order_details order_status not null default 'Pending'
);

insert into customers_orders(customer_name,order_details)
values
('yogesh','paid'),
('himansu','paid'),
('yomin','shipped');

select * from customers_orders;

-- XML
/*
 * postgreSQL support built-in xml data type that allows you to store 
 * XML documents directly within the database.
 * 
 * The xml data type offers the following benefits:
 * 
 * Type Safety: PostgreSQL can validate when inserting/updating data ensuring
 * xml data conforms to xml standards.
 * 
 * Built-in XML functions and operators: PostgreSQL supports many XML functions
 * and operators to manipulate XML data effectively.
 * */

create table xml_orders(
id int generated always as identity primary key,
data xml
);

insert into xml_orders (data) values (
'<order>
<customer>Yogesh</customer>
<items>
<item qty="2"> Pen </item>
<item qty="1"> Book</item>
</items>
</order>
'
);

select * from xml_orders;

select (xpath('/order/customer/text()',data))[1]:: text as customer
from xml_orders;

-- BYTEA 
/*
 * in postgreSQL, BYTEA is a binary data type that you can use to store binary strings 
 * or byte squences. BYTEA stands for the binary array.
 * 
 * */

create table binary_data(
id int generated always as identity primary key,
data BYTEA
);

insert into binary_data(data)
values ('\x012345');

select * from binary_data;

-- Composite type
-- in postgreSQL, composite types allows you to define custom data types with multiple fields.
create type address_type as(
street text,
city text,
state text,
zip_code integer,
country text
);

create table contacts4(
id int generated always as identity primary key,
name varchar(255) not null,
address address_type
);

insert into contacts4 (name,address)
values
('Yogesh',row('Ekchepa','Phidim','koshi', 27384,'Nepal')
);

select * from contacts4;

-- The PostGreSQL case expression is the same as if/else statement in other programing languages.
-- it allows you to add if - else logic to the query to form a powerful query

select * from sales_data;

select customer_name,customer_email,sum(total_amount) as total,
case
when sum(total_amount)>100 then 'high purchase'
when sum(total_amount)<=100 then 'Low purchase'
end purchase_status
from sales_data
group by customer_name,customer_email
order by customer_name
;

select product_name,coalesce(order_status,'Pending')as order_details
from sales_data;

-- EXPLAIN
/*
 * the explain statement returns the execution plan which PostgreSQL planner generates
 * for given statemet.
 * 
 * 
 * */
explain select * from sales_data;
-- Seq Scan on sales_data  (cost=0.00..112.00 rows=2500 width=233)

-- Generate series
/*
 * the generate_series() allows you to generate a series of number or timestamps.
 *  generate_series (start,stop[,step])*/
select generate_series(1,5);

SELECT generate_series(1,10,2);

-- Random()
/*
 * PostgreSQL provides the random() function that returns a random number
 * between 0 and 1
 * */
select random();

SELECT random(1,100)
FROM generate_series(1,5);

/*
 * 
 * */








