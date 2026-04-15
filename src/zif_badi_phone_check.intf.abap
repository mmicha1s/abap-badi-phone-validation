INTERFACE zif_badi_phone_check
  PUBLIC.

  INTERFACES if_badi_interface.

  TYPES: BEGIN OF ty_message,
           msgid TYPE symsgid,
           msgty TYPE symsgty,
           msgno TYPE symsgno,
           msgv1 TYPE symsgv,
         END OF ty_message,
         tt_messages TYPE STANDARD TABLE OF ty_message WITH EMPTY KEY.

  METHODS check_phone
    IMPORTING
      iv_phone_number TYPE string
    CHANGING
      ct_messages     TYPE tt_messages.

ENDINTERFACE.
