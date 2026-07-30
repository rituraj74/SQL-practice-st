create database practise

use practise

CREATE TABLE LOCATION(
Location_id INT PRIMARY KEY,
City VARCHAR(15)
);

INSERT  INTO LOCATION (Location_id,City)
VALUES
(122, 'New York'),
(123, 'Dallas'),
(124, 'Chicago'),
(125, 'Boston');

select * from LOCATION

select * from DEPARTMENT



create table DEPARTMENT(
Department_id INT Primary key,
Name varchar(15) ,
Location_id  INT,
foreign key(Location_id) REFERENCES LOCATION(Location_id)
);


INSERT INTO DEPARTMENT (Department_id,Name, Location_id)
VALUES
(10, 'Accounting', 122),
(20, 'Sales' , 124),
(30, 'Research' ,123),
(40, 'Opeartion' ,125)

select * from DEPARTMENT;

 CREATE TABLE JOB(
 Job_id INT Primary key,
 Designation VARCHAR(15)
 );

 INSERT INTO JOB (Job_id, Designation)
 VALUES
 (667, 'Clerk'),
 (668, 'Staff'),
 (669, 'Analyst'),
 (670, 'Sales Person'),
 (671, 'Manager'),
 (672, 'President');

 select * from JOB;

 CREATE TABLE EMPLOYEE (
    Employee_id INT PRIMARY KEY,
    Last_Name VARCHAR(20),
    First_Name VARCHAR(20),
    Middle_Name CHAR(1),              -- For the single-letter middle initial (Q, J, K, etc.)
    Job_id INT,
    Hire_Date DATE,
    Salary INT,
    Comm INT NULL,
    Department_id INT,
    FOREIGN KEY (Job_id) REFERENCES JOB(Job_id),
    FOREIGN KEY (Department_id) REFERENCES DEPARTMENT(Department_id)
);



 INSERT INTO EMPLOYEE (Employee_id, Last_Name, First_Name, Middle_Name, Job_id, Hire_Date, Salary, Comm, Department_id)
VALUES
(7369, 'Smith', 'John', 'Q', 667, '1984-12-17', 800, NULL, 20),
(7349, 'Allen', 'Kevin', 'J', 670, '1985-02-20', 1600, 300, 30),
(755, 'Doyle', 'Jean', 'K', 671, '1985-04-04', 2850, NULL, 30),
(756, 'Dennis', 'Lynn', 'S', 671, '1985-05-15', 2750, NULL, 30),
(757, 'Baker', 'Leslie', 'D', 671, '1985-06-10', 2200, NULL, 40),
(7521, 'Wark', 'Cynthia', 'D', 670, '1985-02-22', 1250, 50, 30);

 SELECT * FROM EMPLOYEE;

 -------------------------------------------------------------SIMPLE QUERIES--------------------------------------
 select * from LOCATION;
 select * from DEPARTMENT;
 select * from JOB;
  SELECT * FROM EMPLOYEE;

 SELECT First_Name, Last_name, Salary,Comm FROM EMPLOYEE;
 SELECT 
 e.department_id As "ID of the Employee",
 e.employee_id As "Name of the Employee",
 e.last_Name AS "Dep_id"
 FROM EMPLOYEE e;

 SELECT 
    First_Name AS "Name of the Employee",
    (salary * 12) AS "Annual Salary"
FROM 
    EMPLOYEE;

-----------------------------------------------------------WHERE Condition:----------------------
--List the details about "Smith".--
 SELECT * FROM EMPLOYEE WHERE Last_Name = 'Smith';

 --List out the employees who are working in department 20.--
