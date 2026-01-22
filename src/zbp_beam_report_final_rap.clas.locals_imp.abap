CLASS lhc_zbeam_report_final_rap DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zbeam_report_final_rap RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zbeam_report_final_rap RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE zbeam_report_final_rap.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zbeam_report_final_rap.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zbeam_report_final_rap.

    METHODS read FOR READ
      IMPORTING keys FOR READ zbeam_report_final_rap RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zbeam_report_final_rap.
    METHODS deletelot FOR MODIFY
      IMPORTING keys FOR ACTION zbeam_report_final_rap~deletelot.

ENDCLASS.

CLASS lhc_zbeam_report_final_rap IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD create.
  ENDMETHOD.

  METHOD update.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.



  METHOD deletelot.

DATA it_keys TYPE TABLE OF zbeam_report_final_rap.


*    DATA: ms_data TYPE zbeam_report_final_rap.
    DATA   status TYPE c LENGTH 100 .

    DATA(it_data) = keys[] .




*LOOP AT it_data INTO DATA(ms_row).
*  " Append key structure to the table
*  APPEND VALUE zbeam_report_final_rap( beamno = ms_row-beamno ) TO it_keys.
*ENDLOOP.
*
*
*DELETE ENTITIES OF zbeam_report_final_rap
*  FROM TABLE @it_keys
*  FAILED DATA(failed)
*  REPORTED DATA(reported).


*LOOP AT it_data INTO DATA(ms_data).
*  DELETE ENTITIES OF z
*    FROM VALUE #( ( beamno = ms_data-beamno ) )
*    FAILED DATA(failed)
*    REPORTED DATA(reported).
*ENDLOOP.




*    METHOD create_eway.
*
*    DATA:value TYPE zeway_data.
*    DATA   status TYPE c LENGTH 100 .
*
*    LOOP AT keys INTO DATA(w_keys).
*      MOVE-CORRESPONDING w_keys TO value.
*
**      DATA(status) = zspine_integration_07=>create_employee_master( key = value ).
*      DATA(review) = zcl_sd_irn_generate=>generate_irn( invoice = |{ w_keys-billingdocument }| ).
*
*      IF status = '200'.
*        APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-information
*                                                      text     = review ) )
*                  TO reported-zeway_data.
*      ELSE.
*
*        DO .
*          IF strlen( review ) GT 50.
*            DATA(text) = review+0(50).
*            review = review+50(*).
*          ELSE.
*            text = review.
*            CLEAR review.
*          ENDIF.
*          APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                                        text     = text ) )
*                  TO reported-zeway_data.
*
*
*
*          IF review IS INITIAL.
*            EXIT.
*          ENDIF.
*        ENDDO.
*
*      ENDIF.
*
*    ENDLOOP.



*  ENDMETHOD.
*
*  METHOD create_irn.
*
*
*    DATA(respmsg)   = |Development Is Under Process| .
*
*    APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                                           text     = respmsg ) )
*                     TO reported-zeway_data.
*  ENDMETHOD.


  ENDMETHOD.

ENDCLASS.

CLASS lsc_zbeam_report_final_rap DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zbeam_report_final_rap IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
