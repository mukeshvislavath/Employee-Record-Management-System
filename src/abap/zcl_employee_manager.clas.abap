
CLASS zcl_employee_manager DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    " Structure for one employee
    TYPES:
      BEGIN OF ty_employee,
        employee_id   TYPE c LENGTH 4,
        employee_name TYPE string,
        department    TYPE string,
        designation   TYPE string,
        salary        TYPE p LENGTH 8 DECIMALS 2,
        joining_date  TYPE d,
        email         TYPE string,
        status        TYPE c LENGTH 10,
      END OF ty_employee.

    " Table containing multiple employees
    TYPES tt_employee TYPE STANDARD TABLE OF ty_employee
                      WITH UNIQUE KEY employee_id.

    " Add a new employee
    METHODS add_employee
      IMPORTING is_employee TYPE ty_employee
      RETURNING VALUE(rv_success) TYPE abap_bool.

    " Find an employee using employee ID
    METHODS get_employee
      IMPORTING iv_employee_id TYPE c LENGTH 4
      RETURNING VALUE(rs_employee) TYPE ty_employee.

    " Get all employee records
    METHODS get_employees
      RETURNING VALUE(rt_employees) TYPE tt_employee.

    " Update an existing employee
    METHODS update_employee
      IMPORTING is_employee TYPE ty_employee
      RETURNING VALUE(rv_success) TYPE abap_bool.

    " Delete an employee using employee ID
    METHODS delete_employee
      IMPORTING iv_employee_id TYPE c LENGTH 4
      RETURNING VALUE(rv_success) TYPE abap_bool.

  PRIVATE SECTION.

    " Internal storage for employee records
    DATA mt_employees TYPE tt_employee.

ENDCLASS.


CLASS zcl_employee_manager IMPLEMENTATION.

  METHOD add_employee.

    rv_success = abap_false.

    " Check mandatory employee details
    IF is_employee-employee_id IS INITIAL
       OR is_employee-employee_name IS INITIAL
       OR is_employee-salary < 0.
      RETURN.
    ENDIF.

    " Insert employee if the ID is not already present
    INSERT is_employee INTO TABLE mt_employees.

    IF sy-subrc = 0.
      rv_success = abap_true.
    ENDIF.

  ENDMETHOD.


  METHOD get_employee.

    " Search for an employee by ID
    READ TABLE mt_employees
      INTO rs_employee
      WITH TABLE KEY employee_id = iv_employee_id.

  ENDMETHOD.


  METHOD get_employees.

    " Return all stored employee records
    rt_employees = mt_employees.

  ENDMETHOD.


  METHOD update_employee.

    rv_success = abap_false.

    " Check mandatory employee details
    IF is_employee-employee_id IS INITIAL
       OR is_employee-employee_name IS INITIAL
       OR is_employee-salary < 0.
      RETURN.
    ENDIF.

    " Replace the existing employee record
    MODIFY TABLE mt_employees FROM is_employee.

    IF sy-subrc = 0.
      rv_success = abap_true.
    ENDIF.

  ENDMETHOD.


  METHOD delete_employee.

    rv_success = abap_false.

    " Delete the employee matching the given ID
    DELETE TABLE mt_employees
      WITH TABLE KEY employee_id = iv_employee_id.

    IF sy-subrc = 0.
      rv_success = abap_true.
    ENDIF.

  ENDMETHOD.

ENDCLASS.