SELECT * FROM EMPLOYEE WHERE Department_id = '20';
--List out the employees who are earning salaries between 3000 and4500-
SELECT * FROM EMPLOYEE WHERE Salary BETWEEN 3000 AND 4500; 
--List out the employees who are working in department 10 or 20.--
 SELECT * FROM EMPLOYEE WHERE Department_id  in (10,20)
 --Find out the employees who are not working in department 10 or 30.--
 SELECT * FROM EMPLOYEE WHERE Department_id NOT IN (10,30)

 --List out the employees whose name starts with 'S'.--
 SELECT * FROM EMPLOYEE WHERE Last_Name LIKE 'S%'
 --List out the employees whose name starts with 'S' and ends with 'H'.--
 SELECT * FROM EMPLOYEE WHERE Last_Name LIKE 'S%H'
 --List out the employees whose name length is 4 and start with 'S'--
 SELECT * FROM EMPLOYEE WHERE Last_Name  like 'S____'
 --List out employees who are working in department 10 and draw salaries more
--than 3500.--
SELECT * FROM EMPLOYEE WHERE Department_id = '10' And salary >3500;

--List out the employees who are not receiving commission.--
SELECT * FROM EMPLOYEE WHERE Comm IS NULL;


----------------------------------------------------ORDER BY Clause--------------------------------------------------------
--List out the Employee ID and Last Name in ascending order basedontheEmployee ID.--
SELECT Employee_id, Last_Name  FROM EMPLOYEE ORDER BY Employee_id ASC
--List out the Employee ID and Name in descending order based onsalary.--
SELECT Employee_id, Last_Name,salary  FROM EMPLOYEE ORDER BY salary DESC
--List out the employee details according to their Last Name in ascending-order.
SELECT * FROM EMPLOYEE ORDER BY Last_name asc
--List out the employee details according to their Last Name in ascendingorder and then Department ID in descending order.--
SELECT * 
FROM EMPLOYEE
ORDER BY Last_Name ASC, Department_ID DESC;


-----------------------------------------------------------GROUP BY and HAVING Clause:-----------------------------------------------------------

--How many employees are in different departments in theorganization?--
SELECT Department_ID, COUNT(*) AS Number_of_Employees
FROM EMPLOYEE
GROUP BY Department_ID
HAVING COUNT(*) > 1;
---List out the department wise maximum salary, minimumsalary andaverage salary of the employees.--
SELECT 
    Department_ID,
    MAX(Salary) AS Maximum_Salary,
    MIN(Salary) AS Minimum_Salary,
    AVG(Salary) AS Average_Salary
FROM EMPLOYEE
GROUP BY Department_ID;
--List out the job wise maximum salary, minimum salary and averagesalary of the employees.---
SELECT
  Job_id,
    max(Salary) as maximum_salary,
    min(salary) as minimum_salary,
	avg(salary) as average_salary
FROM EMPLOYEE
	GROUP BY Job_id;
---List out the number of employees who joined each month in ascendingorder.--
SELECT
  DATENAME(MONTH, Hire_Date) AS Month_Name,
  COUNT(*) AS Number_of_Employees
FROM EMPLOYEE
GROUP BY DATENAME(MONTH, Hire_Date), MONTH(Hire_Date)
ORDER BY MONTH(Hire_Date);
---List out the number of employees for each month and year in ascending order based on the year and month.--
SELECT
    YEAR(Hire_Date) AS Year,
    DATENAME(MONTH, Hire_Date) AS Month_Name,
    COUNT(*) AS Number_of_Employees
FROM EMPLOYEE
GROUP BY YEAR(Hire_Date), DATENAME(MONTH, Hire_Date), MONTH(Hire_Date)
ORDER BY YEAR(Hire_Date), MONTH(Hire_Date);

---List out the Department ID having at least four employees.--
select Department_id,
COUNT(*) AS TOTAL_EMPLOYEE
FROM EMPLOYEE 
GROUP BY Department_id
HAVING COUNT(*) = 4;
--How many employees joined in the month of January?--
 SELECT 
    DATENAME(MONTH, Hire_Date) AS Month_Name,
    COUNT(*) AS Number_of_Employees
FROM EMPLOYEE
GROUP BY DATENAME(MONTH, Hire_Date), MONTH(Hire_Date)
HAVING MONTH(Hire_Date) = 2;
--How many employees joined in the month of January orSeptember?
SELECT 
    DATENAME(MONTH, Hire_Date) AS Month_Name,
    COUNT(*) AS Number_of_Employees
