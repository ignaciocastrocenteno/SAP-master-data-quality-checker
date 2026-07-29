CLASS ZCL_MDQ_RULE_ENGINE DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES ZIF_MDQ_RULE_ENGINE.

ENDCLASS.

CLASS ZCL_MDQ_RULE_ENGINE IMPLEMENTATION.

  METHOD ZIF_MDQ_RULE_ENGINE~evaluate_materials.
    DATA(lr_mat_data) = io_repo->get_material_master( ).
    FIELD-SYMBOLS <lt_materials> TYPE ZCL_MDQ_REPO_MOCK=>tt_mock_materials.
    ASSIGN lr_mat_data->* TO <lt_materials>.

    IF <lt_materials> IS NOT ASSIGNED.
      RETURN.
    ENDIF.

    LOOP AT <lt_materials> ASSIGNING FIELD-SYMBOL(<ls_mat>).
      " FR-001: Missing Material Description
      IF <ls_mat>-maktx IS INITIAL.
        APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_finding(
          object_type = ZIF_MDQ_CONSTANTS=>gc_obj_material
          object_key  = <ls_mat>-matnr
          rule_id     = 'FR-001'
          severity    = ZIF_MDQ_CONSTANTS=>gc_sev_critical
          field_name  = 'MAKTX'
          message     = 'Material is missing description in MAKT'
        ) TO rt_findings.
      ENDIF.

      " FR-002: Missing Base Unit of Measure
      IF <ls_mat>-meins IS INITIAL.
        APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_finding(
          object_type = ZIF_MDQ_CONSTANTS=>gc_obj_material
          object_key  = <ls_mat>-matnr
          rule_id     = 'FR-002'
          severity    = ZIF_MDQ_CONSTANTS=>gc_sev_critical
          field_name  = 'MEINS'
          message     = 'Material is missing Base Unit of Measure (MARA-MEINS)'
        ) TO rt_findings.
      ENDIF.

      " FR-003: Missing Material Group
      IF <ls_mat>-matkl IS INITIAL.
        APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_finding(
          object_type = ZIF_MDQ_CONSTANTS=>gc_obj_material
          object_key  = <ls_mat>-matnr
          rule_id     = 'FR-003'
          severity    = ZIF_MDQ_CONSTANTS=>gc_sev_high
          field_name  = 'MATKL'
          message     = 'Material is missing Material Group (MARA-MATKL)'
        ) TO rt_findings.
      ENDIF.

      " FR-004: Missing Plant Assignment
      IF <ls_mat>-werks IS INITIAL.
        APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_finding(
          object_type = ZIF_MDQ_CONSTANTS=>gc_obj_material
          object_key  = <ls_mat>-matnr
          rule_id     = 'FR-004'
          severity    = ZIF_MDQ_CONSTANTS=>gc_sev_high
          field_name  = 'WERKS'
          message     = 'Material is not assigned to any Plant (MARC-WERKS)'
        ) TO rt_findings.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD ZIF_MDQ_RULE_ENGINE~evaluate_customers.
    DATA(lr_cust_data) = io_repo->get_customer_master( ).
    FIELD-SYMBOLS <lt_customers> TYPE ZCL_MDQ_REPO_MOCK=>tt_mock_customers.
    ASSIGN lr_cust_data->* TO <lt_customers>.

    IF <lt_customers> IS NOT ASSIGNED.
      RETURN.
    ENDIF.

    LOOP AT <lt_customers> ASSIGNING FIELD-SYMBOL(<ls_cust>).
      " FR-011: Missing Customer Name
      IF <ls_cust>-name1 IS INITIAL.
        APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_finding(
          object_type = ZIF_MDQ_CONSTANTS=>gc_obj_customer
          object_key  = <ls_cust>-kunnr
          rule_id     = 'FR-011'
          severity    = ZIF_MDQ_CONSTANTS=>gc_sev_critical
          field_name  = 'NAME1'
          message     = 'Customer is missing Name (KNA1-NAME1)'
        ) TO rt_findings.
      ENDIF.

      " FR-014: Missing Tax ID
      IF <ls_cust>-stcd1 IS INITIAL.
        APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_finding(
          object_type = ZIF_MDQ_CONSTANTS=>gc_obj_customer
          object_key  = <ls_cust>-kunnr
          rule_id     = 'FR-014'
          severity    = ZIF_MDQ_CONSTANTS=>gc_sev_high
          field_name  = 'STCD1'
          message     = 'Customer is missing Tax ID (KNA1-STCD1)'
        ) TO rt_findings.
      ENDIF.

      " FR-015: Missing Payment Terms
      IF <ls_cust>-zterm IS INITIAL.
        APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_finding(
          object_type = ZIF_MDQ_CONSTANTS=>gc_obj_customer
          object_key  = <ls_cust>-kunnr
          rule_id     = 'FR-015'
          severity    = ZIF_MDQ_CONSTANTS=>gc_sev_medium
          field_name  = 'ZTERM'
          message     = 'Customer is missing Payment Terms (KNB1-ZTERM)'
        ) TO rt_findings.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD ZIF_MDQ_RULE_ENGINE~evaluate_vendors.
    DATA(lr_vend_data) = io_repo->get_vendor_master( ).
    FIELD-SYMBOLS <lt_vendors> TYPE ZCL_MDQ_REPO_MOCK=>tt_mock_vendors.
    ASSIGN lr_vend_data->* TO <lt_vendors>.

    IF <lt_vendors> IS NOT ASSIGNED.
      RETURN.
    ENDIF.

    LOOP AT <lt_vendors> ASSIGNING FIELD-SYMBOL(<ls_vend>).
      " FR-021: Missing Tax ID
      IF <ls_vend>-stcd1 IS INITIAL.
        APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_finding(
          object_type = ZIF_MDQ_CONSTANTS=>gc_obj_vendor
          object_key  = <ls_vend>-lifnr
          rule_id     = 'FR-021'
          severity    = ZIF_MDQ_CONSTANTS=>gc_sev_high
          field_name  = 'STCD1'
          message     = 'Vendor is missing Tax ID (LFA1-STCD1)'
        ) TO rt_findings.
      ENDIF.

      " FR-022: Missing Payment Terms
      IF <ls_vend>-zterm IS INITIAL.
        APPEND VALUE ZIF_MDQ_CONSTANTS=>ty_finding(
          object_type = ZIF_MDQ_CONSTANTS=>gc_obj_vendor
          object_key  = <ls_vend>-lifnr
          rule_id     = 'FR-022'
          severity    = ZIF_MDQ_CONSTANTS=>gc_sev_medium
          field_name  = 'ZTERM'
          message     = 'Vendor is missing Payment Terms (LFB1-ZTERM)'
        ) TO rt_findings.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
