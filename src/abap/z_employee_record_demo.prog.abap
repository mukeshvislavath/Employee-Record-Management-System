
REPORT z_employee_record_demo.

" Define the structure of one employee
TYPES: BEGIN OF ty_employee,
         employee_id   TYPE c LENGTH 4,
         employee_name TYPE string,
         department    TYPE string,
         designation   TYPE string,
         salary        TYPE p LENGTH 8 DECIMALS 2,
         joining_date  TYPE d,
         email         TYPE string,
         status        TYPE c LENGTH 10,
       END OF ty_employee.

" Store multiple employee records
DATA lt_employees TYPE STANDARD TABLE OF ty_employee
                  WITH EMPTY KEY.

" Work area for one employee
DATA ls_employee TYPE ty_employee.

" Add the first employee
ls_employee = VALUE #(
  employee_id   = '1001'
  employee_name = 'Rahul'
  department    = 'IT'
  designation   = 'Developer'
  salary        = '35000.00'
  joining_date  = '20250115'
  email         = 'rahul@example.com'
  status        = 'ACTIVE'
).

APPEND ls_employee TO lt_employees.

" Add the second employee
ls_employee = VALUE #(
  employee_id   = '1002'
  employee_name = 'Priya'
  department    = 'HR'
  designation   = 'HR Executive'
  salary        = '40000.00'
  joining_date  = '20250210'
  email         = 'priya@example.com'
  status        = 'ACTIVE'
).

APPEND ls_employee TO lt_employees.

" Display all employee records
WRITE: / 'EMPLOYEE RECORD MANAGEMENT SYSTEM'.
WRITE: / '----------------------------------'.

LOOP AT lt_employees INTO ls_employee.

  WRITE: / 'Employee ID:', ls_employee-employee_id.
  WRITE: / 'Name:', ls_employee-employee_name.
  WRITE: / 'Department:', ls_employee-department.
  WRITE: / 'Designation:', ls_employee-designation.
  WRITE: / 'Salary:', ls_employee-salary.
  WRITE: / 'Email:', ls_employee-email.
  WRITE: / 'Status:', ls_employee-status.
  WRITE: / '----------------------------------'.

ENDLOOP.