FROM EMPLOYEE
GROUP BY DATENAME(MONTH, Hire_Date), MONTH(Hire_Date)
HAVING MONTH(Hire_Date) IN (1, 12)
ORDER BY MONTH(Hire_Date);

----How many employees joined in 1985?
SELECT
   YEAR(Hire_Date) AS Year,
   COUNT(*) AS TOTAL
  FROM EMPLOYEE 
  GROUP BY YEAR(Hire_Date) 
  HAVING YEAR(Hire_date) = 1985;
 
 --How many employees joined each month in 1985?
 SELECT 
 YEAR(Hire_date) as year,
 DATENAME(MONTH, Hire_date) as month,
 count(*) as number_of_employee
 FROM EMPLOYEE
 GROUP BY DATENAME(MONTH, Hire_date) ,MONTH(Hire_date), YEAR(Hire_date)
 HAVING YEAR(Hire_date) =1985

 ---How many employees joined in March 1985?
 SELECT 
    YEAR(Hire_Date) AS Year,
    DATENAME(MONTH, Hire_Date) AS Month_Name,
    COUNT(*) AS Number_of_Employees
FROM EMPLOYEE
GROUP BY YEAR(Hire_Date), DATENAME(MONTH, Hire_Date), MONTH(Hire_Date)
HAVING YEAR(Hire_Date) = 1985 AND MONTH(Hire_Date) = 3;

--Which is the Department ID having greater than or equal to 3 employees joining in April 1985?

SELECT Department_Id,
       COUNT(*) AS Employee_Count
FROM Employee
WHERE Hire_Date BETWEEN '01-APR-1985' AND '30-APR-1985'
GROUP BY Department_Id
HAVING COUNT(*) >= 3;
-------------OR-----
SELECT Department_Id,
       COUNT(*) AS Employee_Count
FROM EMPLOYEE
WHERE YEAR(Hire_Date) = 1985
  AND MONTH(Hire_Date) = 4
GROUP BY Department_Id
HAVING COUNT(*) >= 3;

---------- too se table-----
select * from LOCATION;
 select * from DEPARTMENT;
 select * from JOB;
  SELECT * FROM EMPLOYEE;


------------------------------------------------------------Joins:-----------------------------------------------------------------------
------------List out employees with their department names----

SELECT e.Employee_Id,
       e.First_Name,
       e.Last_Name,
       d.Department_id
	  
FROM Employee e
JOIN Department d
  ON e.Department_Id = d.Department_Id;

-----------Display employees with their designations---
SELECT 
    e.Employee_Id,
    e.First_Name,
    e.Last_Name,
    j.Designation AS Job_Title
FROM Employee e
JOIN Job j
  ON e.Job_Id = j.Job_Id;

---------------Display the employees with their department names and regional groups--
SELECT 
     e.Employee_Id,
	 e.First_Name,
	 e.Last_Name,
	 l.City  as regional_area,
	 d.Name as Department_name
	 From EMPLOYEE e 
	 join  DEPARTMENT d 
	 on  e.Department_Id = d.Department_Id
	 join LOCATION l
	 on  d.Location_id  = l.Location_id;

------------------How many employees are working in different departments? Displaywithdepartment names--
SELECT 
    d.Name AS Department_Name,
    COUNT(e.Employee_Id) AS Number_of_Employees
FROM Department d
LEFT JOIN Employee e
  ON d.Department_Id = e.Department_Id
GROUP BY d.Name;

----------------------------How many employees are working in the sales department?
SELECT  
      d.name as department_name,
   COUNT(e.Employee_Id) AS TOTAL_EMPLOYEE
    from Department d
	join EMPLOYEE e
	on d.Department_id = e.Department_id 
	where d.name = 'Sales'
	GROUP BY d.Name;

-------Which is the department having greater than or equal to 5
--employees? Display the department names in ascending order.

SELECT 
    d.Name AS Department_Name,
    COUNT(e.Employee_Id) AS Total_Employees
FROM Department d
JOIN Employee e
  ON d.Department_Id = e.Department_Id
