prompt --application/pages/page_00028
begin
--   Manifest
--     PAGE: 00028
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
 p_id=>28
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'REQUISITOS'
,p_alias=>'EDITAR-REQUISITOS'
,p_step_title=>'editar requisitos '
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604045603'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(174336013036654005)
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
'WHERE n.ID_NOVEDAD = :P28_FILTRO_NOVEDAD',
'  AND r.ACTIVO = ''S'''))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P28_FILTRO_NOVEDAD'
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
 p_id=>wwv_flow_api.id(174336589851654010)
,p_report_id_item=>'P28_FILTRO_NOVEDAD'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_LEFT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'N'
,p_download_formats=>'CSV:HTML:EMAIL:XLSX:PDF:RTF'
,p_owner=>'ADMIN_IVDUE'
,p_internal_uid=>174336589851654010
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(174336636090654011)
,p_db_column_name=>'ACTIVO'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Activo'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(174336757031654012)
,p_db_column_name=>'ID_REQUISITO'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Id Requisito'
,p_column_type=>'NUMBER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(174336813402654013)
,p_db_column_name=>'NOMBRE'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Nombre'
,p_column_type=>'STRING'
,p_rpt_show_filter_lov=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(174336966762654014)
,p_db_column_name=>'ID_NOVEDAD_REQUISITO'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Id Novedad Requisito'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175029855556626338)
,p_db_column_name=>'TIPO_NOVEDAD'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Tipo Novedad'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175029958621626339)
,p_db_column_name=>'BTN_EDITAR'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Editar'
,p_column_link=>'f?p=&APP_ID.:24:&SESSION.::&DEBUG.:24:P24_ID_NOVEDAD_REQUISITO:#ID_NOVEDAD_REQUISITO#'
,p_column_linktext=>'<img src="#IMAGE_PREFIX#app_ui/img/icons/apex-edit-pencil.png" class="apex-edit-pencil" alt="">'
,p_column_type=>'STRING'
,p_security_scheme=>wwv_flow_api.id(168615404393170730)
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(174358055867958136)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1743581'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ACTIVO:ID_REQUISITO:NOMBRE:ID_NOVEDAD_REQUISITO:TIPO_NOVEDAD:BTN_EDITAR'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(175029542752626335)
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
 p_id=>wwv_flow_api.id(174336398572654008)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(174336013036654005)
,p_button_name=>'todosre'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'todos los requisitos '
,p_button_position=>'BODY'
,p_button_redirect_url=>'f?p=&APP_ID.:30:&SESSION.::&DEBUG.:::'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 ',
'FROM IV_USUARIO ',
'WHERE TRIM(UPPER(CORREO)) = TRIM(UPPER(:APP_USER))',
'  AND ID_ROL IN (1)'))
,p_button_condition_type=>'EXISTS'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(174336422684654009)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_api.id(174336013036654005)
,p_button_name=>'Newrequisito'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'+ Crear requisito '
,p_button_position=>'BODY'
,p_button_redirect_url=>'f?p=&APP_ID.:21:&SESSION.::&DEBUG.:::'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 ',
'FROM IV_USUARIO ',
'WHERE TRIM(UPPER(CORREO)) = TRIM(UPPER(:APP_USER))',
'  AND ID_ROL IN (1)'))
,p_button_condition_type=>'EXISTS'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175029791283626337)
,p_name=>'P28_FILTRO_CIRCULAR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(175029542752626335)
,p_prompt=>'Filtro Circular'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NUM_TITULO AS display_value,',
'ID_CIRCULAR AS return_value',
'FROM IV_CIRCULAR',
'ORDER BY NUM_TITULO'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione una Circular -'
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
 p_id=>wwv_flow_api.id(175030218459626342)
,p_name=>'P28_FILTRO_NOVEDAD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(175029542752626335)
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
'WHERE ID_CIRCULAR = :P28_FILTRO_CIRCULAR',
'START WITH ID_NOVEDAD_PADRE IS NULL',
'CONNECT BY PRIOR ID_NOVEDAD = ID_NOVEDAD_PADRE',
'ORDER SIBLINGS BY TIPO_NOVEDAD'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione una Novedad -'
,p_lov_cascade_parent_items=>'P28_FILTRO_CIRCULAR'
,p_ajax_items_to_submit=>'P28_FILTRO_CIRCULAR'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(174363474725999674)
,p_name=>'New'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P28NOVE_1'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174363890339999676)
,p_event_id=>wwv_flow_api.id(174363474725999674)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(174336013036654005)
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175030413460626344)
,p_name=>'Refrescar '
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P28_FILTRO_NOVEDAD'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175030508668626345)
,p_event_id=>wwv_flow_api.id(175030413460626344)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(174336013036654005)
);
wwv_flow_api.component_end;
end;
/
