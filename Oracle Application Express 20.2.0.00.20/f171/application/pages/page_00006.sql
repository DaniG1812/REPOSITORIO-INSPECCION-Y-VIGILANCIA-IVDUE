prompt --application/pages/page_00006
begin
--   Manifest
--     PAGE: 00006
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
 p_id=>6
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'CIRCULAR NUEVA'
,p_alias=>unistr('A\00D1ADIR-CIRCULAR')
,p_page_mode=>'MODAL'
,p_step_title=>'CIRCULAR'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>'var htmldb_delete_message=''"DELETE_CONFIRM_MSG"'';'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.form-container{',
'    max-width: 700px;',
'    margin: auto;',
'    padding: 30px;',
'    background: #ffffff;',
'    border-radius: 18px;',
'    box-shadow: 0 4px 15px rgba(0,0,0,0.1);',
'}',
'',
'.form-title{',
'    font-size: 28px;',
'    font-weight: bold;',
'    margin-bottom: 20px;',
'    color: #1d3557;',
'    text-align: center;',
'}',
'',
'.t-Form-fieldContainer{',
'    margin-bottom: 18px;',
'}',
'',
'.t-Form-label{',
'    font-weight: 600;',
'    color: #444;',
'}',
'',
'.t-Form-inputContainer input,',
'.t-Form-inputContainer select,',
'.t-Form-inputContainer textarea{',
'    border-radius: 10px !important;',
'    border: 1px solid #ccc !important;',
'    padding: 10px !important;',
'    transition: 0.3s;',
'}',
'',
'.t-Form-inputContainer input:focus,',
'.t-Form-inputContainer select:focus,',
'.t-Form-inputContainer textarea:focus{',
'    border-color: #457b9d !important;',
'    box-shadow: 0 0 5px rgba(69,123,157,0.4);',
'}',
'',
'.t-Button{',
'    border-radius: 10px !important;',
'    padding: 10px 20px !important;',
'    font-weight: bold;',
'}'))
,p_page_css_classes=>'form-container'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604025917'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(166257493738603183)
,p_plug_name=>unistr('A\00F1adir')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'TABLE'
,p_query_table=>'IV_CIRCULAR'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(166263547394603344)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(166257493738603183)
,p_button_name=>'CANCEL'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Cancel'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(166265164411603346)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_api.id(166257493738603183)
,p_button_name=>'CREATE'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'REGION_TEMPLATE_CREATE'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>'P6_ID_CIRCULAR_1'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166257701561603183)
,p_name=>'P6_ID_CIRCULAR_1'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(166257493738603183)
,p_item_source_plug_id=>wwv_flow_api.id(166257493738603183)
,p_item_default=>'SEQ_IV_CIRCULAR'
,p_item_default_type=>'SEQUENCE'
,p_source=>'ID_CIRCULAR'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166258113942603236)
,p_name=>'P6_NUM_TITULO_1'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(166257493738603183)
,p_item_source_plug_id=>wwv_flow_api.id(166257493738603183)
,p_prompt=>unistr('T\00EDtulo')
,p_source=>'NUM_TITULO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>5
,p_cMaxlength=>150
,p_field_template=>wwv_flow_api.id(159480963561740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166258436962603262)
,p_name=>'P6_DESCRIPCION_1'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(166257493738603183)
,p_item_source_plug_id=>wwv_flow_api.id(166257493738603183)
,p_prompt=>unistr('Descripci\00F3n')
,p_source=>'DESCRIPCION'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>200
,p_field_template=>wwv_flow_api.id(159480963561740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166258896912603289)
,p_name=>'P6_FECHA_EMISION_1'
,p_source_data_type=>'DATE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_api.id(166257493738603183)
,p_item_source_plug_id=>wwv_flow_api.id(166257493738603183)
,p_prompt=>'Fecha Emision'
,p_source=>'FECHA_EMISION'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_DATE_PICKER'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>wwv_flow_api.id(159480963561740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_04=>'button'
,p_attribute_05=>'N'
,p_attribute_07=>'NONE'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166259248851603315)
,p_name=>'P6_VIGENTE_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_api.id(166257493738603183)
,p_item_source_plug_id=>wwv_flow_api.id(166257493738603183)
,p_source=>'VIGENTE'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166259698211603342)
,p_name=>'P6_ID_USUARIO_REGISTRA_1'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_api.id(166257493738603183)
,p_item_source_plug_id=>wwv_flow_api.id(166257493738603183)
,p_source=>'ID_USUARIO_REGISTRA'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175370689406192431)
,p_name=>'New'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(166263547394603344)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175370771540192432)
,p_event_id=>wwv_flow_api.id(175370689406192431)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(176179414239848914)
,p_name=>'Guardar circular'
,p_event_sequence=>20
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(166265164411603346)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176179587257848915)
,p_event_id=>wwv_flow_api.id(176179414239848914)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    INSERT INTO IV_CIRCULAR (',
'        ID_CIRCULAR,',
'        NUM_TITULO,',
'        DESCRIPCION,',
'        FECHA_EMISION,',
'        VIGENTE,',
'        ID_USUARIO_REGISTRA',
'    ) VALUES (',
'        SEQ_IV_CIRCULAR.NEXTVAL,',
'        :P6_NUM_TITULO_1,',
'        :P6_DESCRIPCION_1,',
'        :P6_FECHA_EMISION_1,',
'        :P6_VIGENTE_1,',
'        :P6_ID_USUARIO_REGISTRA_1  ',
'    ); ',
'END;'))
,p_attribute_02=>'P6_NUM_TITULO_1,P6_DESCRIPCION_1,P6_FECHA_EMISION_1,P6_VIGENTE_1,P6_ID_USUARIO_REGISTRA_1'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176179637481848916)
,p_event_id=>wwv_flow_api.id(176179414239848914)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CLOSE'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(175186853517669917)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'OBTENER P6_ID_USUARIO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT id_usuario ',
'  INTO :P6_ID_USUARIO_REGISTRA_1 ',
'  FROM IV_USUARIO',
' WHERE UPPER(correo) = UPPER(:APP_USER)',
'   AND estado = ''ACTIVO'';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