GROUP BY d.Name
HAVING COUNT(e.Employee_Id) >= 2
ORDER BY d.Name ASC;

----------How many jobs are there in the organization? Display with designations.
SELECT 
    count(e.Employee_id) as total_employee ,
	j.Designation 
	
	 from EMPLOYEE e 
	 RIGHT JOIN  JOB j
	 on e.Job_id = j.Job_id
	 group by j.Designation

--------How many employees are working in "New York"?
select 
    count(e.Employee_Id) AS  total_employee,
	l.City
	from EMPLOYEE e 
	 full outer join DEPARTMENT d
	 ON e.Department_id = d.Department_id
	 join LOCATION l
	 on d.location_id  = l.location_id
	  where l.city = 'New York'
	 group by l.city 
	
--------------Display the employee details with salary grades. Use conditional statement to create a grade column.
SELECT 
    e.Employee_Id,
    e.First_Name,
    e.Last_Name,
    e.Salary,
    CASE
        WHEN e.Salary < 1000 THEN 'Grade A'
        WHEN e.Salary BETWEEN 1000 AND 2000 THEN 'Grade B'
        WHEN e.Salary BETWEEN 2001 AND 3000 THEN 'Grade C'
        WHEN e.Salary BETWEEN 3001 AND 4000 THEN 'Grade D'
        ELSE 'Grade E'
    END AS Salary_Grade
FROM Employee e;

-------------List out the number of employees grade wise. Use conditional statementtocreate a grade column.
SELECT 
    CASE
        WHEN e.Salary < 1000 THEN 'Grade A'
        WHEN e.Salary BETWEEN 1000 AND 2000 THEN 'Grade B'
        WHEN e.Salary BETWEEN 2001 AND 3000 THEN 'Grade C'
        WHEN e.Salary BETWEEN 3001 AND 4000 THEN 'Grade D'
        ELSE 'Grade E'
    END AS Salary_Grade,
    COUNT(e.Employee_Id) AS Number_of_Employees
FROM Employee e
GROUP BY 
    CASE
        WHEN e.Salary < 1000 THEN 'Grade A'
        WHEN e.Salary BETWEEN 1000 AND 2000 THEN 'Grade B'
        WHEN e.Salary BETWEEN 2001 AND 3000 THEN 'Grade C'
        WHEN e.Salary BETWEEN 3001 AND 4000 THEN 'Grade D'
        ELSE 'Grade E'
    END
ORDER BY Salary_Grade;

----Display the employee salary grades and the number of employees between 2000 to 5000 range of salary
SELECT 
    CASE
        WHEN Salary < 1000 THEN 'Grade A'
        WHEN Salary BETWEEN 1000 AND 2000 THEN 'Grade B'
        WHEN Salary BETWEEN 2001 AND 3000 THEN 'Grade C'
        WHEN Salary BETWEEN 3001 AND 4000 THEN 'Grade D'
        ELSE 'Grade E'
    END AS Salary_Grade,
    COUNT(Employee_Id) AS Number_of_Employees
FROM Employee
WHERE Salary BETWEEN 2000 AND 5000
GROUP BY 
    CASE
        WHEN Salary < 1000 THEN 'Grade A'
        WHEN Salary BETWEEN 1000 AND 2000 THEN 'Grade B'
        WHEN Salary BETWEEN 2001 AND 3000 THEN 'Grade C'
        WHEN Salary BETWEEN 3001 AND 4000 THEN 'Grade D'
        ELSE 'Grade E'
    END
ORDER BY Salary_Grade;

-----Display all employees in sales or operation departments.
SELECT 
    d.Name AS Department_Name,
    COUNT(e.Employee_Id) AS Total_Employees
FROM Employee e
JOIN Department d
  ON e.Department_Id = d.Department_Id
WHERE d.Name IN ('Sales', 'Operations')
GROUP BY d.Name;

----------------------------------------------SET Operators:----------------------------------------------------------------
------------List out the distinct jobs in sales and accounting departments.
-- Jobs in Sales department
SELECT j.Designation
FROM Employee e
JOIN Department d
  ON e.Department_Id = d.Department_Id
