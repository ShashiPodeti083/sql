use shashi;
go
create table employees(empId int primary key, ename varchar(50), manId int foreign key(manId) references employees(empId));
go
insert into employees(empId,ename,manId) values (1,'Shashi',null),(2,'Vardhan',1),(3,'Ben',1),(4,'kevin',2),(5,'max',2),(6,'gwen',3);
go
select * from employees;

DECLARE @input_empid INT = 4;

WITH EmpHierarchy AS (
    SELECT 
        empid,
        ename,
        manid,
        1 AS heirarchylevel
    FROM employees
    WHERE empid = @input_empid

    UNION ALL
    SELECT 
        e.empid,
        e.ename,
        e.manid,
        eh.heirarchylevel + 1
    FROM employees e
    INNER JOIN EmpHierarchy eh ON e.empid = eh.manid
)
SELECT 
    eh.empid,
    eh.ename,
    m.ename AS managername,
    eh.heirarchylevel
FROM EmpHierarchy eh
LEFT JOIN employees m ON eh.manid = m.empid
ORDER BY eh.heirarchylevel; 
