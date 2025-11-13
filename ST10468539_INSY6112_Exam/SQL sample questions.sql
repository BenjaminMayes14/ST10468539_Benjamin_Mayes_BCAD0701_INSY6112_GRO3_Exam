
use classicmodels; 

# question 1 
select * 
from orders 
where shippedDate 
	between '2003-01-01' and '2003-04-01'
and orderDate 
	between '2003-01-01' and '2003-04-01' ; 

# question 2 
create or replace view jan_to_feb_shipping as 
select * 
from orders 
where shippedDate 
	between '2003-01-01' and '2003-04-01'
and orderDate 
	between '2003-01-01' and '2003-04-01' ; 

select shippedDate, status, comments, customerNumber 
from jan_to_feb_shipping 
order by shippedDate desc ; 

# question 3 
select CASE WHEN comments IS NOT NULL THEN 1 ELSE 0 END as comments_made, c.customername
from jan_to_feb_shipping j, customers c
where comments is not null 
order by customername desc ; 
