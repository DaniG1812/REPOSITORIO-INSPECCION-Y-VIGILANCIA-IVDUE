prompt --application/pages/page_00014
begin
--   Manifest
--     PAGE: 00014
--   Manifest End
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>156885887846173619
,p_default_application_id=>171
,p_default_id_offset=>0
,p_default_owner=>'IVDUE'
);
wwv_flow_api.create_page(
 p_id=>14
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'Datos Establecimiento'
,p_alias=>unistr('REGISTRAR-INSTITUCI\00D3N')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Registrar Instituci\00F3n')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>'var htmldb_delete_message=''"DELETE_CONFIRM_MSG"'';'
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_api.id(168615224396160285)
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260531030234'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(167175601096031202)
,p_plug_name=>unistr('Registrar Instituci\00F3n')
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159390847293740517)
,p_plug_display_sequence=>20
,p_plug_display_point=>'BODY'
,p_query_type=>'TABLE'
,p_query_table=>'IV_ENTIDAD_BASE'
,p_include_rowid_column=>true
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_ajax_items_to_submit=>'P14_PROGRAMA'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_required_role=>wwv_flow_api.id(168615224396160285)
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(167179477085031293)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159391811757740518)
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_attribute_01=>'N'
,p_attribute_02=>'TEXT'
,p_attribute_03=>'Y'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(172987574333488523)
,p_plug_name=>'Fase 1 - Datos Generales'
,p_region_name=>'fase1_region'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159390847293740517)
,p_plug_display_sequence=>5
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(172987600703488524)
,p_plug_name=>unistr('Fase 2 - Datos Espec\00EDficos')
,p_region_name=>'fase2_region'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159390847293740517)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172988825806488536)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_api.id(167179477085031293)
,p_button_name=>'BTN_GUARDAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>wwv_flow_api.id(159481819047740585)
,p_button_image_alt=>'Guardar '
,p_button_position=>'BELOW_BOX'
,p_button_css_classes=>'btn-guardar'
,p_icon_css_classes=>'fa-save'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(173655762144440717)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_api.id(167179477085031293)
,p_button_name=>'BTN_ELIMINAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>wwv_flow_api.id(159481819047740585)
,p_button_image_alt=>'Eliminar'
,p_button_position=>'BELOW_BOX'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_existe NUMBER;',
'BEGIN',
unistr('    -- Verificamos si existe al menos un tr\00E1mite para esta entidad'),
'    SELECT COUNT(*)',
'    INTO v_existe',
'    FROM IVDUE.IV_TRAMITE',
'    WHERE ID_ENTIDAD = :P14_ID_ENTIDAD;',
'',
unistr('    -- El bot\00F3n solo se muestra si v_existe es 0'),
'    RETURN (v_existe = 0);',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-trash'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(167179899703031293)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(167179477085031293)
,p_button_name=>'CANCEL'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Cancelar'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172988641498488534)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_api.id(167179477085031293)
,p_button_name=>'BTN_SIGUIENTE'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Siguiente'
,p_button_position=>'REGION_TEMPLATE_NEXT'
,p_warn_on_unsaved_changes=>null
,p_button_css_classes=>'btn-siguiente'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172988713599488535)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_api.id(167179477085031293)
,p_button_name=>'BTN_ANTERIOR'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Anterior'
,p_button_position=>'REGION_TEMPLATE_PREVIOUS'
,p_warn_on_unsaved_changes=>null
,p_button_css_classes=>'btn-anterior'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(161736857618342231)
,p_name=>'P14_CODIGO_DANE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_item_source_plug_id=>wwv_flow_api.id(167175601096031202)
,p_prompt=>'Codigo Dane'
,p_source=>'CODIGO_DANE'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>100
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(169814271739353503)
,p_name=>'P14_TIPO_ESTABLECIMIENTO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_prompt=>'Tipo Establecimiento'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:Instituci\00F3n Educativa;INSTITUCION EDUCATIVA,Centro Educativo;CENTRO EDUCATIVO,ETDH;ETDH')
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(169814487048353505)
,p_name=>'P14_MUNICIPIO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_prompt=>'Municipio'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOMBRE as display_value, ',
'       ID_MUNICIPIO as return_value',
'FROM IVDUE.IV_MUNICIPIO',
unistr('WHERE UPPER(NOMBRE) <> ''POPAY\00C1N'' -- Mantengo tu regla de excluir Popay\00E1n'),
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P14_PROGRAMA'
,p_ajax_items_to_submit=>'P14_PROGRAMA'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'POPUP'
,p_attribute_02=>'FIRST_ROWSET'
,p_attribute_03=>'N'
,p_attribute_04=>'N'
,p_attribute_05=>'Y'
,p_attribute_06=>'0'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(169815500606353516)
,p_name=>'P14_ID_ENTIDAD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(170748318794685526)
,p_name=>'P14_NOMBRE_EE'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_prompt=>'Nombre'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(170748478238685527)
,p_name=>'P14_DIRECCION'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_prompt=>'Direccion'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171094902640264601)
,p_name=>'P14_NIT'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_prompt=>'Nit'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171095072243264602)
,p_name=>'P14_CORREO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_prompt=>'Correo'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171095544006264607)
,p_name=>'P14_ZONA'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_prompt=>'Zona'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:Urbano;Urbano,Rural;Rural'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171095621336264608)
,p_name=>'P14_TELEFONO'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_prompt=>'Telefono'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171095750448264609)
,p_name=>'P14_CREADOR_INFO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_item_default=>':APP_USER'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_prompt=>'Funcionario'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171095897553264610)
,p_name=>'P14_TIPO_POBLACION'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_prompt=>unistr('Tipo poblaci\00F3n')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOMBRE as display_value, ID_TIPO_POBLACION as return_value ',
'FROM IV_TIPO_POBLACION ORDER BY NOMBRE'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P14_PROGRAMA'
,p_ajax_items_to_submit=>'P14_PROGRAMA'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172987233076488520)
,p_name=>'P14_SECTOR'
,p_is_required=>true
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_api.id(172987574333488523)
,p_prompt=>'Sector'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:Oficial (P\00FAblico);OFICIAL,No Oficial (Privado);NO OFICIAL')
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172987701041488525)
,p_name=>'P14_PROGRAMA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_prompt=>'Programa'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172987804928488526)
,p_name=>'P14_RESOLUCION_ETDH'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_prompt=>'Resolucion ETDH'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172987965518488527)
,p_name=>'P14_NIVEL_FORMACION'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_prompt=>'Nivel Formacion'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172988080354488528)
,p_name=>'P14_MODALIDAD_ETDH'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_prompt=>'Modalidad ETDH'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172988129743488529)
,p_name=>'P14_RESOLUCION_APROB_ETDH'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_prompt=>'Resolucion Aprob ETDH'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172988278802488530)
,p_name=>'P14_DURACION_MESES'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_prompt=>'Duracion Meses'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172988304450488531)
,p_name=>'P14_ESPECIALIDAD'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_prompt=>'Especialidad'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172988432392488532)
,p_name=>'P14_RESOLUCION_APROB_IE'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_prompt=>'Resolucion Aprob I.E'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174633797035593414)
,p_name=>'P14_ES_SEDE'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_item_default=>'N'
,p_prompt=>'Es Sede'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:S\00CD;S,NO;N')
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174633806097593415)
,p_name=>'P14_ID_IE_PADRE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_prompt=>unistr('Instituci\00F3n Principal')
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.NOMBRE_EE AS display_value, ',
'       i.ID_ENTIDAD AS return_value',
'FROM IV_IE i',
'JOIN IV_ENTIDAD_BASE e ON i.ID_ENTIDAD = e.ID_ENTIDAD',
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P14_CREADOR_INFO'
,p_ajax_items_to_submit=>'P14_CREADOR_INFO'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'POPUP'
,p_attribute_02=>'FIRST_ROWSET'
,p_attribute_03=>'N'
,p_attribute_04=>'N'
,p_attribute_05=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174828894054600733)
,p_name=>'P14_NOMBRE_SEDE'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_api.id(172987600703488524)
,p_prompt=>'Nombre Sede (Opcional)'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(167179901402031293)
,p_name=>'Cancel Dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(167179899703031293)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(167180789599031293)
,p_event_id=>wwv_flow_api.id(167179901402031293)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.navigation.dialog.cancel(true);'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(169814597707353506)
,p_name=>'Cambiar Obligatoriedad DANE'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P14_TIPO_ESTABLECIMIENTO'
,p_condition_element=>'P14_TIPO_ESTABLECIMIENTO'
,p_triggering_condition_type=>'NOT_EQUALS'
,p_triggering_expression=>'ETDH'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(171096375141264615)
,p_name=>unistr('Mostrar/Ocultar Campos seg\00FAn Tipo')
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P14_TIPO_ESTABLECIMIENTO'
,p_condition_element=>'P14_TIPO_ESTABLECIMIENTO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'ETDH'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(171096458701264616)
,p_event_id=>wwv_flow_api.id(171096375141264615)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P14_RESOLUCION_ETDH,P14_PROGRAMA,P14_NIVEL_FORMACION,P14_MODALIDAD_ETDH,P14_RESOLUCION_APROB_ETDH,P14_DURACION_MESES'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(171096655009264618)
,p_event_id=>wwv_flow_api.id(171096375141264615)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P14_PROGRAMA,P14_NIVEL_FORMACION,P14_MODALIDAD_ETDH,P14_RESOLUCION_APROB_ETDH,P14_DURACION_MESES,P14_RESOLUCION_ETDH'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(171096579433264617)
,p_event_id=>wwv_flow_api.id(171096375141264615)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P14_ESPECIALIDAD,P14_RESOLUCION_APROB_IE,P14_ES_SEDE'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(171096707699264619)
,p_event_id=>wwv_flow_api.id(171096375141264615)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P14_ESPECIALIDAD,P14_RESOLUCION_APROB_IE'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(172988954672488537)
,p_name=>'MOSTRAR FASE 2 '
,p_event_sequence=>50
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(172988641498488534)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172989050009488538)
,p_event_id=>wwv_flow_api.id(172988954672488537)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// Validar que se haya seleccionado un tipo de establecimiento',
'var tipo = apex.item("P14_TIPO_ESTABLECIMIENTO").getValue();',
'if (!tipo) {',
'    apex.message.showErrors([{',
'        type: "field",',
'        id: "P14_TIPO_ESTABLECIMIENTO",',
'        message: "Debe seleccionar un tipo de establecimiento antes de continuar."',
'    }]);',
'    return false;',
'}',
'',
'// Validar campos obligatorios de Fase 1',
'var camposFase1 = [',
'    "P14_NOMBRE_EE", "P14_NIT", "P14_CORREO", ',
'    "P14_TELEFONO", "P14_ZONA",',
'    "P14_DIRECCION", "P14_MUNICIPIO", "P14_TIPO_POBLACION",',
'    "P14_SECTOR"',
'];',
'',
'var errores = [];',
'for (var i = 0; i < camposFase1.length; i++) {',
'    var valor = apex.item(camposFase1[i]).getValue();',
'    if (!valor) {',
'        errores.push({',
'            type: "field",',
'            id: camposFase1[i],',
'            message: "Este campo es obligatorio."',
'        });',
'    }',
'}',
'',
'if (errores.length > 0) {',
'    apex.message.showErrors(errores);',
'    return false;',
'}',
'',
'// Cambiar fases',
'$("#fase1_region").hide();',
'$("#fase2_region").show();',
'',
unistr('// Mostrar/ocultar botones: ocultar Siguiente, mostrar Anterior (Guardar ya est\00E1 visible)'),
'$(".btn-siguiente").hide();',
'$(".btn-anterior").show();',
unistr('// El bot\00F3n Guardar ya estaba visible, no se toca'),
'',
'// Enfocar en el primer campo de la fase 2',
'var primerCampo = $("#fase2_region").find("input, select").first();',
'if (primerCampo.length) primerCampo.focus();'))
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(172989157782488539)
,p_name=>'MOSTRAR FASE 1'
,p_event_sequence=>60
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(172988713599488535)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172989237885488540)
,p_event_id=>wwv_flow_api.id(172989157782488539)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$("#fase2_region").hide();',
'$("#fase1_region").show();',
'',
'// Mostrar/ocultar botones: ocultar Anterior, mostrar Siguiente (Guardar sigue visible)',
'$(".btn-anterior").hide();',
'$(".btn-siguiente").show();',
'',
'// Opcional: hacer scroll al inicio',
'$("html, body").animate({ scrollTop: 0 }, 200);'))
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(172989352233488541)
,p_name=>'VISIBILIDAD INICIAL'
,p_event_sequence=>70
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172989462093488542)
,p_event_id=>wwv_flow_api.id(172989352233488541)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'var idEntidad = apex.item("P14_ID_ENTIDAD").getValue();',
'var esNuevo = !idEntidad || idEntidad === "";',
'',
'if (esNuevo) {',
'    // Nuevo: fase 1 visible, fase 2 oculta',
'    $("#fase1_region").show();',
'    $("#fase2_region").hide();',
'    // Mostrar botones: Siguiente y Guardar (Guardar permite guardar solo entidad base)',
'    $(".btn-siguiente").show();',
'    $(".btn-guardar").show();',
'    $(".btn-anterior").hide();',
'} else {',
unistr('    // Edici\00F3n: fase 1 visible, fase 2 oculta (para que el usuario decida ir a fase 2)'),
'    $("#fase1_region").show();',
'    $("#fase2_region").hide();',
'    // Mostrar botones: Siguiente y Guardar (Guardar permite guardar cambios sin pasar a fase 2)',
'    $(".btn-siguiente").show();',
'    $(".btn-guardar").show();',
'    $(".btn-anterior").hide();',
'}'))
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(174633937705593416)
,p_name=>'DA_MOSTRAR_PADRE'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P14_ES_SEDE'
,p_condition_element=>'P14_ES_SEDE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'S'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174634043415593417)
,p_event_id=>wwv_flow_api.id(174633937705593416)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P14_ID_IE_PADRE,P14_NOMBRE_SEDE'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174634101818593418)
,p_event_id=>wwv_flow_api.id(174633937705593416)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P14_ID_IE_PADRE,P14_NOMBRE_SEDE'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174634351451593420)
,p_event_id=>wwv_flow_api.id(174633937705593416)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P14_ID_IE_PADRE'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(173655863270440718)
,p_process_sequence=>45
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Eliminar Establecimiento'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    -- 1. Borramos dependencias de estructura (hijos directos)',
'    DELETE FROM IVDUE.IV_SEDE     WHERE ID_ENTIDAD = :P14_ID_ENTIDAD;',
'    DELETE FROM IVDUE.IV_LOCALIDAD WHERE ID_ENTIDAD = :P14_ID_ENTIDAD;',
'    DELETE FROM IVDUE.IV_ETDH     WHERE ID_ENTIDAD = :P14_ID_ENTIDAD;',
'    DELETE FROM IVDUE.IV_IE       WHERE ID_ENTIDAD = :P14_ID_ENTIDAD;',
'',
'    DELETE FROM IVDUE.IV_ENTIDAD_BASE',
'    WHERE ID_ENTIDAD = :P14_ID_ENTIDAD;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(173655762144440717)
,p_process_success_message=>'Eliminado Correctamente'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(167183448040031294)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_attribute_01=>'P14_PROGRAMA'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(173655762144440717)
,p_process_when=>'BTN_ELIMINAR'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(173655936336440719)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog guardar'
,p_attribute_01=>'P14_CREADOR_INFO'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(172988825806488536)
,p_process_when=>'BTN_GUARDAR'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172989976591488547)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar datos especificos'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    -- Inicializar variables de fase 2 con NULL',
'    :P14_PROGRAMA := NULL;',
'    :P14_RESOLUCION_ETDH := NULL;',
'    :P14_NIVEL_FORMACION := NULL;',
'    :P14_MODALIDAD_ETDH := NULL;',
'    :P14_RESOLUCION_APROB_ETDH := NULL;',
'    :P14_DURACION_MESES := NULL;',
'    :P14_ESPECIALIDAD := NULL;',
'    :P14_RESOLUCION_APROB_IE := NULL;',
'',
unistr('    -- Solo si es edici\00F3n'),
'    IF :P14_ID_ENTIDAD IS NOT NULL THEN',
'        -- Cargar datos de ETDH si existen',
'        BEGIN',
'            SELECT PROGRAMA, RESOLUCION, NIVEL_FORMACION, ',
'                   MODALIDAD_ETDH, RESOLUCION_APROBACION, DURACION_MESES',
'            INTO :P14_PROGRAMA, :P14_RESOLUCION_ETDH, :P14_NIVEL_FORMACION,',
'                 :P14_MODALIDAD_ETDH, :P14_RESOLUCION_APROB_ETDH, :P14_DURACION_MESES',
'            FROM IV_ETDH',
'            WHERE ID_ENTIDAD = :P14_ID_ENTIDAD;',
'        EXCEPTION WHEN NO_DATA_FOUND THEN',
'            NULL;',
'        END;',
'',
'        -- Cargar datos de IE/Centro Educativo si existen',
'        BEGIN',
'            SELECT ESPECIALIDAD, RESOLUCION_APROBACION',
'            INTO :P14_ESPECIALIDAD, :P14_RESOLUCION_APROB_IE',
'            FROM IV_IE',
'            WHERE ID_ENTIDAD = :P14_ID_ENTIDAD;',
'        EXCEPTION WHEN NO_DATA_FOUND THEN',
'            NULL;',
'        END;',
'    END IF;',
'    -- Inicializar campos de Sede',
'    :P14_ES_SEDE := ''N'';',
'    :P14_ID_IE_PADRE := NULL;',
'',
unistr('    -- Solo si es edici\00F3n'),
'    IF :P14_ID_IE_PADRE IS NULL AND :P14_ID_ENTIDAD IS NOT NULL THEN',
'        -- Cargar datos de Sede si existen',
'        BEGIN',
'            SELECT ID_IE_PADRE ',
'            INTO :P14_ID_IE_PADRE',
'            FROM IVDUE.IV_SEDE',
'            WHERE ID_ENTIDAD = :P14_ID_ENTIDAD;',
'            ',
unistr('            -- Si encontr\00F3 un padre, entonces es una sede'),
'            IF :P14_ID_IE_PADRE IS NOT NULL THEN',
'                :P14_ES_SEDE := ''S'';',
'            END IF;',
'        EXCEPTION WHEN NO_DATA_FOUND THEN',
'            NULL;',
'        END;',
'    END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172990230243488550)
,p_process_sequence=>50
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar datos entidad base'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
unistr('    -- Si es edici\00F3n (ID no nulo)'),
'    IF :P14_ID_ENTIDAD IS NOT NULL THEN',
'        BEGIN',
'            SELECT ',
'                e.NOMBRE_EE, ',
'                e.NIT, ',
'                e.CODIGO_DANE, ',
'                e.CORREO, ',
'                e.TELEFONO,',
'                e.ID_TIPO_POBLACION, ',
'                e.ZONA,',
unistr('                -- Convertir el ID num\00E9rico al texto que espera el LOV'),
'                CASE e.ID_TIPO_INSTITUCION',
'                    WHEN 1 THEN ''INSTITUCION EDUCATIVA''',
'                    WHEN 2 THEN ''CENTRO EDUCATIVO''',
'                    WHEN 3 THEN ''ETDH''',
'                END AS TIPO_ESTABLECIMIENTO,',
unistr('                -- Tambi\00E9n cargar la direcci\00F3n, municipio y sector desde IV_LOCALIDAD'),
'                l.DIRECCION,',
'                l.ID_MUNICIPIO,',
'                l.SECTOR',
'            INTO ',
'                :P14_NOMBRE_EE, ',
'                :P14_NIT, ',
'                :P14_CODIGO_DANE, ',
'                :P14_CORREO, ',
'                :P14_TELEFONO,',
'                :P14_TIPO_POBLACION, ',
'                :P14_ZONA,',
'                :P14_TIPO_ESTABLECIMIENTO,',
'                :P14_DIRECCION,',
'                :P14_MUNICIPIO,',
'                :P14_SECTOR',
'                :P14_CREADOR_INFO',
'            FROM IV_ENTIDAD_BASE e',
'            LEFT JOIN IV_LOCALIDAD l ON e.ID_ENTIDAD = l.ID_ENTIDAD',
'            WHERE e.ID_ENTIDAD = :P14_ID_ENTIDAD;',
'            ',
'        EXCEPTION WHEN NO_DATA_FOUND THEN',
'            NULL;',
'        END;',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
begin
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>156885887846173619
,p_default_application_id=>171
,p_default_id_offset=>0
,p_default_owner=>'IVDUE'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172987138023488519)
,p_process_sequence=>40
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Guardar'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_id_entidad       NUMBER;',
'    v_id_tipo_inst     NUMBER;',
'    v_id_usuario       NUMBER;',
'    v_dane_final       VARCHAR2(100);',
'    v_count            NUMBER;',
'        v_nombre_sede      VARCHAR2(200); ',
'',
'BEGIN',
'    ------------------------------------------------------------',
'    -- 1. USUARIO ACTUAL',
'    ------------------------------------------------------------',
'    BEGIN',
'        SELECT ID_USUARIO',
'        INTO v_id_usuario',
'        FROM IV_USUARIO',
'        WHERE UPPER(CORREO) = UPPER(:APP_USER)',
'          AND ESTADO = ''ACTIVO''',
'          AND ROWNUM = 1;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            raise_application_error(-20001, ''No existe usuario activo asociado a: '' || :APP_USER);',
'        WHEN TOO_MANY_ROWS THEN',
unistr('            raise_application_error(-20002, ''M\00FAltiples usuarios activos con ese correo.'');'),
'    END;',
'',
'    ------------------------------------------------------------',
'    -- 2. TIPO DE ESTABLECIMIENTO',
'    ------------------------------------------------------------',
'    CASE :P14_TIPO_ESTABLECIMIENTO',
'        WHEN ''INSTITUCION EDUCATIVA'' THEN v_id_tipo_inst := 1;',
'        WHEN ''CENTRO EDUCATIVO''      THEN v_id_tipo_inst := 2;',
'        WHEN ''ETDH''                  THEN v_id_tipo_inst := 3;',
unistr('        ELSE raise_application_error(-20003, ''Tipo de establecimiento inv\00E1lido.'');'),
'    END CASE;',
'',
'    ------------------------------------------------------------',
unistr('    -- 3. TIPO DE POBLACI\00D3N'),
'    ------------------------------------------------------------',
'    IF :P14_TIPO_POBLACION IS NULL THEN',
unistr('        raise_application_error(-20004, ''Debe seleccionar tipo de poblaci\00F3n.'');'),
'    END IF;',
'    SELECT COUNT(*) INTO v_count FROM IV_TIPO_POBLACION WHERE ID_TIPO_POBLACION = :P14_TIPO_POBLACION;',
'    IF v_count = 0 THEN',
unistr('        raise_application_error(-20005, ''Tipo de poblaci\00F3n inv\00E1lido.'');'),
'    END IF;',
'',
'    ------------------------------------------------------------',
unistr('    -- 4. MUNICIPIO Y DIRECCI\00D3N (obligatorios en fase 1)'),
'    ------------------------------------------------------------',
'    IF :P14_MUNICIPIO IS NULL THEN',
'        raise_application_error(-20006, ''Debe seleccionar el municipio.'');',
'    END IF;',
'    SELECT COUNT(*) INTO v_count FROM IV_MUNICIPIO WHERE ID_MUNICIPIO = :P14_MUNICIPIO;',
'    IF v_count = 0 THEN',
unistr('        raise_application_error(-20007, ''Municipio inv\00E1lido.'');'),
'    END IF;',
'    IF :P14_DIRECCION IS NULL THEN',
unistr('        raise_application_error(-20014, ''La direcci\00F3n es obligatoria.'');'),
'    END IF;',
'',
'    ------------------------------------------------------------',
'    -- 5. CAMPOS OBLIGATORIOS DE ENTIDAD_BASE',
'    ------------------------------------------------------------',
'    IF :P14_NOMBRE_EE IS NULL THEN raise_application_error(-20008, ''Nombre obligatorio.''); END IF;',
'    IF :P14_NIT IS NULL THEN raise_application_error(-20009, ''NIT obligatorio.''); END IF;',
'    IF :P14_CORREO IS NULL THEN raise_application_error(-20010, ''Correo obligatorio.''); END IF;',
'    IF :P14_ZONA IS NULL THEN raise_application_error(-20012, ''Zona obligatoria.''); END IF;',
unistr('    IF :P14_TELEFONO IS NULL THEN raise_application_error(-20019, ''Tel\00E9fono obligatorio.''); END IF;'),
'',
'    ------------------------------------------------------------',
unistr('    -- 6. C\00D3DIGO DANE (autogenerado para ETDH si est\00E1 vac\00EDo)'),
'    ------------------------------------------------------------',
'    IF :P14_TIPO_ESTABLECIMIENTO = ''ETDH'' AND :P14_CODIGO_DANE IS NULL THEN',
'        v_dane_final := ''ETDH-'' || TO_CHAR(SYSDATE, ''YYYYMMDDHH24MISS'');',
'    ELSE',
'        IF :P14_CODIGO_DANE IS NULL THEN',
unistr('            raise_application_error(-20015, ''C\00F3digo DANE obligatorio.'');'),
'        END IF;',
'        v_dane_final := TRIM(:P14_CODIGO_DANE);',
'    END IF;',
'',
'    ------------------------------------------------------------',
'    -- 7. VALIDAR DUPLICADOS (solo para nuevos)',
'    ------------------------------------------------------------',
'    IF :P14_ID_ENTIDAD IS NULL THEN',
'        SELECT COUNT(*) INTO v_count FROM IV_ENTIDAD_BASE WHERE TRIM(NIT) = TRIM(:P14_NIT);',
'        IF v_count > 0 THEN raise_application_error(-20016, ''NIT ya registrado.''); END IF;',
'',
'        SELECT COUNT(*) INTO v_count FROM IV_ENTIDAD_BASE WHERE TRIM(CODIGO_DANE) = TRIM(v_dane_final);',
unistr('        IF v_count > 0 THEN raise_application_error(-20017, ''C\00F3digo DANE ya registrado.''); END IF;'),
'    END IF;',
'',
'    ------------------------------------------------------------',
'    -- 8. GENERAR ID si es nuevo',
'    ------------------------------------------------------------',
'    IF :P14_ID_ENTIDAD IS NULL THEN',
'        SELECT SEQ_IV_ENTIDAD_BASE.NEXTVAL INTO v_id_entidad FROM DUAL;',
'    ELSE',
'        v_id_entidad := :P14_ID_ENTIDAD;',
'    END IF;',
'',
'    ------------------------------------------------------------',
'    -- 9. INSERT / UPDATE EN IV_ENTIDAD_BASE',
'    ------------------------------------------------------------',
'    IF :P14_ID_ENTIDAD IS NULL THEN',
'        INSERT INTO IV_ENTIDAD_BASE (',
'            ID_ENTIDAD, ID_TIPO_INSTITUCION, ID_USUARIO,',
'            NOMBRE_EE, NIT, CODIGO_DANE, CORREO, TELEFONO,',
'            ID_TIPO_POBLACION, FECHA_CREACION, ZONA',
'        ) VALUES (',
'            v_id_entidad, v_id_tipo_inst, v_id_usuario,',
'            UPPER(TRIM(:P14_NOMBRE_EE)), TRIM(:P14_NIT), v_dane_final,',
'            LOWER(TRIM(:P14_CORREO)), TRIM(:P14_TELEFONO),',
'            :P14_TIPO_POBLACION, SYSDATE,',
'            UPPER(TRIM(:P14_ZONA))',
'        );',
'    ELSE',
'        UPDATE IV_ENTIDAD_BASE SET',
'            ID_TIPO_INSTITUCION = v_id_tipo_inst,',
'            NOMBRE_EE = UPPER(TRIM(:P14_NOMBRE_EE)),',
'            NIT = TRIM(:P14_NIT),',
'            CODIGO_DANE = v_dane_final,',
'            CORREO = LOWER(TRIM(:P14_CORREO)),',
'            TELEFONO = TRIM(:P14_TELEFONO),',
'            ID_TIPO_POBLACION = :P14_TIPO_POBLACION,',
'            ZONA = UPPER(TRIM(:P14_ZONA)),',
unistr('            -- REGISTRO DE AUDITOR\00CDA '),
'            USUARIO_ACTUALIZA = v_id_usuario, ',
'            FECHA_ACTUALIZA = SYSDATE',
'        WHERE ID_ENTIDAD = v_id_entidad;',
'    END IF;',
'',
'    ------------------------------------------------------------',
unistr('    -- 10. INSERT / UPDATE EN IV_LOCALIDAD (con validaci\00F3n de SECTOR)'),
'    ------------------------------------------------------------',
'    IF :P14_SECTOR IS NULL THEN',
'        raise_application_error(-20013, ''El sector es obligatorio. Seleccione Oficial o No Oficial.'');',
'    END IF;',
'    IF UPPER(TRIM(:P14_SECTOR)) NOT IN (''OFICIAL'', ''NO OFICIAL'') THEN',
'        raise_application_error(-20029, ''El sector debe ser "Oficial" o "No Oficial".'');',
'    END IF;',
'',
'    MERGE INTO IV_LOCALIDAD L',
'    USING (SELECT v_id_entidad AS ID_ENTIDAD FROM DUAL) S',
'    ON (L.ID_ENTIDAD = S.ID_ENTIDAD)',
'    WHEN MATCHED THEN UPDATE SET',
'        DIRECCION = UPPER(TRIM(:P14_DIRECCION)),',
'        ID_MUNICIPIO = :P14_MUNICIPIO,',
'        SECTOR = UPPER(TRIM(:P14_SECTOR))',
'    WHEN NOT MATCHED THEN INSERT (',
'        ID_LOCALIDAD, ID_ENTIDAD, DIRECCION, ID_MUNICIPIO, SECTOR',
'    ) VALUES (',
'        SEQ_IV_LOCALIDAD.NEXTVAL, v_id_entidad,',
'        UPPER(TRIM(:P14_DIRECCION)), :P14_MUNICIPIO,',
'        UPPER(TRIM(:P14_SECTOR))',
'    );',
'',
'    ------------------------------------------------------------',
unistr('    -- 11. TABLA HIJA (seg\00FAn tipo) - SIN OBLIGATORIEDAD PARA ETDH'),
'    ------------------------------------------------------------',
'    IF v_id_tipo_inst = 3 THEN',
'        -- ETDH: todos los campos son opcionales (se permite NULL)',
'        -- Se actualiza o inserta con los valores que vengan del formulario (pueden ser NULL)',
'        MERGE INTO IV_ETDH E',
'        USING (SELECT v_id_entidad AS ID_ENTIDAD FROM DUAL) S',
'        ON (E.ID_ENTIDAD = S.ID_ENTIDAD)',
'        WHEN MATCHED THEN UPDATE SET',
'            RESOLUCION = UPPER(TRIM(:P14_RESOLUCION_ETDH)),',
'            PROGRAMA = UPPER(TRIM(:P14_PROGRAMA)),',
'            NIVEL_FORMACION = UPPER(TRIM(:P14_NIVEL_FORMACION)),',
'            MODALIDAD_ETDH = UPPER(TRIM(:P14_MODALIDAD_ETDH)),',
'            RESOLUCION_APROBACION = UPPER(TRIM(:P14_RESOLUCION_APROB_ETDH)),',
'            DURACION_MESES = :P14_DURACION_MESES',
'        WHEN NOT MATCHED THEN INSERT (',
'            ID_ENTIDAD, RESOLUCION, PROGRAMA, NIVEL_FORMACION,',
'            MODALIDAD_ETDH, RESOLUCION_APROBACION, DURACION_MESES',
'        ) VALUES (',
'            v_id_entidad,',
'            UPPER(TRIM(:P14_RESOLUCION_ETDH)),',
'            UPPER(TRIM(:P14_PROGRAMA)),',
'            UPPER(TRIM(:P14_NIVEL_FORMACION)),',
'            UPPER(TRIM(:P14_MODALIDAD_ETDH)),',
'            UPPER(TRIM(:P14_RESOLUCION_APROB_ETDH)),',
'            :P14_DURACION_MESES',
'        );',
'    ELSE',
'        -- IE / Centro Educativo (con NVL para conservar datos al editar)',
'        MERGE INTO IV_IE I',
'        USING (SELECT v_id_entidad AS ID_ENTIDAD FROM DUAL) S',
'        ON (I.ID_ENTIDAD = S.ID_ENTIDAD)',
'        WHEN MATCHED THEN UPDATE SET',
'            ESPECIALIDAD = UPPER(TRIM(NVL(:P14_ESPECIALIDAD, I.ESPECIALIDAD))),',
'            RESOLUCION_APROBACION = UPPER(TRIM(NVL(:P14_RESOLUCION_APROB_IE, I.RESOLUCION_APROBACION)))',
'        WHEN NOT MATCHED THEN INSERT (',
'            ID_ENTIDAD, ESPECIALIDAD, RESOLUCION_APROBACION',
'        ) VALUES (',
'            v_id_entidad,',
'            UPPER(TRIM(:P14_ESPECIALIDAD)),',
'            UPPER(TRIM(:P14_RESOLUCION_APROB_IE))',
'        );',
'    END IF;',
'    ------------------------------------------------------------',
unistr('    -- 11.5 GESTI\00D3N DE SEDE (Hijas)'),
'    ------------------------------------------------------------',
'  IF :P14_ES_SEDE = ''S'' THEN',
'    IF :P14_ID_IE_PADRE IS NULL THEN',
'        raise_application_error(-20030, ''Debe seleccionar el establecimiento Principal para esta sede.'');',
'    END IF;',
unistr('    -- Usar el nombre espec\00EDfico de la sede, o si est\00E1 vac\00EDo, usar el nombre de la entidad'),
'    v_nombre_sede := COALESCE(TRIM(:P14_NOMBRE_SEDE), TRIM(:P14_NOMBRE_EE));',
'    ',
'    MERGE INTO IVDUE.IV_SEDE S',
'    USING (SELECT v_id_entidad AS ID_ENTIDAD FROM DUAL) D',
'    ON (S.ID_ENTIDAD = D.ID_ENTIDAD)',
'    WHEN MATCHED THEN UPDATE SET',
'        ID_IE_PADRE = :P14_ID_IE_PADRE,',
'        NOMBRE = UPPER(v_nombre_sede)',
'    WHEN NOT MATCHED THEN INSERT (ID_ENTIDAD, ID_IE_PADRE, NOMBRE)',
'        VALUES (v_id_entidad, :P14_ID_IE_PADRE, UPPER(v_nombre_sede));',
'ELSE',
'    DELETE FROM IVDUE.IV_SEDE WHERE ID_ENTIDAD = v_id_entidad;',
'END IF;',
'    ------------------------------------------------------------',
'    -- 12. DEVOLVER ID y MENSAJE',
'    ------------------------------------------------------------',
'    :P14_ID_ENTIDAD := v_id_entidad;',
unistr('    apex_application.g_print_success_message := ''Instituci\00F3n registrada correctamente.'';'),
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        apex_error.add_error(',
'            p_message          => SQLERRM,',
'            p_display_location => apex_error.c_inline_in_notification',
'        );',
'        RAISE;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(172988825806488536)
);
null;
wwv_flow_api.component_end;
end;
/
