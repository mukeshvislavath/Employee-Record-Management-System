
REPORT z_employee_manager_demo.

" Create employee manager object
DATA lo_manager TYPE REF TO zcl_employee_manager.

" Employee structures and internal table
DATA ls_employee TYPE zcl_employee_manager=>ty_employee.
DATA ls_result TYPE zcl_employee_manager=>ty_employee.
DATA lt_employees TYPE zcl_employee_manager=>tt_employee.

" Count remaining employees
DATA lv_employee_count TYPE i.

CREATE OBJECT lo_manager.

WRITE: / 'EMPLOYEE RECORD MANAGEMENT SYSTEM'.
WRITE: / '--------------------------------'.

" Add first employee: Rahul
CLEAR ls_employee.

ls_employee-employee_id = '1001'.
ls_employee-employee_name = 'Rahul'.
ls_employee-department = 'IT'.
ls_employee-designation = 'Developer'.
ls_employee-salary = '35000.00'.
ls_employee-joining_date = '20250115'.
ls_employee-email = 'rahul@example.com'.
ls_employee-status = 'ACTIVE'.

IF lo_manager->add_employee( ls_employee ) = abap_true.
  WRITE: / 'SUCCESS: Rahul added'.
ELSE.
  WRITE: / 'ERROR: Rahul could not be added'.
ENDIF.

" Add second employee: Priya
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
  WRITE: / 'SUCCESS: Priya added'.
ELSE.
  WRITE: / 'ERROR: Priya could not be added'.
ENDIF.

" Display all employees
WRITE: / ' '.
WRITE: / 'EMPLOYEE RECORDS'.
WRITE: / '----------------'.

lt_employees = lo_manager->get_employees( ).

LOOP AT lt_employees INTO ls_result.
  WRITE: / 'ID:', ls_result-employee_id.
  WRITE: / 'Name:', ls_result-employee_name.
  WRITE: / 'Department:', ls_result-department.
  WRITE: / 'Salary:', ls_result-salary.
  WRITE: / '----------------'.
ENDLOOP.

" Search for employee 1001
WRITE: / ' '.
WRITE: / 'SEARCH EMPLOYEE 1001'.

CLEAR ls_result.
ls_result = lo_manager->get_employee( '1001' ).

IF ls_result-employee_id IS NOT INITIAL.
  WRITE: / 'Employee found:', ls_result-employee_name.
ELSE.
  WRITE: / 'Employee not found'.
ENDIF.

" Update Rahul's salary
IF ls_result-employee_id IS NOT INITIAL.

  ls_employee = ls_result.
  ls_employee-salary = '45000.00'.

  IF lo_manager->update_employee( ls_employee ) = abap_true.
    WRITE: / 'SUCCESS: Salary updated'.
  ELSE.
    WRITE: / 'ERROR: Salary update failed'.
  ENDIF.

ENDIF.

" Retrieve and display updated salary
CLEAR ls_result.
ls_result = lo_manager->get_employee( '1001' ).

IF ls_result-employee_id IS NOT INITIAL.
  WRITE: / 'Updated salary:', ls_result-salary.
ENDIF.

" Delete employee 1002
WRITE: / ' '.
WRITE: / 'DELETE EMPLOYEE 1002'.

IF lo_manager->delete_employee( '1002' ) = abap_true.
  WRITE: / 'SUCCESS: Priya deleted'.
ELSE.
  WRITE: / 'ERROR: Employee could not be deleted'.
ENDIF.

" Display remaining employee records
WRITE: / ' '.
WRITE: / 'FINAL EMPLOYEE RECORDS'.
WRITE: / '----------------------'.

lt_employees = lo_manager->get_employees( ).

DESCRIBE TABLE lt_employees LINES lv_employee_count.

WRITE: / 'Remaining employees:', lv_employee_count.

LOOP AT lt_employees INTO ls_result.
  WRITE: / 'ID:', ls_result-employee_id.
  WRITE: / 'Name:', ls_result-employee_name.
  WRITE: / 'Salary:', ls_result-salary.
ENDLOOP.
