CLASS ZCL_MDQ_DUPLICATE_ENGINE DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES ZIF_MDQ_DUPLICATE_ENGINE.

ENDCLASS.

CLASS ZCL_MDQ_DUPLICATE_ENGINE IMPLEMENTATION.

  METHOD ZIF_MDQ_DUPLICATE_ENGINE~detect_duplicate_customers.
    DATA(lr_cust_data) = io_repo->get_customer_master( ).
    FIELD-SYMBOLS <lt_customers> TYPE ZCL_MDQ_REPO_MOCK=>tt_mock_customers.
    ASSIGN lr_cust_data->* TO <lt_customers>.

    IF <lt_customers> IS NOT ASSIGNED.
      RETURN.
    ENDIF.

    LOOP AT <lt_customers> ASSIGNING FIELD-SYMBOL(<ls_c1>).
      IF <ls_c1>-stcd1 IS INITIAL.
        CONTINUE.
      ENDIF.

      LOOP AT <lt_customers> ASSIGNING FIELD-SYMBOL(<ls_c2>) WHERE kunnr > <ls_c1>-kunnr.
        " Exact Tax ID Match Check
        IF <ls_c1>-stcd1 = <ls_c2>-stcd1.
          APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_duplicate_finding(
            object_type = ZIF_MDQ_CONSTANTS=>gc_obj_customer
            primary_key = <ls_c1>-kunnr
            match_key   = <ls_c2>-kunnr
            similarity  = '100.00'
            match_type  = 'EXACT_TAX_ID'
            details     = |Duplicate Tax ID ({ <ls_c1>-stcd1 }) shared between customers { <ls_c1>-kunnr } and { <ls_c2>-kunnr }|
          ) TO rt_duplicates.
        ENDIF.
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

  METHOD ZIF_MDQ_DUPLICATE_ENGINE~detect_duplicate_vendors.
    DATA(lr_vend_data) = io_repo->get_vendor_master( ).
    FIELD-SYMBOLS <lt_vendors> TYPE ZCL_MDQ_REPO_MOCK=>tt_mock_vendors.
    ASSIGN lr_vend_data->* TO <lt_vendors>.

    IF <lt_vendors> IS NOT ASSIGNED.
      RETURN.
    ENDIF.

    LOOP AT <lt_vendors> ASSIGNING FIELD-SYMBOL(<ls_v1>).
      IF <ls_v1>-stcd1 IS INITIAL.
        CONTINUE.
      ENDIF.

      LOOP AT <lt_vendors> ASSIGNING FIELD-SYMBOL(<ls_v2>) WHERE lifnr > <ls_v1>-lifnr.
        " Exact Tax ID Match Check
        IF <ls_v1>-stcd1 = <ls_v2>-stcd1.
          APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_duplicate_finding(
            object_type = ZIF_MDQ_CONSTANTS=>gc_obj_vendor
            primary_key = <ls_v1>-lifnr
            match_key   = <ls_v2>-lifnr
            similarity  = '100.00'
            match_type  = 'EXACT_TAX_ID'
            details     = |Duplicate Tax ID ({ <ls_v1>-stcd1 }) shared between vendors { <ls_v1>-lifnr } and { <ls_v2>-lifnr }|
          ) TO rt_duplicates.
        ENDIF.
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

  METHOD ZIF_MDQ_DUPLICATE_ENGINE~detect_duplicate_materials.
    DATA(lr_mat_data) = io_repo->get_material_master( ).
    FIELD-SYMBOLS <lt_materials> TYPE ZCL_MDQ_REPO_MOCK=>tt_mock_materials.
    ASSIGN lr_mat_data->* TO <lt_materials>.

    IF <lt_materials> IS NOT ASSIGNED.
      RETURN.
    ENDIF.

    LOOP AT <lt_materials> ASSIGNING FIELD-SYMBOL(<ls_m1>).
      IF <ls_m1>-maktx IS INITIAL.
        CONTINUE.
      ENDIF.

      LOOP AT <lt_materials> ASSIGNING FIELD-SYMBOL(<ls_m2>) WHERE matnr > <ls_m1>-matnr.
        " Description Match Check
        IF <ls_m1>-maktx = <ls_m2>-maktx.
          APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_duplicate_finding(
            object_type = ZIF_MDQ_CONSTANTS=>gc_obj_material
            primary_key = <ls_m1>-matnr
            match_key   = <ls_m2>-matnr
            similarity  = '100.00'
            match_type  = 'EXACT_DESCRIPTION'
            details     = |Duplicate Material Description ("{ <ls_m1>-maktx }") shared between { <ls_m1>-matnr } and { <ls_m2>-matnr }|
          ) TO rt_duplicates.
        ENDIF.
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
