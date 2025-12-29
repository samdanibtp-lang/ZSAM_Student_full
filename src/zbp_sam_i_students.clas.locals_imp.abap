CLASS lhc_Student DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

*    METHODS get_instance_features FOR INSTANCE FEATURES
*      IMPORTING keys REQUEST requested_features FOR Student RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Student RESULT result.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR student RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR student RESULT result.

    METHODS updatestatus FOR MODIFY
      IMPORTING keys FOR ACTION student~updatestatus RESULT result.
    METHODS validateage FOR VALIDATE ON SAVE
      IMPORTING keys FOR student~validateage.

ENDCLASS.

CLASS lhc_Student IMPLEMENTATION.

*  METHOD get_instance_features.
*  ENDMETHOD.
  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD get_instance_features.

    READ ENTITIES OF zsam_i_students
    ENTITY Student
    FIELDS ( Status ) WITH CORRESPONDING #( keys )
    RESULT DATA(lt_Students)
    FAILED failed.

    result = VALUE #(  FOR ls_students IN lt_students
      LET studentStatus = COND #( WHEN ls_students-Status = abap_true
                                  THEN if_abap_behv=>fc-o-disabled
                                  ELSE if_abap_behv=>fc-o-enabled
                                 )
                             IN ( %tky = ls_students-%tky
                                   %action-UpdateStatus = studentStatus
                               )

     ).



  ENDMETHOD.

  METHOD UpdateStatus.

    MODIFY  ENTITIES OF zsam_i_students IN LOCAL MODE
    ENTITY Student
    UPDATE
    FIELDS ( Status )
    WITH VALUE #( FOR keyvalue IN keys ( %tky = keyvalue-%tky Status = abap_true ) )
    FAILED failed
    REPORTED reported.

    READ ENTITIES OF zsam_i_students
    ENTITY Student
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_StudentInfo).

    result  = VALUE #( FOR ls_StudentInfo IN lt_studentInfo
     ( %tky = ls_StudentInfo-%tky %param = ls_StudentInfo )
      ).

  ENDMETHOD.

  METHOD validateAge.

    READ ENTITIES OF zsam_i_students
       ENTITY Student
     FIELDS ( Age ) WITH CORRESPONDING #( keys )
       RESULT DATA(lt_StudentInfo).
    LOOP AT lt_StudentInfo  INTO DATA(StudentAge).
      IF StudentAge-Age < 21.
        APPEND VALUE #( %tky = studentAge-%tky ) TO failed-student.

        APPEND VALUE #(
*        %tky = keys[ 1 ]-%tky
           ID = '123'
        %msg =  new_message_with_text(
         severity = if_abap_behv_message=>severity-error
         text = 'Age can not be less then 21'
        )


        ) TO reported-student.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
