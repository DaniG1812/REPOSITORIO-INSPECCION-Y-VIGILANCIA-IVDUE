prompt --application/pages/page_00042
begin
--   Manifest
--     PAGE: 00042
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
 p_id=>42
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'MODAL ELIMINACION'
,p_alias=>'MODAL-ELIMINACION'
,p_page_mode=>'MODAL'
,p_step_title=>'REQUISITO'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260601043316'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(175188312129669932)
,p_plug_name=>'Eliminar'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_source=>unistr('\00BFEst\00E1 seguro de que desea remover este requisito de la novedad? Esta acci\00F3n no elimina el requisito del sistema, solo rompe la asociaci\00F3n.')
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175188605204669935)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(175188312129669932)
,p_button_name=>'CANCEL'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Cancelar'
,p_button_position=>'BELOW_BOX'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175188902168669938)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(175188312129669932)
,p_button_name=>'BTN_ELIMINAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481021459740582)
,p_button_image_alt=>'Eliminar'
,p_button_position=>'BELOW_BOX'
,p_icon_css_classes=>'fa-trash-o'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175188454511669933)
,p_name=>'P42_ID_NOVEDAD_REQUISITO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(175188312129669932)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175188790028669936)
,p_name=>'New'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(175188605204669935)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175188886332669937)
,p_event_id=>wwv_flow_api.id(175188790028669936)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(175189073957669939)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Borrar Asociaci\00F3n')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM IV_NOVEDAD_REQUISITO ',
'    WHERE ID_NOVEDAD_REQUISITO = :P42_ID_NOVEDAD_REQUISITO;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(175188902168669938)
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(175189173246669940)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Cerrar Modal'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(175188902168669938)
);
wwv_flow_api.component_end;
end;
/
