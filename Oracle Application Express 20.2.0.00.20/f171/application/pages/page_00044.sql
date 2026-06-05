prompt --application/pages/page_00044
begin
--   Manifest
--     PAGE: 00044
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
 p_id=>44
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'COPIA21CREARREQUISITO'
,p_alias=>'COPIA21CREARREQUISITO'
,p_page_mode=>'MODAL'
,p_step_title=>'REQUISITO'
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
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604020148'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(346400980097163691)
,p_plug_name=>'Crear'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'TABLE'
,p_query_table=>'IV_REQUISITO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175389843234515073)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(346400980097163691)
,p_button_name=>'CANCEL'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Cancel'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175391029627515074)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_api.id(346400980097163691)
,p_button_name=>'CREATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear'
,p_button_position=>'REGION_TEMPLATE_CREATE'
,p_button_condition=>'P44_ID_REQUISITO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_api.create_page_branch(
 p_id=>wwv_flow_api.id(176029291386548338)
,p_branch_name=>'Cerrar al terminar'
,p_branch_action=>'f?p=&APP_ID.:30:&SESSION.::&DEBUG.:44::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175391433524515074)
,p_name=>'P44_ID_REQUISITO'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(346400980097163691)
,p_item_source_plug_id=>wwv_flow_api.id(346400980097163691)
,p_item_default=>'SEQ_IV_REQUISITO'
,p_item_default_type=>'SEQUENCE'
,p_source=>'ID_REQUISITO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175391868618515075)
,p_name=>'P44_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(346400980097163691)
,p_item_source_plug_id=>wwv_flow_api.id(346400980097163691)
,p_prompt=>'NOMBRE DEL REQUISITO '
,p_source=>'NOMBRE'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>300
,p_field_template=>wwv_flow_api.id(159480963561740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175392271835515075)
,p_name=>'P44_ACTIVO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(346400980097163691)
,p_item_source_plug_id=>wwv_flow_api.id(346400980097163691)
,p_item_default=>'S'
,p_prompt=>'ACTIVO'
,p_source=>'ACTIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>unistr('STATIC:S\00ED;S,No;N')
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'1'
,p_attribute_02=>'NONE'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175372418127192449)
,p_name=>'New'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(175389843234515073)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175372554932192450)
,p_event_id=>wwv_flow_api.id(175372418127192449)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(176029198261548337)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(346400980097163691)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Procesar Requisito'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Requisito Guardado'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(175393588767515076)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_api.id(346400980097163691)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form requisitos '
);
wwv_flow_api.component_end;
end;
/
