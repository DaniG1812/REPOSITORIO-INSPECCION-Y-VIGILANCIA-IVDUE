prompt --application/pages/page_00009
begin
--   Manifest
--     PAGE: 00009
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
 p_id=>9
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'novededes'
,p_alias=>'NOVEDEDES'
,p_page_mode=>'MODAL'
,p_step_title=>'NOVEDADES'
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
,p_last_upd_yyyymmddhh24miss=>'20260604021939'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(169774366702065150)
,p_plug_name=>'Editar'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'TABLE'
,p_query_table=>'IV_NOVEDAD'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(170974003037010449)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_api.id(169774366702065150)
,p_button_name=>'novedaHijo'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'AGREGAR SUBNOVEDAD'
,p_button_position=>'BODY'
,p_button_redirect_url=>'f?p=&APP_ID.:25:&SESSION.::&DEBUG.::P25_ID_NOVEDAD_PADRE,P25_ID_CIRCULAR:&P20_ID_NOVEDAD.,&P9_ID_CIRCULAR_1.'
,p_grid_new_row=>'Y'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(169780752523065282)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(169774366702065150)
,p_button_name=>'SAVE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'ACTUALIZAR'
,p_button_position=>'REGION_TEMPLATE_CHANGE'
,p_button_condition=>'P20_ID_NOVEDAD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(169779556542065281)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(169774366702065150)
,p_button_name=>'CANCEL'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'CANCELAR'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(169781193068065283)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_api.id(169774366702065150)
,p_button_name=>'CREATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'REGION_TEMPLATE_CREATE'
,p_button_condition=>'P20_ID_NOVEDAD'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(169780387540065282)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(169774366702065150)
,p_button_name=>'DELETE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'ELIMINAR'
,p_button_position=>'REGION_TEMPLATE_DELETE'
,p_button_redirect_url=>unistr('javascript:apex.confirm(''\00BFEsta seguro que desea borrar?'',''DELETE'');')
,p_button_execute_validations=>'N'
,p_button_condition=>'P20_ID_NOVEDAD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_api.create_page_branch(
 p_id=>wwv_flow_api.id(170719344123910744)
,p_branch_action=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(169774680527065151)
,p_name=>'P20_ID_NOVEDAD'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(169774366702065150)
,p_item_source_plug_id=>wwv_flow_api.id(169774366702065150)
,p_source=>'ID_NOVEDAD'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(169775008150065201)
,p_name=>'P9_ID_CIRCULAR_1'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(169774366702065150)
,p_item_source_plug_id=>wwv_flow_api.id(169774366702065150)
,p_source=>'ID_CIRCULAR'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(169775439391065227)
,p_name=>'P9_TIPO_NOVEDAD_1'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(169774366702065150)
,p_item_source_plug_id=>wwv_flow_api.id(169774366702065150)
,p_source=>'TIPO_NOVEDAD'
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
 p_id=>wwv_flow_api.id(169775761972065253)
,p_name=>'P9_ACTIVO_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(169774366702065150)
,p_item_source_plug_id=>wwv_flow_api.id(169774366702065150)
,p_source=>'ACTIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(169776196326065279)
,p_name=>'P9_ID_NOVEDAD_PADRE_1'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(169774366702065150)
,p_item_source_plug_id=>wwv_flow_api.id(169774366702065150)
,p_source=>'ID_NOVEDAD_PADRE'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175570711377785308)
,p_name=>'New'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(169779556542065281)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175570839990785309)
,p_event_id=>wwv_flow_api.id(175570711377785308)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(176178622266848906)
,p_name=>'New_1'
,p_event_sequence=>20
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(169774366702065150)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176178707127848907)
,p_event_id=>wwv_flow_api.id(176178622266848906)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CLOSE'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(169781985819065283)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(169774366702065150)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form novededes'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(169781542068065283)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_api.id(169774366702065150)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form novededes'
);
wwv_flow_api.component_end;
end;
/
