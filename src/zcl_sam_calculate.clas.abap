CLASS zcl_sam_calculate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_sadl_exit_calc_element_read.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_sam_calculate IMPLEMENTATION.
  METHOD if_sadl_exit_calc_element_read~calculate.
    DATA: lt_stufee TYPE STANDARD TABLE OF zsam_c_students WITH DEFAULT KEY.
    lt_stufee = CORRESPONDING #( it_original_data ).

    LOOP AT lt_stufee ASSIGNING FIELD-SYMBOL(<ls_data>).
      IF <ls_data>-Fee IS NOT INITIAL AND <ls_data>-PaidAmt IS NOT INITIAL.
        <ls_data>-PendingAmt  = <ls_data>-Fee - <ls_data>-PaidAmt.
      ENDIF.
      IF <ls_data>-PendingAmt  > 0.
        <ls_data>-Criticality = 1.
*      ELSEIF <ls_data>-PendingAmt  < 15000.
*        <ls_data>-Criticality = 2.
*      ELSEIF <ls_data>-Fee < 20000.
*        <ls_data>-Criticality = 3.
*      ELSE.
*        <ls_data>-Criticality = 4.
      ENDIF.
    ENDLOOP.
    ct_calculated_data =  CORRESPONDING #( lt_stufee ).
  ENDMETHOD.
  METHOD if_sadl_exit_calc_element_read~get_calculation_info.



  ENDMETHOD.
ENDCLASS.
