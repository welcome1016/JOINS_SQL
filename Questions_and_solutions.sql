--Exercise 1 – INNER JOIN (Basic)
--Write a query to show every employee’s full name and their department name. Only include employees who have a department.
			--first let 
		select *from departments
		select * from Employee_Details
		select * from Project_info
		----------------------------------------------------------
		SELECT First_name, last_name,department_name
				from employee_Details as employee_table
			inner join departments as dept_info 
			on try_cast(employee_table.department_id as bigint) = dept_info.department_id 

			------------------
			--Exercise 2 – INNER JOIN with filter 
--Show the first_name, last_name and salary of all employees who work in the “Engineering” 
--department.
				SELECT names_employee.First_Name, names_employee.Last_Name,names_employee.salary, eng_depart.department_name
					from Employee_Details as names_employee
					inner join Departments as Eng_depart
					
					on try_cast(names_employee.department_id as bigint) = Eng_depart.department_id
					where Eng_depart.department_name = 'engineering'
					
					--Exercise 3 – LEFT JOIN 
--List ALL employees (even those without a department) and their department name. Show “No 
--Department” for employees who don’t belong to any department.
	
	SELECT employee_id,First_name, Last_name,department_name
			from Employee_Details as all_employee
			left join Departments as employee_depart
			on try_cast(all_employee.department_id as bigint)  = employee_depart.department_id
			where all_employee.department_id is not null and employee_depart.department_name = 'no department'
											
											--I need to fix this join 
												
									
			
			
			);