1. Create a table called locations with columns: loc_id (Primary Key), city (VARCHAR 50), state (VARCHAR 50)
   create table locations(loc_id int primary key, city varchar(50), state varchar(50));
2. Add a column pincode (INT) to locations table.
   alter table locations add pincode int;
3. Modify column city size to VARCHAR(100).
   alter table locations modify city varchar(100);
4. Drop column state from locations table.
   alter table locations drop column state;
5. Insert 5 records into employees table with different salaries and departments.
   insert into employees values(1, 'ravi', 30000, 1), (2, 'sita', 45000, 2), (3, 'kiran', 25000, 3), (4, 'anu', 60000, 3), (5, 'maya', 70000, 2);
6. Increase salary by 15% for employees working in department 3.
   update employees set salary = salary * 1.15 where dept_id = 3;
7. Delete employees who are not assigned to any department
   delete from employees where dept_id is null;
8. Display employees whose salary is between 25000 and 60000.
   select * from employees where salary between 25000 and 60000;
9. Display employees whose name ends with 'a'.
   select * from employees where name like '%a';
10. Display top 3 highest paid employees.
    select * from employees order by salary desc limit 3;
11. Find the highest salary in each department.
    select dept_id, max(salary) from employees group by dept_id;
12. Find the lowest salary in each department.
    select dept_id, min(salary) from employees group by dept_id;
13. Count how many employees are there in each department.
    select dept_id, count(*) from employees group by dept_id;
14. Display departments where total salary is greater than 1,00,000.
    select dept_id, sum(salary) from employees group by dept_id having sum(salary) > 100000;
15. Find departments where average salary is less than 40,000.
    select dept_id, avg(salary) from employees group by dept_id having avg(salary) < 40000;
16. Display departments having exactly 2 employees.
    select dept_id from employees group by dept_id having count(*) = 2;
17. Display departments where max salary is greater than 50,000.
    select dept_id from employees group by dept_id having max(salary) > 50000;
18. Display employee name and department location (use 3 tables: employees, departments, locations).
    select e.name, l.city from employees e join departments d on e.dept_id = d.dept_id join locations l on d.loc_id = l.loc_id;
19. Display all employees along with department names, even if department is missing.
    select e.name, d.dept_name from employees e left join departments d on e.dept_id = d.dept_id;
20. Display only those employees who belong to departments that exist.
    select e.name, d.dept_name from employees e inner join departments d on e.dept_id = d.dept_id;
21. Display departments that do not have any employees.
    select d.dept_name from departments d left join employees e on d.dept_id = e.dept_id where e.dept_id is null;
22. Display employees who belong to same department (self join concept).
    select e1.name, e2.name, e1.dept_id from employees e1 join employees e2 on e1.dept_id = e2.dept_id and e1.emp_id <> e2.emp_id;
23. Display employees earning less than average salary.
    select * from employees where salary < (select avg(salary) from employees);
24. Display employees working in the department with lowest average salary.
    select * from employees where dept_id = (select dept_id from employee group by dept_id order by avg(salary) limit 1);
25. Display employees whose salary is equal to second highest salary.
    select * from employee where salary = (select distinct salary from employees order by salary desc limit 1 offset 1);
26. Display departments where at least one employee earns more than 60,000.
    select distinct dept_id from employees where salary > 60000;
