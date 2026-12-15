
REPORT z_employee_manager_demo.

" Create an object of the employee manager class
DATA lo_manager TYPE REF TO zcl_employee_manager.

" Structure for one employee
DATA ls_employee TYPE zcl_employee_manager=>ty_employee.

" Structure for displaying an employee
DATA ls_result TYPE zcl_employee_manager=>ty_employee.

" Internal table for all employees
DATA lt_employees TYPE zcl_employee_manager=>tt_employee.

" Create the employee manager object
CREATE OBJECT lo_manager.

" Add first employee
ls_employee-employee_id = '1001'.
ls_employee-employee_name = 'Rahul'.
ls_employee-department = 'IT'.
ls_employee-designation = 'Developer'.
ls_employee-salary = '35000.00'.
ls_employee-joining_date = '20250115'.
ls_employee-email = 'rahul@example.com'.
ls_employee-status = 'ACTIVE'.

IF lo_manager->add_employee( ls_employee ) = abap_true.
  WRITE: / 'Rahul added successfully'.
ENDIF.

" Add second employee
CLEAR ls_employee.

ls_employee-employee_id = '1002'.
ls_employee-employee_name = 'Priya'.
ls_employee-department = 'HR'.
ls_employee-designation = 'HR Executive'.
ls_employee-salary = '40000.00'.
ls_employee-joining_date = '20250210'.
ls_employee-email = 'priya@example.com'.
ls_employee-status = 'ACTIVE'.

IF lo_manager->add_employee( ls_employee ) = abap_true.
  WRITE: / 'Priya added successfully'.
ENDIF.

" Display all employees
WRITE: / 'EMPLOYEE RECORDS'.
WRITE: / '-------------------------'.

lt_employees = lo_manager->get_employees( ).

LOOP AT lt_employees INTO ls_result.

  WRITE: / 'Employee ID:', ls_result-employee_id.
  WRITE: / 'Name:', ls_result-employee_name.
  WRITE: / 'Department:', ls_result-department.
  WRITE: / 'Designation:', ls_result-designation.
  WRITE: / 'Salary:', ls_result-salary.
  WRITE: / 'Email:', ls_result-email.
  WRITE: / 'Status:', ls_result-status.
  WRITE: / '-------------------------'.

ENDLOOP.

" Search for one employee
ls_result = lo_manager->get_employee( '1001' ).

IF ls_result-employee_id IS NOT INITIAL.
  WRITE: / 'Employee 1001 found:', ls_result-employee_name.
ENDIF.

" Update employee salary
ls_employee = ls_result.
ls_employee-salary = '45000.00'.

IF lo_manager->update_employee( ls_employee ) = abap_true.
  WRITE: / 'Employee salary updated successfully'.
ENDIF.

" Delete employee
IF lo_manager->delete_employee( '1002' ) = abap_true.
  WRITE: / 'Employee 1002 deleted successfully'.
ENDIF.
