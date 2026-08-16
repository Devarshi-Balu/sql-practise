-- select TOP 10 * from Person.Person;



-- select TOP 5 AVG(ListPrice) as avg_list_price from Production.Product;


-- SELECT *
-- FROM Sales.SalesOrderHeader;
--
select * from Production.Product;

-- Display products whose ListPrice is not greater than 1000.
select *
    from Production.Product
    where (NOT (ListPrice > 1000));

-- Display products whose name is exactly: Bearing Ball
select * from Production.Product
    where Name = 'Bearing Ball';

-- Display products whose name is exactly: Bike
select * from Production.Product
    where Name = 'Bike';

-- Display products costing more than $1000, showing only: Name, ListPrice from cheapest to expensive
select Name, ListPrice from Production.Product
    where ListPrice > 1000
    ORDER BY ListPrice ASC;

-- Show the 10 most expensive products.
select TOP 10 Name, ListPrice from Production.Product
    ORDER BY ListPrice DESC

-- Show the 10 cheapest products.
select TOP 10 Name, Listprice from Production.Product
    ORDER BY ListPrice ASC;


-- Return every different product Class.
select DISTINCT  class from Production.Product
    where NOT (class = 'NULL');


-- How many different colors exist?
select Count(DISTINCT Color) from Production.Product;

-- Number of different classes in the table
select count(DISTINCT Class) from Production.Product;

-- for every product display UPPER NAME and Lower NAME
select Lower(Name) as l_name, Upper(Name) as u_name
    from Production.Product;

-- Display its name and also the length of the characters in the
select Name, LEN(name) as length
    from Production.Product;

-- Display all the products with length of the name more than twenty characters
select Name, LEN(Name) as length
    from Production.Product
    where LEN(Name) > 20;

-- Assume an 18% tax.
select Name, ListPrice, (1.18*ListPrice) as PriceWithTax
    from Production.Product;

-- Assume an 18% tax.
select Name, ListPrice, ROUND((ListPrice*1.18), 2) as PriceWithTax
    from Production.Product;

-- Assume an 18% tax.
-- first round them to two decimal places then cast to output as two decimals
select Name, ListPrice, CAST(ROUND((ListPrice*1.18), 2) as DECIMAL(10, 2)) as PriceWithTax
    from Production.Product;


-- Find products whose calculated price including 18% tax exceeds $2000.
select ListPrice, (ListPrice * 1.18)
    Production.Product;
