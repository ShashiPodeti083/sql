create table ErrorTable( 
    id int,
    normal varchar(50),
    error as 1/0
);
insert into ErrorTable(id,normal) values (20,'shashi');
insert into ErrorTable(id,normal) values (21,'vardhan');
select * from ErrorTable;
select id,normal from ErrorTable;
drop table ErrorTable;