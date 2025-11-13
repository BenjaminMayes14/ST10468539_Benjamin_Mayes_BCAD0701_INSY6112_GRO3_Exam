
USE classicmodels;

drop view if exists test_view; 

create view test_view as select * from orders; 

drop index test_index on orders; 
create index test_index on orders(orderNumber); 

drop procedure test_procedure;

delimiter $$ 
create procedure test_procedure() 
begin 
	drop table if exists test_table; 
    create table test_table (
		object_id int auto_increment, 
		object_name varchar(50), 
		primary key (object_id) ); 
	insert into test_table (object_id, object_name) 
		values (1, "ben"), (2, "levi"), (3, "shiloh"); 
	select object_name from test_table; 
end$$
delimiter ; 

call test_procedure();