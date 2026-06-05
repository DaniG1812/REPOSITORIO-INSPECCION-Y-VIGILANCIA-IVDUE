prompt --application/pages/page_00043
begin
--   Manifest
--     PAGE: 00043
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
 p_id=>43
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'ASOCIAR REQUISITOS DEF'
,p_alias=>'ASOCIAR-REQUISITOS-DEF'
,p_page_mode=>'MODAL'
,p_step_title=>'ASOCIAR REQUISITOS DEF'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>'var htmldb_delete_message=''"DELETE_CONFIRM_MSG"'';'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260601072034'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(346384402296881508)
,p_plug_name=>'asociar'
,p_region_template_options=>'#DEFAULT#:js-dialog-size600x400'
,p_plug_template=>wwv_flow_api.id(159411735629740533)
,p_plug_display_sequence=>20
,p_plug_display_point=>'BODY'
,p_query_type=>'TABLE'
,p_query_table=>'IV_NOVEDAD_REQUISITO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175361312327098328)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(346384402296881508)
,p_button_name=>'SAVE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'REGION_TEMPLATE_CHANGE'
,p_button_condition=>'P43_ID_NOVEDAD_REQUISITO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_grid_new_row=>'Y'
,p_database_action=>'UPDATE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175360571061098328)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(346384402296881508)
,p_button_name=>'CANCEL'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Cancel'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175361701609098328)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_api.id(346384402296881508)
,p_button_name=>'CREATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'REGION_TEMPLATE_CREATE'
,p_button_condition=>'P43_ID_NOVEDAD_REQUISITO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175360924136098328)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(346384402296881508)
,p_button_name=>'DELETE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Delete'
,p_button_position=>'REGION_TEMPLATE_DELETE'
,p_button_redirect_url=>'javascript:apex.confirm(htmldb_delete_message,''DELETE'');'
,p_button_execute_validations=>'N'
,p_button_condition=>'P43_ID_NOVEDAD_REQUISITO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175362177784098328)
,p_name=>'P43_NEWCIR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(346384402296881508)
,p_prompt=>'SELECIONE LA CIRCULAR '
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NUM_TITULO AS display_value,',
'       ID_CIRCULAR AS return_value',
'FROM IV_CIRCULAR',
'ORDER BY NUM_TITULO'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175362505849098329)
,p_name=>'P43_NEWNOVE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(346384402296881508)
,p_prompt=>'SELECCIONE LA NOVEDAD'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    CASE',
'        WHEN LEVEL = 1',
'        THEN ''[ ID:'' || ID_NOVEDAD || '']   '' || TIPO_NOVEDAD',
'',
'        ELSE CHR(160)||CHR(160)||CHR(160)||',
'             CHR(160)||CHR(160)||CHR(160)||',
'             ''[ID:  '' || ID_NOVEDAD ||'']   '' || TIPO_NOVEDAD',
'    END AS display_value,',
'',
'    ID_NOVEDAD AS return_value',
'',
'FROM IV_NOVEDAD',
'',
'WHERE ID_CIRCULAR = :P43_NEWCIR',
'',
'START WITH ID_NOVEDAD_PADRE IS NULL',
'',
'CONNECT BY PRIOR ID_NOVEDAD = ID_NOVEDAD_PADRE',
'',
'ORDER SIBLINGS BY TIPO_NOVEDAD'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P43_NEWCIR'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175362987535098329)
,p_name=>'P43_ID_NOVEDAD'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(346384402296881508)
,p_item_source_plug_id=>wwv_flow_api.id(346384402296881508)
,p_prompt=>'INGRESE EL ID QUE APARECE EN LA NOVEDAD ejem [ID: XX)]'
,p_source=>'ID_NOVEDAD'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>wwv_flow_api.id(159480963561740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_03=>'right'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175363329640098330)
,p_name=>'P43_ID_REQUISITO'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(346384402296881508)
,p_item_source_plug_id=>wwv_flow_api.id(346384402296881508)
,p_prompt=>'Id Requisito'
,p_source=>'ID_REQUISITO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov_language=>'PLSQL'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'//*SELECT NOMBRE AS d, ID_REQUISITO AS r ',
'FROM IV_REQUISITO ',
'WHERE ACTIVO = ''Y''',
'  AND ID_REQUISITO NOT IN (',
'      SELECT ID_REQUISITO FROM IV_NOVEDAD_REQUISITO WHERE ID_NOVEDAD = :P43_NEWNOVE',
'  )',
'ORDER BY NOMBRE         */',
'select * from iv_requisito '))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P43_ID_NOVEDAD'
,p_ajax_items_to_submit=>'P43_ID_NOVEDAD'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480963561740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175363784482098330)
,p_name=>'P43_ID_NOVEDAD_REQUISITO'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(346384402296881508)
,p_item_source_plug_id=>wwv_flow_api.id(346384402296881508)
,p_prompt=>'Ingrese el ID_novedad_requisito '
,p_source=>'ID_NOVEDAD_REQUISITO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attribute_03=>'right'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(175365455097098331)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(346384402296881508)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form asociar'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(175365056951098331)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_api.id(346384402296881508)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form asociar'
);
wwv_flow_api.component_end;
end;
/
