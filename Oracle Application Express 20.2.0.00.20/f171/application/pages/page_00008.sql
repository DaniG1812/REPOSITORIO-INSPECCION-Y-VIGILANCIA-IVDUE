prompt --application/pages/page_00008
begin
--   Manifest
--     PAGE: 00008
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
 p_id=>8
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'Editar circular'
,p_alias=>'EDITAR-CIRCULAR'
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
,p_last_upd_yyyymmddhh24miss=>'20260604031755'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(166448132685846592)
,p_plug_name=>'Editar '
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
 p_id=>wwv_flow_api.id(166453897512846701)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(166448132685846592)
,p_button_name=>'SAVE'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Aplicar cambios '
,p_button_position=>'REGION_TEMPLATE_CHANGE'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>'P8_ID_CIRCULAR'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(166452636403846701)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(166448132685846592)
,p_button_name=>'CANCEL'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Cancel'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:7:&SESSION.::&DEBUG.:::'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(166453438660846701)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(166448132685846592)
,p_button_name=>'DELETE'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Eliminar circular '
,p_button_position=>'REGION_TEMPLATE_DELETE'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>'P8_ID_CIRCULAR'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166448567005846592)
,p_name=>'P8_ID_CIRCULAR'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(166448132685846592)
,p_item_source_plug_id=>wwv_flow_api.id(166448132685846592)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Id Circular'
,p_source=>'ID_CIRCULAR'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_label_alignment=>'RIGHT'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166448963028846628)
,p_name=>'P8_NUM_TITULO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(166448132685846592)
,p_item_source_plug_id=>wwv_flow_api.id(166448132685846592)
,p_prompt=>unistr('T\00EDtulo')
,p_source=>'NUM_TITULO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>5
,p_cMaxlength=>150
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#:margin-top-md'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166449257715846646)
,p_name=>'P8_DESCRIPCION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(166448132685846592)
,p_item_source_plug_id=>wwv_flow_api.id(166448132685846592)
,p_prompt=>unistr('Descripci\00F3n')
,p_source=>'DESCRIPCION'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>2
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
 p_id=>wwv_flow_api.id(166449601288846664)
,p_name=>'P8_FECHA_EMISION'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(166448132685846592)
,p_item_source_plug_id=>wwv_flow_api.id(166448132685846592)
,p_prompt=>unistr('Fecha Emisi\00F3n')
,p_source=>'FECHA_EMISION'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_DATE_PICKER'
,p_cSize=>5
,p_cMaxlength=>255
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>wwv_flow_api.id(159480963561740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_04=>'button'
,p_attribute_05=>'N'
,p_attribute_07=>'NONE'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166450075618846682)
,p_name=>'P8_VIGENTE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(166448132685846592)
,p_item_source_plug_id=>wwv_flow_api.id(166448132685846592)
,p_prompt=>'Vigente'
,p_source=>'VIGENTE'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:S\00ED;S,No;N')
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166450454696846700)
,p_name=>'P8_ID_USUARIO_REGISTRA'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(166448132685846592)
,p_item_source_plug_id=>wwv_flow_api.id(166448132685846592)
,p_source=>'ID_USUARIO_REGISTRA'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175662425131630801)
,p_name=>'Eliminar circular'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(166453438660846701)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176180620619848926)
,p_event_id=>wwv_flow_api.id(175662425131630801)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CONFIRM'
,p_attribute_01=>unistr('\00BFEsta seguro que desea eliminar?')
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175662543944630802)
,p_event_id=>wwv_flow_api.id(175662425131630801)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_conteo_tramites NUMBER := 0;',
'BEGIN',
'    IF :P8_ID_CIRCULAR IS NOT NULL THEN',
'        ',
unistr('        -- 1. Validar si las novedades de esta circular tienen tr\00E1mites asociados'),
'        SELECT COUNT(1)',
'          INTO v_conteo_tramites',
'          FROM IV_TRAMITE t',
'          JOIN IV_NOVEDAD n ON t.ID_NOVEDAD = n.ID_NOVEDAD',
'         WHERE n.ID_CIRCULAR = :P8_ID_CIRCULAR;',
'',
'        IF v_conteo_tramites > 0 THEN',
unistr('            RAISE_APPLICATION_ERROR(-20001, ''No se puede eliminar la circular porque tiene tr\00E1mites asociados.'');'),
'        ELSE',
'            DELETE FROM IV_CIRCULAR',
'             WHERE ID_CIRCULAR = :P8_ID_CIRCULAR;',
'             ',
'            apex_application.g_print_success_message := ''Circular eliminada correctamente.'';',
'        END IF;',
'        ',
'    END IF;',
'END;'))
,p_attribute_02=>'P8_ID_CIRCULAR'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175662739039630804)
,p_event_id=>wwv_flow_api.id(175662425131630801)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CLOSE'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(176180145510848921)
,p_name=>'Actualizar circular'
,p_event_sequence=>30
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(166453897512846701)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176180232665848922)
,p_event_id=>wwv_flow_api.id(176180145510848921)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    UPDATE IV_CIRCULAR',
'    SET NUM_TITULO    = UPPER(:P8_NUM_TITULO),',
'        DESCRIPCION   = UPPER(:P8_DESCRIPCION),',
'        VIGENTE       = :P8_VIGENTE',
'    WHERE ID_CIRCULAR = :P8_ID_CIRCULAR; ',
'END;'))
,p_attribute_02=>'P8_ID_CIRCULAR,P8_NUM_TITULO,P8_DESCRIPCION,P8_VIGENTE,P8_ID_USUARIO_REGISTRA'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176180359382848923)
,p_event_id=>wwv_flow_api.id(176180145510848921)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CLOSE'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(176180472355848924)
,p_name=>'Cancelar'
,p_event_sequence=>40
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(166452636403846701)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176180510143848925)
,p_event_id=>wwv_flow_api.id(176180472355848924)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(166448132685846592)
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(166455415260846702)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(166448132685846592)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Editar circular'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(166455062953846702)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_api.id(166448132685846592)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Editar circular'
);
wwv_flow_api.component_end;
end;
/
