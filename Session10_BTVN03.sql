create table Departments (
	Dept_ID int primary key,
	Dept_Name varchar(100)
);

create table Patients (
    Patient_ID int primary key,
    Patient_Name varchar(100)
);

create table Invoices (
	Invoice_ID int primary key,
	Patient_ID int,
	Dept_ID int,
	Amount decimal(10, 2)
);

insert into Departments
values
	(1, 'Nội'),
    (2, 'Ngoại');

insert into Patients
values 
	(1, 'An'),
	(2, 'Bình'),
	(3, 'Cường');

insert into Invoices
values
	(101, 1, 1, 500.00),
    (102, 2, 1, 300.00),
    (103, 3, 2, 1000.00);

create view Department_Revenue_View as
select 
    d.Dept_Name as Department_Name,
    count(distinct p.Patient_ID) as Total_Patients,
    sum(i.Amount) as Total_Revenue
from Departments d
join Invoices i on d.Dept_ID = i.Dept_ID
join Patients p on i.Patient_ID = p.Patient_ID
group by d.Dept_ID, d.Dept_Name;

select * from Department_Revenue_View;

update Department_Revenue_View
set Total_Revenue = 9999
where Department_Name = 'Nội';