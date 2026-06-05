prompt --application/pages/page_00011
begin
--   Manifest
--     PAGE: 00011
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
 p_id=>11
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'Novedades_tex'
,p_alias=>'NOVEDADES-TEX'
,p_step_title=>'Novedades_tex'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604043801'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(337183891323967460)
,p_plug_name=>'Report 1'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159417342431740537)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    LEVEL AS NIVEL,',
'',
'    LPAD('' '', (LEVEL - 1) * 4) ||',
'',
'    CASE ',
'        WHEN LEVEL = 1 ',
'        THEN '''' || TIPO_NOVEDAD',
'        ',
'       ELSE CHR(160)||CHR(160)||CHR(160)||',
'               CHR(160)||CHR(160)||CHR(160)||',
'                   ''   -> '' || TIPO_NOVEDAD',
'    END AS NOVEDAD,',
'',
'    ID_NOVEDAD,',
'    ACTIVO,',
'    ID_CIRCULAR,',
'    ID_NOVEDAD_PADRE',
'',
'FROM IV_NOVEDAD',
'',
'WHERE ID_CIRCULAR = :P11_CIRCULAR',
'',
'START WITH ID_NOVEDAD_PADRE IS NULL',
'',
'CONNECT BY PRIOR ID_NOVEDAD = ID_NOVEDAD_PADRE',
'',
'ORDER SIBLINGS BY TIPO_NOVEDAD'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'ID_CIRCULAR,P11_CIRCULAR'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_page_header=>'Report 1'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(337184269108967460)
,p_name=>'Report 1'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_LEFT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'C'
,p_download_formats=>'CSV:HTML:EMAIL:XLSX:PDF:RTF'
,p_detail_link=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P20_ID_NOVEDAD:#ID_NOVEDAD#'
,p_detail_link_text=>'<img src="#IMAGE_PREFIX#app_ui/img/icons/apex-edit-pencil.png" class="apex-edit-pencil" alt="">'
,p_owner=>'ADMIN_IVDUE'
,p_internal_uid=>337184269108967460
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170730119419120744)
,p_db_column_name=>'ID_CIRCULAR'
,p_display_order=>0
,p_column_identifier=>'A'
,p_column_label=>'Id Circular'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170716784794910718)
,p_db_column_name=>'ID_NOVEDAD'
,p_display_order=>10
,p_column_identifier=>'G'
,p_column_label=>'Id Novedad'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170716971077910720)
,p_db_column_name=>'ACTIVO'
,p_display_order=>30
,p_column_identifier=>'I'
,p_column_label=>'Activo'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170717087320910721)
,p_db_column_name=>'ID_NOVEDAD_PADRE'
,p_display_order=>40
,p_column_identifier=>'J'
,p_column_label=>'Id Novedad Padre'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170718523111910736)
,p_db_column_name=>'NIVEL'
,p_display_order=>50
,p_column_identifier=>'K'
,p_column_label=>'Nivel'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170718704010910738)
,p_db_column_name=>'NOVEDAD'
,p_display_order=>60
,p_column_identifier=>'M'
,p_column_label=>'Novedad'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(337185351398970899)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1707305'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_CIRCULAR:ID_TIPO_ACTIVO:ID_NOVEDAD_PADRE:NIVEL:NOVEDAD'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(170719166684910742)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(337183891323967460)
,p_button_name=>'New'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>wwv_flow_api.id(159481819047740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear Novedad '
,p_button_position=>'BODY'
,p_button_redirect_url=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-plus-square'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
);
wwv_flow_api.create_page_branch(
 p_id=>wwv_flow_api.id(170973958828010448)
,p_branch_action=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(170718824963910739)
,p_name=>'P11_CIRCULAR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(337183891323967460)
,p_prompt=>'Circular'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NUM_TITULO AS display_value, ',
'       ID_CIRCULAR AS return_value',
'  FROM IV_CIRCULAR',
' ORDER BY NUM_TITULO ASC'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(170718982686910740)
,p_name=>'New'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P11_CIRCULAR'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(170719078207910741)
,p_event_id=>wwv_flow_api.id(170718982686910740)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(337183891323967460)
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175571551976785316)
,p_name=>'REFRESCAR DESPUES MODAL'
,p_event_sequence=>20
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(337183891323967460)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175571665315785317)
,p_event_id=>wwv_flow_api.id(175571551976785316)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(337183891323967460)
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(170717778084910728)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'New'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
