prompt --application/pages/page_00016
begin
--   Manifest
--     PAGE: 00016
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
 p_id=>16
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>unistr('Gesti\00F3n de Funcionarios')
,p_alias=>unistr('GESTI\00D3N-DE-FUNCIONARIOS')
,p_step_title=>unistr('Gesti\00F3n de Funcionarios')
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_api.id(168615404393170730)
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260602170556'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(168791663477012052)
,p_plug_name=>'Report 1'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159417342431740537)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select',
'    u.ID_USUARIO,',
'    u.NOMBRE,',
'    u.APELLIDO,',
'    u.CORREO,',
'    r.NOMBRE as ROL,',
'    u.ESTADO,',
'    u.FECHA_CREACION',
'from IVDUE.IV_USUARIO u',
'join IVDUE.IV_ROL r',
'    on r.ID_ROL = u.ID_ROL',
'where r.NOMBRE = ''Funcionario''',
'order by u.NOMBRE'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_page_header=>'Report 1'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(168792032485012052)
,p_name=>'Report 1'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'C'
,p_download_formats=>'CSV:HTML:EMAIL:XLSX:PDF:RTF'
,p_detail_link=>'f?p=&APP_ID.:17:&SESSION.::&DEBUG.:RP:P17_ID_USUARIO:\#ID_USUARIO#\'
,p_detail_link_text=>'<span aria-label="Edit"><span class="fa fa-edit" aria-hidden="true" title="Edit"></span></span>'
,p_owner=>'ADMIN_IVDUE'
,p_internal_uid=>168792032485012052
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168792109715012053)
,p_db_column_name=>'ID_USUARIO'
,p_display_order=>0
,p_column_identifier=>'A'
,p_column_label=>'Id Usuario'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168792570223012053)
,p_db_column_name=>'FECHA_CREACION'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Fecha Creacion'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168617813857371702)
,p_db_column_name=>'NOMBRE'
,p_display_order=>12
,p_column_identifier=>'E'
,p_column_label=>'Nombre'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168617962724371703)
,p_db_column_name=>'APELLIDO'
,p_display_order=>22
,p_column_identifier=>'F'
,p_column_label=>'Apellido'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168618041343371704)
,p_db_column_name=>'CORREO'
,p_display_order=>32
,p_column_identifier=>'G'
,p_column_label=>'Correo'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168618277914371706)
,p_db_column_name=>'ESTADO'
,p_display_order=>52
,p_column_identifier=>'H'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168618511318371709)
,p_db_column_name=>'ROL'
,p_display_order=>62
,p_column_identifier=>'I'
,p_column_label=>'Rol'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(168797467962054165)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1687975'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_USUARIO:FECHA_CREACION:NOMBRE:APELLIDO:CORREO:ESTADO:ROL'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(168793893056012053)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(168791663477012052)
,p_button_name=>'CREAR'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:17:&SESSION.::&DEBUG.:17'
);
wwv_flow_api.component_end;
end;
/
