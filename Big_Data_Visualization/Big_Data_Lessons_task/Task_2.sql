select * from geo;
select * from people;
select * from products;
select * from sales;
/*
JOINING MULTIPLE TABLES (Awesome Chocolates):
1. Sales, People va Products jadvallaridan har bir sotuv uchun sotuvchi ismini, mahsulot nomini va sotuv summasini (Amount) ko’rsating.
select pe.Salesperson, pr.Product, s.Amount from sales as s 
join people as pe on s.SPID = pe.SPID 
join products as pr on s.PID = pr.PID;

2. Sales, Geo va Products jadvallaridan har bir sotuv uchun davlat nomini, mintaqani (Region) va mahsulot nomini toping.
select g.Geo, g.Region, pr.Product from sales as s 
join products as pr on s.PID = pr.PID
join geo as g on s.GeoID = g.GeoID;

3. Sales, People va Geo jadvallaridan har bir sotuvchi uchun u sotuv qilgan davlatlarni ko’rsating (takrorlanmasdan).
select distinct pe.Salesperson, pe.Location, g.Region from sales as s 
join people as pe on s.SPID = pe.SPID 
join geo as g on s.GeoID = g.GeoID;

4. Sales, Products va People jadvallaridan har bir jamoa (Team) bo’yicha sotilgan mahsulot kategoriyalarini (Category) toping.
select distinct pe.Team, pr.Category from sales as s 
join people as pe on s.SPID = pe.SPID 
join products as pr on s.PID = pr.PID;

5. Sales, Geo jadvallaridan har bir mintaqa (Region) bo’yicha sotilgan qutilar sonini (Boxes) hisoblang.
select g.Region as Region, sum(s.Boxes) as Boxes from sales as s
join geo as g on s.GeoID = g.GeoID
group by Region;
*/






