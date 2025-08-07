create database CompanyEmp;
drop database CompanyEmp;
use CompanyEmp;
create table Employee(
EMPLOYEE_ID int,
FIRST_NAME varchar(20),
LAST_NAME varchar(20),
SALARY int,
JOINNING_DATE varchar(15),
DEPARTMENT varchar(50),
primary key (EMPLOYEE_ID)
);
insert into Employee(EMPLOYEE_ID,FIRST_NAME,LAST_NAME,SALARY,JOINNING_DATE,DEPARTMENT) value(
1,"Venkatesh","S",100000,"08/28/2015","Banking"),(
2,"Ragavi","P",75000,"08/28/2015","Business"),(
3,"Gopinath","C",50000,"03/02/2016","Pharma"),(
4,"Dinesh","G",50000,"03/02/2016","Insurance"),(
5,"Saibubu","E",40000,"07/08/2017","Software"),(
6,"Hasan","S",29000,"07/08/2017","Manufacturing"),(
7,"Divya","P",33000,"07/08/2017","Healthcare"),(
8,"Aravidan","R",40000,"07/08/2017","Healthcare"),(
9,"Sathish","MD",45000,"03/02/2016","Automobile"),(
10,"Prasanth","PKP",34000,"03/02/2016","Insurance"),(
11,"Vijay","R",25684,"03/02/2016","Business"),(
12,"Sivakumar","k",54789,"03/02/2016","Software");
select*from Employee;
use CompanyEmp;
create table Incentives(
EMPLOYEE_REF_ID int,
INCENTIVE_DATE varchar(30),
INCENTIVE_AMOUNT int,
foreign key(EMPLOYEE_REF_ID)references Employee (EMPLOYEE_ID)
);
insert into Incentives(EMPLOYEE_REF_ID,INCENTIVE_DATE,INCENTIVE_AMOUNT) value(
1,"01-feb-16",5000),(
2,"01-feb-16",3000),(
3,"01-feb-17",4000),(
1,"01-jan-17",4500),(
2,"02-jan-17",3500);

-- Get all employee details from the employee table
select*from Employee ;
-- Get First_name,last_name from employee table
select FIRST_NAME,LAST_NAME from Employee;
-- Get First_name from employee table using alias name"Employee"
select FIRST_NAME as Employee from Employee Name;
-- Get First_name from employee table in upper case
select upper(FIRST_NAME) from Employee;
-- Get First_name from employee table in lower case
select lower(FIRST_NAME) from Employee;
-- Get unique DEPERATMENT from employee table
select distinct DEPARTMENT from Employee;
-- select first 3 character of first_name from Employee
select substr(FIRST_NAME,1,3) from Employee;
-- Get  position of 'a' in name 'ragavi' from employee table
  select position("a"in FIRST_NAME) from Employee where EMPLOYEE_ID=2;
  -- Get First_name from employee table after removing while sapces from right side
  select rtrim(FIRST_NAME) from Employee;
-- Get First_name from employee table after removing while sapces from left side
  select ltrim(FIRST_NAME) from Employee;
-- Get length of FIRST_NAME from employee table
select length(FIRST_NAME) from Employee;
-- Get First_Name from employee table after replacing 'a' with '$'
select Replace(FIRST_NAME,"a","$") from Employee;
-- Get First_Name and Last_Name as single column from employee table separated by a'_'
select concat(FIRST_NAME,"_",LAST_NAME) from Employee
-- Get FIRST_NAME ,Joining year, Joining Month and Joining Date from employee table
select concat(FIRST_NAME," ",JOINNING_DATE) from Employee;

-- Get all employee details from the employee table order by First_Name Ascending
select *from Employee order by FIRST_NAME;
-- Get all employee details from the employee table order by First_Name Descending
select *from Employee order by FIRST_NAME desc;
-- Get all employee details from the employee table order by First_Name Ascending and Salary
select*from Employee order by FIRST_NAME,SALARY desc;
-- Get employee details from employee table whose employee name is" Dinesh"
select*from  Employee where FIRST_NAME like "Dinesh";
-- Get employee details from employee table whose employee name are " Dinesh" and " Roy"
select*from  Employee where FIRST_NAME like "ragavi";
-- Get employee details from employee table whose employee name are not " Dinesh" and" Roy"
select*from  Employee where FIRST_NAME not in ("Dinesh","ragavi");
-- Get employee details from employee table whose first name starts with 's'
select* from Employee where FIRST_NAME like "s%";
-- Get employee details from employee table whose first name contains 'u'
select* from Employee where FIRST_NAME like "v%";
-- Get employee details from employee table whose first name ends with 'n' and name contains 4 letters
select*from Employee where substr(FIRST_NAME, "%___")
-- Get employee details from employee table who' s Salary greater than 60000
select*from Employee where SALARY>60000;
-- Get employee details from employee table who' s Salary less than 80000
select*from Employee where SALARY<80000;
-- Get employee details from employee table who' s Salary between 50000 and 80000
select*from Employee where SALARY between 50000 and 80000;
-- Get employee details from employee table whose name is venkatesh and ragavi
select*from Employee where FIRST_NAME in ("Venkatesh","ragavi");
-- Get names of employees from employee table who has '%' in Last_Name. Tip : Escape character for special characters in a que
select*from Employee where LAST_NAME like"%\%%"escape;
-- Get department,total salary with respect to a department from employee table
select DEPARTMENT, SUM(SALARY) AS TOTAL_SALARY
FROM Employee
GROUP BY DEPARTMENT;
-- Get department,total salary with respect to a department from employee table order by total salary descending
SELECT DEPARTMENT, SUM(SALARY) AS TOTAL_SALARY
FROM Employee GROUP BY DEPARTMENT ORDER BY TOTAL_SALARY DESC;
-- Get department wise average salary from employee table order by salary ascending
select DEPARTMENT, avg(SALARY) as TOTAL_SALARY from Employee group by DEPARTMENT order by TOTAL_SALARY asc;
-- Get department wise maximum salary from employee table order by salary ascending
select DEPARTMENT, max(SALARY) as TOTAL_SALARY from Employee group by DEPARTMENT order by TOTAL_SALARY asc;
-- Get department wise minimum salary from employee table order by salary ascending
select DEPARTMENT, min(SALARY) as TOTAL_SALARY from Employee group by DEPARTMENT order by TOTAL_SALARY asc;
-- Select no of employees joined with respect to year and month from employee table
select JOINNING_DATE ,count(FIRST_NAME) from Employee  group by JOINNING_DATE
-- Select department,total salary with respect to a department from employee table where total salary greater than 800000 Total_Salary descending
select DEPARTMENT,sum(SALARY) 


