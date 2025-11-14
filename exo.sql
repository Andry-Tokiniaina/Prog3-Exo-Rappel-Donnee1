SELECT id, first_name, last_name FROM Employee
 WHERE id_team IS NULL;

SELECT id, first_name, last_name FROM Employee
left JOIN Leave on Employee.id = Leave.id_employee
WHERE Leave.id IS NULL;

SELECT id, start_day, end_date, Employee.first_name,
Employee.last_name, Team.name FROM Leave
INNER JOIN Employee on Employee.id = Leave.id_employee
INNER JOIN Team on Team.id = Employee.team_id;

.......

SELECT count(*) FROM Leave
INNER JOIN Employee
on Employee.id = Leave.id_employee
WHERE CURRENT_DATE BETWEEN Leave.start_day AND Leave.end_date;

SELECT id, first_name, last_name, Team.name FROM Employee
INNER JOIN Team on Team.id = Employee.id_team
INNER JOIN Leave on Employee.id = Leave.id_employee
WHERE CURRENT_DATE BETWEEN Leave.start_day AND Leave.end_date;