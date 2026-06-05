prompt --application/pages/page_00013
begin
--   Manifest
--     PAGE: 00013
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
 p_id=>13
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'Tree Page'
,p_alias=>'TREE-PAGE'
,p_step_title=>'Tree Page'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260520123811'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(169446566524186807)
,p_plug_name=>'ARBOL_NOVEDADES'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_01'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- Nivel 1: Circulares',
'SELECT ',
'    ''C-'' || c.ID_CIRCULAR AS node_id,',
'    NULL                  AS parent_id,',
'    c.NUM_TITULO          AS node_name,',
'    ''CIRCULAR''            AS node_type,',
'    ''f?p=&APP_ID.:10:&SESSION.::&DEBUG.::P10_ID_CIRCULAR:'' ',
'        || c.ID_CIRCULAR AS link',
'FROM IV_CIRCULAR c',
'',
'UNION ALL',
'',
'-- Nivel 2: Novedades principales',
'SELECT ',
'    ''N-'' || n.ID_NOVEDAD  AS node_id,',
'    ''C-'' || n.ID_CIRCULAR AS parent_id,',
'    n.TIPO_NOVEDAD        AS node_name,',
'    ''NOVEDAD''             AS node_type,',
'    ''f?p=&APP_ID.:20:&SESSION.::&DEBUG.::P20_ID_NOVEDAD:'' ',
'        || n.ID_NOVEDAD AS link',
'FROM IV_NOVEDAD n',
'WHERE n.ID_NOVEDAD_PADRE IS NULL',
'',
'UNION ALL',
'',
'-- Nivel 3: Subnovedades',
'SELECT ',
'    ''S-'' || sn.ID_NOVEDAD AS node_id,',
'    ''N-'' || sn.ID_NOVEDAD_PADRE AS parent_id,',
'    sn.TIPO_NOVEDAD       AS node_name,',
'    ''SUBNOVEDAD''          AS node_type,',
'    ''f?p=&APP_ID.:20:&SESSION.::&DEBUG.::P20_ID_NOVEDAD:'' ',
'        || sn.ID_NOVEDAD AS link',
'FROM IV_NOVEDAD sn',
'WHERE sn.ID_NOVEDAD_PADRE IS NOT NULL',
'',
'UNION ALL',
'',
'-- Nivel 4: Requisitos asociados a cada novedad',
'SELECT ',
'    ''R-'' || r.ID_REQUISITO AS node_id,',
'    ''N-'' || nr.ID_NOVEDAD  AS parent_id,',
'    r.NOMBRE               AS node_name,',
'    ''REQUISITO''            AS node_type,',
'    ''f?p=&APP_ID.:30:&SESSION.::&DEBUG.::P30_ID_REQUISITO:'' ',
'        || r.ID_REQUISITO AS link',
'FROM IV_REQUISITO r',
'JOIN IV_NOVEDAD_REQUISITO nr',
'    ON r.ID_REQUISITO = nr.ID_REQUISITO',
'ORDER BY node_id;',
''))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_JSTREE'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_02=>'S'
,p_attribute_04=>'N'
,p_attribute_08=>'a-Icon'
,p_attribute_09=>'icon-tree-folder'
,p_attribute_10=>'NODE_NAME'
,p_attribute_13=>'NODE_ID'
,p_attribute_14=>'PARENT_ID'
,p_attribute_16=>'NULL'
,p_attribute_20=>'NODE_ID'
,p_attribute_21=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P20_ID_NOVEDAD,P9_ID_CIRCULAR_1:&P20_ID_NOVEDAD.,&P9_ID_CIRCULAR_1.'
,p_attribute_23=>'SQL'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(170715497421910705)
,p_plug_name=>'REQUISITOS '
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159417342431740537)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_01'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    nr.ID_NOVEDAD_REQUISITO,',
'    r.ID_REQUISITO,',
'    r.NOMBRE AS REQUISITO',
'FROM IV_NOVEDAD_REQUISITO nr',
'JOIN IV_REQUISITO r',
'    ON r.ID_REQUISITO = nr.ID_REQUISITO',
'WHERE nr.ID_NOVEDAD = :P20_ID_NOVEDAD'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_document_header=>'APEX'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'REQUISITOS '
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
 p_id=>wwv_flow_api.id(170715538314910706)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF:RTF:EMAIL'
,p_owner=>'ADMIN_IVDUE'
,p_internal_uid=>170715538314910706
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170715607934910707)
,p_db_column_name=>'ID_NOVEDAD_REQUISITO'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Id Novedad Requisito'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170715768655910708)
,p_db_column_name=>'ID_REQUISITO'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Id Requisito'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170715825927910709)
,p_db_column_name=>'REQUISITO'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Requisito'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(170721621058954753)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1707217'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_NOVEDAD_REQUISITO:ID_REQUISITO:REQUISITO'
);
wwv_flow_api.component_end;
end;
/
