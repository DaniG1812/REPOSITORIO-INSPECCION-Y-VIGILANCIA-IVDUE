prompt --application/pages/page_00038
begin
--   Manifest
--     PAGE: 00038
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
 p_id=>38
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>unistr('DISE\00D1AR')
,p_alias=>unistr('DISE\00D1AR')
,p_step_title=>unistr('DISE\00D1AR')
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604043909'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(175190165683669950)
,p_plug_name=>'Asociar Nuevo Requisito'
,p_region_template_options=>'#DEFAULT#:js-dialog-autoheight:js-dialog-size600x400'
,p_plug_template=>wwv_flow_api.id(159411735629740533)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(175625389588156009)
,p_plug_name=>'Eliminar'
,p_region_name=>'dialog_eliminar'
,p_region_template_options=>'#DEFAULT#:js-dialog-autoheight:js-dialog-size480x320'
,p_plug_template=>wwv_flow_api.id(159411735629740533)
,p_plug_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_source=>unistr('\00BFEst\00E1 seguro de que desea eliminar este requisito? Esta acci\00F3n no se puede deshacer.')
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(349653883591952295)
,p_plug_name=>'Report_requi'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159417342431740537)
,p_plug_display_sequence=>30
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    r.NOMBRE,',
'    nr.ID_NOVEDAD_REQUISITO,',
'    r.ID_REQUISITO,',
'    r.ACTIVO,',
'    n.TIPO_NOVEDAD,',
'    ''Editar'' AS BTN_EDITAR',
'FROM IV_REQUISITO r',
'INNER JOIN IV_NOVEDAD_REQUISITO nr ',
'    ON r.ID_REQUISITO = nr.ID_REQUISITO',
'INNER JOIN IV_NOVEDAD n ',
'    ON nr.ID_NOVEDAD = n.ID_NOVEDAD',
'WHERE n.ID_NOVEDAD = :P38_FILTRO_NOVEDAD',
'  AND r.ACTIVO = ''S'''))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P38_FILTRO_NOVEDAD'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_document_header=>'APEX'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Report_requi'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(349654460406952300)
,p_report_id_item=>'P38_FILTRO_NOVEDAD'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_LEFT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'N'
,p_download_formats=>'CSV:HTML:EMAIL:XLSX:PDF:RTF'
,p_owner=>'ADMIN_IVDUE'
,p_internal_uid=>349654460406952300
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175319583592298298)
,p_db_column_name=>'ACTIVO'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Activo'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175319900452298299)
,p_db_column_name=>'ID_REQUISITO'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Id Requisito'
,p_column_type=>'NUMBER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175320357359298300)
,p_db_column_name=>'NOMBRE'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Nombre'
,p_column_type=>'STRING'
,p_rpt_show_filter_lov=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175320790348298300)
,p_db_column_name=>'ID_NOVEDAD_REQUISITO'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Id Novedad Requisito'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175321114853298300)
,p_db_column_name=>'TIPO_NOVEDAD'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Tipo Novedad'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175321559274298300)
,p_db_column_name=>'BTN_EDITAR'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Eliminar'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<span class="fa fa-trash-o" style="color:red; cursor:pointer;" ',
'onclick="apex.item(''P38_ID_ELIMINAR'').setValue(''#ID_NOVEDAD_REQUISITO#''); $(''#dialog_eliminar'').dialog(''open'');">',
'</span>'))
,p_column_type=>'STRING'
,p_security_scheme=>wwv_flow_api.id(168615404393170730)
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(349675926423256426)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1753219'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ACTIVO:ID_REQUISITO:NOMBRE:ID_NOVEDAD_REQUISITO:TIPO_NOVEDAD:BTN_EDITAR'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(350347413307924625)
,p_plug_name=>unistr('Filtros de B\00FAsqueda')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>25
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175367721081192402)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(175190165683669950)
,p_button_name=>'BTN_GUARDAR_REQUISITO'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--primary'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>unistr('Guardar Asociaci\00F3n')
,p_button_position=>'BELOW_BOX'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175625497602156010)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(175625389588156009)
,p_button_name=>'Cancelar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Cancelar'
,p_button_position=>'BELOW_BOX'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175625549359156011)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(175625389588156009)
,p_button_name=>'Aceptar'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Aceptar'
,p_button_position=>'BELOW_BOX'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175187925271669928)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_api.id(349653883591952295)
,p_button_name=>'BTN_AGREGAR_REQUISITO'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>wwv_flow_api.id(159481819047740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Asociar'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-paperclip'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175189666951669945)
,p_name=>'P38_URL_MODAL'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(350347413307924625)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175318456541298294)
,p_name=>'P38_FILTRO_CIRCULAR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(350347413307924625)
,p_prompt=>'Filtro Circular'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NUM_TITULO AS display_value, ',
'       ID_CIRCULAR AS return_value',
'  FROM IV_CIRCULAR',
' ORDER BY NUM_TITULO ASC'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione una Circular -'
,p_lov_cascade_parent_items=>'P38_URL_MODAL'
,p_ajax_items_to_submit=>'P38_URL_MODAL'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175318856113298295)
,p_name=>'P38_FILTRO_NOVEDAD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(350347413307924625)
,p_prompt=>'Filtro Novedad'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
unistr('    -- Nivel 1: Sin sangr\00EDa'),
'    -- Nivel 2 o superior: Agregamos 6 espacios no separables y un punto',
'    CASE ',
'        WHEN LEVEL = 1 THEN TIPO_NOVEDAD',
unistr('        ELSE CHR(160)||CHR(160)||CHR(160)||CHR(160)||CHR(160)||CHR(160) || ''\2022 '' || TIPO_NOVEDAD'),
'    END AS display_value,',
'    ID_NOVEDAD AS return_value',
'FROM IV_NOVEDAD',
'WHERE ID_CIRCULAR = :P38_FILTRO_CIRCULAR',
'START WITH ID_NOVEDAD_PADRE IS NULL',
'CONNECT BY PRIOR ID_NOVEDAD = ID_NOVEDAD_PADRE',
'ORDER SIBLINGS BY TIPO_NOVEDAD'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione una Novedad -'
,p_lov_cascade_parent_items=>'P38_FILTRO_CIRCULAR'
,p_ajax_items_to_submit=>'P38_FILTRO_CIRCULAR'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175367622314192401)
,p_name=>'P38_NUEVO_REQUISITO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(175190165683669950)
,p_prompt=>'Nombre'
,p_display_as=>'NATIVE_SHUTTLE'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOMBRE AS d, ID_REQUISITO AS r ',
'FROM IV_REQUISITO req',
'WHERE req.ACTIVO = ''S''',
'  AND NOT EXISTS (',
'      SELECT 1 ',
'      FROM IV_NOVEDAD_REQUISITO asoc',
'      WHERE asoc.ID_NOVEDAD = :P38_FILTRO_NOVEDAD',
'        AND asoc.ID_REQUISITO = req.ID_REQUISITO',
'  )',
'ORDER BY NOMBRE'))
,p_lov_cascade_parent_items=>'P38_FILTRO_NOVEDAD'
,p_ajax_items_to_submit=>'P38_FILTRO_NOVEDAD'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>5
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'ALL'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175624567948156001)
,p_name=>'P38_ID_ELIMINAR'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(350347413307924625)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175324042371298305)
,p_name=>'Refrescar '
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P38_FILTRO_NOVEDAD'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175324591769298305)
,p_event_id=>wwv_flow_api.id(175324042371298305)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(349653883591952295)
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175368037650192405)
,p_name=>'New_2'
,p_event_sequence=>40
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(175187925271669928)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175368123348192406)
,p_event_id=>wwv_flow_api.id(175368037650192405)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_OPEN_REGION'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(175190165683669950)
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175368958240192414)
,p_event_id=>wwv_flow_api.id(175368037650192405)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P38_NUEVO_REQUISITO'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175368295976192407)
,p_name=>'Guardar_y_Refrescar'
,p_event_sequence=>50
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(175367721081192402)
,p_condition_element=>'P38_NUEVO_REQUISITO'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175368374290192408)
,p_event_id=>wwv_flow_api.id(175368295976192407)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_ids apex_t_varchar2;',
'BEGIN',
unistr('    -- Separamos el string en una colecci\00F3n (array)'),
'    l_ids := apex_string.split(:P38_NUEVO_REQUISITO, '':'');',
'',
unistr('    -- Iteramos sobre la colecci\00F3n'),
'    FOR i IN 1..l_ids.count LOOP',
'        INSERT INTO IV_NOVEDAD_REQUISITO (',
'            ID_NOVEDAD_REQUISITO, ',
'            ID_NOVEDAD, ',
'            ID_REQUISITO',
'        ) VALUES (',
'            SEQ_IV_NOVEDAD_REQUISITO.NEXTVAL, ',
'            :P38_FILTRO_NOVEDAD, ',
'            TO_NUMBER(l_ids(i))',
'        );',
'    END LOOP;',
'END;'))
,p_attribute_02=>'P38_FILTRO_NOVEDAD, P38_NUEVO_REQUISITO'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175368419023192409)
,p_event_id=>wwv_flow_api.id(175368295976192407)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLOSE_REGION'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(175190165683669950)
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175368792136192412)
,p_event_id=>wwv_flow_api.id(175368295976192407)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(349653883591952295)
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175368827161192413)
,p_event_id=>wwv_flow_api.id(175368295976192407)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P38_NUEVO_REQUISITO'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175625616152156012)
,p_name=>'Ejecutar borrado'
,p_event_sequence=>60
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(175625549359156011)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175625790244156013)
,p_event_id=>wwv_flow_api.id(175625616152156012)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM IV_NOVEDAD_REQUISITO ',
'    WHERE ID_NOVEDAD_REQUISITO = :P38_ID_ELIMINAR;',
'END;'))
,p_attribute_02=>'P38_ID_ELIMINAR'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175625875320156014)
,p_event_id=>wwv_flow_api.id(175625616152156012)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLOSE_REGION'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(175625389588156009)
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175625991084156015)
,p_event_id=>wwv_flow_api.id(175625616152156012)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(349653883591952295)
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175626094176156016)
,p_event_id=>wwv_flow_api.id(175625616152156012)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P38_ID_ELIMINAR'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(176028580068548331)
,p_name=>'New'
,p_event_sequence=>70
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(349653883591952295)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176028608669548332)
,p_event_id=>wwv_flow_api.id(176028580068548331)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(349653883591952295)
);
wwv_flow_api.component_end;
end;
/
