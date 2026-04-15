CLASS ltcl_bp_phone_validation DEFINITION FINAL FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_badi_bp_phone_validation.
    METHODS setup.
    METHODS test_valid_pl            FOR TESTING.
    METHODS test_valid_intl          FOR TESTING.
    METHODS test_invalid_letters     FOR TESTING.
    METHODS test_invalid_too_short   FOR TESTING.
ENDCLASS.

CLASS ltcl_bp_phone_validation IMPLEMENTATION.

  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD test_valid_pl.
    cl_abap_unit_assert=>assert_true( mo_cut->validate_phone_number( `+48 123 456 789` ) ).
  ENDMETHOD.

  METHOD test_valid_intl.
    cl_abap_unit_assert=>assert_true( mo_cut->validate_phone_number( `+1-800-555-0199` ) ).
  ENDMETHOD.

  METHOD test_invalid_letters.
    cl_abap_unit_assert=>assert_false( mo_cut->validate_phone_number( `+48 ABC 456 789` ) ).
  ENDMETHOD.

  METHOD test_invalid_too_short.
    cl_abap_unit_assert=>assert_false( mo_cut->validate_phone_number( `123` ) ).
  ENDMETHOD.

ENDCLASS.
