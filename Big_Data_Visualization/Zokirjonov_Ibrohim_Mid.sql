use classicmodel;

select * from customers;
select * from employes;
select * from offices;
select * from orderdetails;
select * from orders;
select * from payments;
select * from productlines;
select * from products;


--  1.misol
select customerName, city, creditLimit from customers where country = 'USA' && creditLimit > 100000 order by creditLimit desc;

-- 2.misol
select country, count(customerNumber) as customerNum from customers group by country order by customerNum desc;

-- 3.misol
select productLine, count(productName) as productCount, round(avg(buyPrice), 2) as ortachaTanarx from products group by productLine having productCount > 10 order by productCount desc;

-- 4.misol
select 
	( case 
		when quantityInStock <= 1000 then 'Kam'
		when quantityInStock >= 1000 and quantityInStock <= 5000 then 'Ortacha'
		when quantityInStock > 5000 then 'Kop'
    else 'Kop' end ) as QuantityStockStatus,
    count(*) as productCount
    from products group by QuantityStockStatus;
    

-- 5. misol
select if (MSRP >= buyPrice * 2, 'Yuqori', 'Oddiy') as tannarx, count(*) as productCount from products group by tannarx;

-- 6.misol
select customerName, country, sum(amount) as totalAmount 
from customers as c join payments as p on c.customerNumber = p.customerNumber 
group by customerName, country 
order by totalAmount desc 
limit 5;

-- 7.misol
select productName, sum(quantityInStock * priceEach) as daromad from orders as o 
join orderdetails as od on o.orderNumber = od.orderNumber 
join products as p on od.productCode = p.productCode 
where status = 'Shipped' 
group by productName;

-- 8. misol
select c.customerName, o.orderNumber from customers as c 
left join orders as o on c.customerNumber = o.customerNumber 
where o.orderNumber is null;

-- 9 misol

/* ozim ulgurmadim 
select * from customers as c
left join employees as e on c.salesRepEmployeeNumber = e.employeeNumber
left join offices as o on e.officeCode = o.officeCode;
*/

SELECT 
    e.firstName AS xodim_ismi,
    e.lastName AS xodim_familiyasi,
    e.jobTitle AS lavozimi,
    m.firstName AS rahbar_ismi,
    m.lastName AS rahbar_familiyasi
FROM employees AS e
LEFT JOIN employees AS m ON e.reportsTo = m.employeeNumber;


-- 10. misol
/* ozim ulgurmadim - 9 - 10*/
SELECT 
    o.city AS ofis_shahri,
    COUNT(c.customerNumber) AS mijozlar_soni
FROM offices AS o
LEFT JOIN employees AS e ON o.officeCode = e.officeCode
LEFT JOIN customers AS c ON e.employeeNumber = c.salesRepEmployeeNumber
GROUP BY o.city
ORDER BY mijozlar_soni DESC;


