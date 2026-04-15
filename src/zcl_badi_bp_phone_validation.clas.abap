CLASS zcl_badi_bp_phone_validation DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_badi_interface.
    INTERFACES zif_badi_phone_check.

    METHODS validate_phone_number
      IMPORTING iv_phone          TYPE string
      RETURNING VALUE(rv_is_valid) TYPE abap_bool.

  PRIVATE SECTION.
    CONSTANTS: c_min_length TYPE i VALUE 7,
               c_max_length TYPE i VALUE 15.
ENDCLASS.

CLASS zcl_badi_bp_phone_validation IMPLEMENTATION.

  METHOD zif_badi_phone_check~check_phone.
    IF validate_phone_number( iv_phone_number ) = abap_false.
      APPEND VALUE #(
        msgid = 'ZBADI_BP_MSG'
        msgty = 'E'
        msgno = '001'
        msgv1 = iv_phone_number
      ) TO ct_messages.
    ENDIF.
  ENDMETHOD.

  METHOD validate_phone_number.
    " no need to block the process if phone number is empty
    IF iv_phone IS INITIAL.
      rv_is_valid = abap_true.
      RETURN.
    ENDIF.

    DATA(lv_trimmed) = iv_phone.

    REPLACE ALL OCCURRENCES OF ' ' IN lv_trimmed WITH ''.
    REPLACE ALL OCCURRENCES OF '-' IN lv_trimmed WITH ''.
    REPLACE ALL OCCURRENCES OF '+' IN lv_trimmed WITH ''.

    DATA(lv_length) = strlen( lv_trimmed ).

    IF lv_length >= c_min_length AND lv_length <= c_max_length AND lv_trimmed CO '0123456789'.
      rv_is_valid = abap_true.
    ELSE.
      rv_is_valid = abap_false.
    ENDIF.

  ENDMETHOD.

ENDCLASS.
