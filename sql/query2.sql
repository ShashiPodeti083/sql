use shashi;
go
create table studentAges(sname nvarchar(50),dob date);
go
insert into studentAges(sname,dob) values ('shashi','08-01-2004'),('vardhan','08-01-2003');
go
create procedure ageCalc
    @dob date
as 
begin
    select 
        datediff(year,@dob,getdate()) 
        -case
           when month(@dob)>month(getdate())
               or month(@dob)=month(getdate()) and day(@dob)> day(getdate())
           then 1
          else 0
        end as age; 
end
go
exec ageCalc '2004-01-04';
go
exec ageCalc '2004-10-25';
go
drop procedure agecalc;

