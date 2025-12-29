CLASS zcl_sam_student_read_pratice DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_sam_student_read_pratice IMPLEMENTATION.
meTHOD if_oo_adt_classrun~main.

*----------------------------------Syntax 1------------------------------*
    READ ENTITY ZSAM_I_STUDENTS
    FROM VALUE #( ( %key-Id = '4A5D27298C0C1FD0B1DEED487F2C5853'
                    %control = value #( Course   = if_abap_behv=>mk-on
                                        Age      = if_abap_behv=>mk-on
                                        Dob      = if_abap_behv=>mk-on

                                       )

     ) )
    RESULT DATA(lt_result_short)
    FAILED DATA(lt_faild_short).
*----------------------------------Display Output------------------------*
    IF lt_faild_short IS NOT INITIAL.
      out->write( 'Read Faild' ).
    ELSE.
      out->write( lt_result_short ).
*      out->write( lt_result_booking ).
    ENDIF.
endMETHOD.
ENDCLASS.