JOIN Job j
  ON e.Job_Id = j.Job_Id
WHERE d.Name = 'Sales'

UNION

-- Jobs in Accounting department
SELECT j.Designation
FROM Employee e
JOIN Department d
  ON e.Department_Id = d.Department_Id
JOIN Job j
  ON e.Job_Id = j.Job_Id
WHERE d.Name = 'Accounting';


--------------List out all the jobs in sales and accounting departments.
-- Jobs in Sales department
SELECT j.Designation
FROM Employee e
JOIN Department d
  ON e.Department_Id = d.Department_Id
JOIN Job j
  ON e.Job_Id = j.Job_Id
WHERE d.Name = 'Sales'

UNION ALL

-- Jobs in Accounting department
SELECT j.Designation
FROM Employee e
JOIN Department d
  ON e.Department_Id = d.Department_Id
JOIN Job j
  ON e.Job_Id = j.Job_Id
WHERE d.Name = 'Accounting';

-------------List out the common jobs in research and accounting departments in ascending order
-- Jobs in Research department
SELECT j.Designation
FROM Employee e
JOIN Department d
  ON e.Department_Id = d.Department_Id
JOIN Job j
  ON e.Job_Id = j.Job_Id
WHERE d.Name = 'Research'

INTERSECT

-- Jobs in Accounting department
SELECT j.Designation
FROM Employee e
JOIN Department d
  ON e.Department_Id = d.Department_Id
JOIN Job j
  ON e.Job_Id = j.Job_Id
WHERE d.Name = 'Accounting'
ORDER BY j.Designation;

---------- too se table-----
select * from LOCATION;
 select * from DEPARTMENT;
 select * from JOB;
  SELECT * FROM EMPLOYEE;

-------------------------------------------Subqueries:--------------------------------------------------
------Display the employees list who got the maximum salary.
SELECT *
FROM Employee
WHERE Salary = (SELECT MAX(Salary) FROM Employee);

-----Display the employees who are working in the sales department
SELECT *
FROM Employee
WHERE Department_Id = (
    SELECT Department_Id
    FROM Department
    WHERE Name = 'Sales'
);

----Display the employees who are working as 'Clerk'
SELECT * FROM EMPLOYEE
WHERE Job_id = ( SELECT Job_id from JOB 
where Designation = 'Clerk');

------Display the list of employees who are living in "New York"
SELECT *
FROM Employee
WHERE Department_Id IN (
    SELECT Department_Id
    FROM Department
    WHERE Location_Id = (
        SELECT Location_Id
        FROM Location
        WHERE City = 'New York'
    )
);

---Find out the number of employees working in the sales department.
SELECT count(Employee_id) as total_emp FROM EMPLOYEE
 WHERE  Department_id = ( SELECT Department_id  FROM DEPARTMENT 
      WHERE Name = 'Sales')

----Update the salaries of employees who are working as clerks on thebasisof 10%.
UPDATE EMPLOYEE
SET Salary = Salary + (Salary * 0.10)
WHERE Job_Id = (
      SELECT Job_Id
      FROM JOB
      WHERE Designation = 'Clerk'
);

----- Delete the employees who are working in the accounting department.
DELETE FROM EMPLOYEE
WHERE Department_Id = (
      SELECT Department_Id
      FROM DEPARTMENT
      WHERE Name = 'Accounting'
);

---Display the second highest salary drawing employee details.
SELECT *
FROM EMPLOYEE
WHERE Salary = (
      SELECT MAX(Salary)
      FROM EMPLOYEE
      WHERE Salary < (
            SELECT MAX(Salary)
            FROM EMPLOYEE
      )
);



select * from EMPLOYEE
      
select Job_id from EMPLOYEE
group by Job_id


select Job_id, Salary, DENSE_RANK() over (partition by job_id order by Salary DESC ) from EMPLOYEE

SELECT Employee_ID,
       Job_id,
       Salary,
       DENSE_RANK() OVER (
           PARTITION BY Job_id
           ORDER BY Salary DESC
       ) AS salary_rank
FROM EMPLOYEE;






	 
