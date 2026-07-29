CLASS ZCL_MDQ_REPO_MOCK DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES ZIF_MDQ_REPOSITORY.

    TYPES:
      BEGIN OF ty_mock_material,
        matnr TYPE string,
        maktx TYPE string,
        meins TYPE string,
        matkl TYPE string,
        werks TYPE string,
      END OF ty_mock_material,
      tt_mock_materials TYPE STANDARD TABLE OF ty_mock_material WITH DEFAULT KEY.

    TYPES:
      BEGIN OF ty_mock_customer,
        kunnr TYPE string,
        name1 TYPE string,
        stras TYPE string,
        ort01 TYPE string,
        land1 TYPE string,
        stcd1 TYPE string,
        zterm TYPE string,
      END OF ty_mock_customer,
      tt_mock_customers TYPE STANDARD TABLE OF ty_mock_customer WITH DEFAULT KEY.

    TYPES:
      BEGIN OF ty_mock_vendor,
        lifnr TYPE string,
        name1 TYPE string,
        stras TYPE string,
        ort01 TYPE string,
        land1 TYPE string,
        stcd1 TYPE string,
        zterm TYPE string,
      END OF ty_mock_vendor,
      tt_mock_vendors TYPE STANDARD TABLE OF ty_mock_vendor WITH DEFAULT KEY.

    METHODS constructor.

  PRIVATE SECTION.
    DATA mt_rules     TYPE ZIF_MDQ_CONSTANTS=>tt_rules.
    DATA mt_materials TYPE tt_mock_materials.
    DATA mt_customers TYPE tt_mock_customers.
    DATA mt_vendors   TYPE tt_mock_vendors.

    METHODS init_mock_data.
ENDCLASS.

CLASS ZCL_MDQ_REPO_MOCK IMPLEMENTATION.

  METHOD constructor.
    me->init_mock_data( ).
  ENDMETHOD.

  METHOD init_mock_data.
    " Initialize mock quality rules
    mt_rules = VALUE #(
      ( rule_id = 'FR-001' object_type = 'MAT' field_name = 'MAKTX' description = 'Detect materials missing description' severity = 'CRITICAL' weight = 25 is_active = abap_true )
      ( rule_id = 'FR-002' object_type = 'MAT' field_name = 'MEINS' description = 'Detect materials missing base unit of measure' severity = 'CRITICAL' weight = 25 is_active = abap_true )
      ( rule_id = 'FR-003' object_type = 'MAT' field_name = 'MATKL' description = 'Detect materials missing material group' severity = 'HIGH' weight = 15 is_active = abap_true )
      ( rule_id = 'FR-004' object_type = 'MAT' field_name = 'WERKS' description = 'Detect materials without plant assignment' severity = 'HIGH' weight = 15 is_active = abap_true )
      ( rule_id = 'FR-011' object_type = 'CUST' field_name = 'NAME1' description = 'Detect customers missing name' severity = 'CRITICAL' weight = 25 is_active = abap_true )
      ( rule_id = 'FR-014' object_type = 'CUST' field_name = 'STCD1' description = 'Detect customers missing Tax ID' severity = 'HIGH' weight = 15 is_active = abap_true )
      ( rule_id = 'FR-015' object_type = 'CUST' field_name = 'ZTERM' description = 'Detect customers missing payment terms' severity = 'MEDIUM' weight = 10 is_active = abap_true )
      ( rule_id = 'FR-021' object_type = 'VEND' field_name = 'STCD1' description = 'Detect vendors missing Tax ID' severity = 'HIGH' weight = 15 is_active = abap_true )
      ( rule_id = 'FR-022' object_type = 'VEND' field_name = 'ZTERM' description = 'Detect vendors missing payment terms' severity = 'MEDIUM' weight = 10 is_active = abap_true )
    ).

    " Initialize mock materials
    mt_materials = VALUE #(
      ( matnr = '000000000000001001' maktx = 'Industrial Water Pump 500W' meins = 'EA' matkl = '00101' werks = '1000' )
      ( matnr = '000000000000001002' maktx = ''                          meins = ''   matkl = '00202' werks = '' )
      ( matnr = '000000000000001003' maktx = 'Steel Sheet 5mm Grade A'   meins = 'KG' matkl = ''      werks = '1000' )
      ( matnr = '000000000000001004' maktx = 'Industrial Water Pump 500W' meins = 'EA' matkl = '00101' werks = '1000' )
    ).

    " Initialize mock customers
    mt_customers = VALUE #(
      ( kunnr = '0000100001' name1 = 'ACME Corporation SA' stras = 'Main Street 100' ort01 = 'Buenos Aires' land1 = 'AR' stcd1 = '30112233445' zterm = 'NT30' )
      ( kunnr = '0000100002' name1 = ''                    stras = ''               ort01 = ''             land1 = 'US' stcd1 = ''            zterm = '' )
      ( kunnr = '0000100003' name1 = 'Acme Corp S.A.'      stras = 'Main St. 102'   ort01 = 'Buenos Aires' land1 = 'AR' stcd1 = '30112233445' zterm = 'NT30' )
    ).

    " Initialize mock vendors
    mt_vendors = VALUE #(
      ( lifnr = '0000200001' name1 = 'Global Logistics Services SRL' stras = 'Av. Corrientes 500' ort01 = 'Buenos Aires' land1 = 'AR' stcd1 = '30998877661' zterm = 'NT60' )
      ( lifnr = '0000200002' name1 = 'Hardware Supplies Ltd'          stras = ''                   ort01 = ''             land1 = 'DE' stcd1 = ''            zterm = '' )
    ).
  ENDMETHOD.

  METHOD ZIF_MDQ_REPOSITORY~get_active_rules.
    IF iv_object_type IS INITIAL.
      rt_rules = mt_rules.
    ELSE.
      LOOP AT mt_rules INTO DATA(ls_rule) WHERE object_type = iv_object_type AND is_active = abap_true.
        APPEND ls_rule TO rt_rules.
      ENDLOOP.
    ENDIF.
  ENDMETHOD.

  METHOD ZIF_MDQ_REPOSITORY~get_material_master.
    GET REFERENCE OF mt_materials INTO rt_materials.
  ENDMETHOD.

  METHOD ZIF_MDQ_REPOSITORY~get_customer_master.
    GET REFERENCE OF mt_customers INTO rt_customers.
  ENDMETHOD.

  METHOD ZIF_MDQ_REPOSITORY~get_vendor_master.
    GET REFERENCE OF mt_vendors INTO rt_vendors.
  ENDMETHOD.

  METHOD ZIF_MDQ_REPOSITORY~get_bp_master.
    " Returns empty reference for base mock
    GET REFERENCE OF mt_customers INTO rt_bps.
  ENDMETHOD.

ENDCLASS.
