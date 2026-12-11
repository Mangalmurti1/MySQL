-- ********************************* Stored procedures ******************************************
/* MySQL does not natively support PL/SQL, which is Oracle's procedural extension for SQL. 
However, MySQL does have its own procedural language that offers similar functionality, 
called MySQL Stored Procedures and Functions.
Stored Procedures and Functions: You can create reusable SQL code blocks.

-use of delimiter :
Default delimeter of stored procedure is ; (semicolon) means whenever server finds the ; in the block of statement it trats as end of the block.  
We need to use the multiple statements which may have ; So, we can use other delimiter like // etc

- Updating a stored procedure in MySQL involves dropping the existing procedure and then recreating it with the necessary modifications.
 MySQL does not provide a direct ALTER PROCEDURE command
*/ 
use join3tables;
show tables;
select * from employee;
select * from positions;

DELIMITER //

CREATE PROCEDURE getData()
BEGIN

    SELECT * FROM data;

END //

DELIMITER ;

call getData();

DELIMITER //
create procedure mahesh()
select * from employee;
select * from employee where department_id=201;
GO//

DELIMITER ; -- Here i have set delimiter to default value ; (semicolon)


-- To check stored procedures is saved or not 
select * from information_schema.routines where routine_name='Mahesh';

DELIMITER //

CREATE PROCEDURE AddEmployee(IN emp_name VARCHAR(100),IN dept_id INT,OUT total_employees INT)
BEGIN
    -- Insert a new employee record
    INSERT INTO employees (name, department_id) VALUES (emp_name, dept_id);

    -- Update the total number of employees in the department
    UPDATE departments
    SET employee_count = employee_count + 1
    WHERE id = dept_id;

    -- Select the updated total number of employees in the department
    SELECT employee_count INTO total_employees
    FROM departments
    WHERE id = dept_id;
END //

DELIMITER ;
-- To find stored procedure use 
SHOW PROCEDURE STATUS WHERE Db = DATABASE();

select * from information_schema.routines;

********************************** TRIGGERS ******************************************
1. Why do we use Triggers?
Suppose you have an employee table.
Whenever an employee's salary is updated, you want to maintain a record of the old salary and new salary in another table called salary_audit.
You could manually insert audit records every time, but a trigger can do this automatically.

2. Types of Triggers in MySQL
MySQL supports six basic trigger combinations.

BEFORE INSERT	 Before inserting a record
AFTER INSERT	  After inserting a record
BEFORE UPDATE	 Before updating a record
AFTER UPDATE	  After updating a record
BEFORE DELETE	 Before deleting a record
AFTER DELETE	  After deleting a record
 
3. Practical example: 'AFTER INSERT Trigger'
 I have table with name 'data' with below strcture
  name	varchar(30)	YES			
  roll_no	int	YES			
  DOB	date	YES			
  per	float(4,2)	YES			
  city	varchar(20)	YES

 Agenda is , whenever the user insert the record into the 'data' table trigger the event and insert the record in a newly created
 table below after the user perform insert operation on 'data' table.
 
 'lets create new table i.e. data_audit'
  Field,       Type,        Null,  Key,  Default,              Extra
  audit_id,     int,        NO,    PRI,         ,              auto_increment
  roll_no,     int,         YES,      ,         , 
  created_at,   timestamp,  YES,      , CURRENT_TIMESTAMP,     DEFAULT_GENERATED
  action,      varchar(20), YES,      ,                   , 

'Now lets create TRIGGER'

DELIMITER //
create trigger trigger_data after insert on data
for each row
BEGIN

  insert into data_audit(roll_no,action) values(new.roll_no,'insert');
  
END //
DELIMITER ;

 'we use below command to verify created triggers:'
show triggers;

