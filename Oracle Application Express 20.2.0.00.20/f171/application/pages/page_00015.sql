prompt --application/pages/page_00015
begin
--   Manifest
--     PAGE: 00015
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
 p_id=>15
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'reporte_test'
,p_alias=>'REPORTE-TEST'
,p_step_title=>'reporte_test'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_api.id(168615950105208577)
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260531134634'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(168039291536839272)
,p_plug_name=>'reporte_test'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159417342431740537)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT * FROM VISTA_REPORTE',
'WHERE ',
'    -- REGLA 1: Si el usuario es Administrador (1) o Superadmin (2), ve TODO',
'    EXISTS (',
'        SELECT 1 ',
'        FROM IV_USUARIO ',
'        WHERE TRIM(UPPER(CORREO)) = TRIM(UPPER(:APP_USER))',
'          AND ID_ROL IN (1, 2)',
'    )',
'    OR',
'    -- REGLA 2: Si es Funcionario, solo ve los registros de su propiedad',
'    (',
'        ID_USUARIO_RESPONSABLE = (',
'            SELECT ID_USUARIO ',
'            FROM IV_USUARIO ',
'            WHERE TRIM(UPPER(CORREO)) = TRIM(UPPER(:APP_USER))',
'        )',
'    )',
'/*SELECT * FROM VISTA_REPORTE',
'WHERE ',
'    -- REGLA 1: Si el usuario es Administrador o Superadmin, ve TODO',
'    EXISTS (',
'        SELECT 1 ',
'        FROM IV_USUARIO u',
'        JOIN IV_ROL r ON u.ID_ROL = r.ID_ROL',
'        WHERE UPPER(u.CORREO) = UPPER(:APP_USER)',
'          AND UPPER(r.NOMBRE) IN (''ADMINISTRADOR'', ''SUPERADMIN'')',
'    )',
'    OR',
'    -- REGLA 2: Si es Funcionario, solo ve los registros de su propiedad',
'    (',
'        ID_USUARIO_RESPONSABLE = (',
'            SELECT u.ID_USUARIO ',
'            FROM IV_USUARIO u ',
'            WHERE UPPER(u.CORREO) = UPPER(:APP_USER)',
'        )',
'    )*/'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_page_header=>'reporte_test'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(168039340534839272)
,p_name=>'reporte_test'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'N'
,p_download_formats=>'CSV:HTML:EMAIL:XLSX:PDF:RTF'
,p_owner=>'ADMIN_IVDUE'
,p_internal_uid=>168039340534839272
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168039788115839274)
,p_db_column_name=>'ID_ENTIDAD'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id Entidad'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168040148573839275)
,p_db_column_name=>'NOMBRE_EE'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Nombre Ee'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168040545902839275)
,p_db_column_name=>'SEDE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Sede'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168040983852839275)
,p_db_column_name=>'ESPECIALIDAD'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Especialidad'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168041341165839275)
,p_db_column_name=>'PROGRAMA'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Programa'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168041726148839275)
,p_db_column_name=>'DANE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Dane'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168042176781839276)
,p_db_column_name=>'NUM_RADICADO'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Num Radicado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168042506804839276)
,p_db_column_name=>'FECHA'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Fecha'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168042986181839276)
,p_db_column_name=>'MUNICIPIO'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Municipio'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168043349010839276)
,p_db_column_name=>'TIPO_POBLACION'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Tipo Poblacion'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168043719137839276)
,p_db_column_name=>'TIPO_INSTITUCION'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Tipo Institucion'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168044172438839277)
,p_db_column_name=>'SECTOR'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Sector'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168044508990839277)
,p_db_column_name=>'DIRECCION'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Direccion'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168044912673839277)
,p_db_column_name=>'ESTADO'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175026944806626309)
,p_db_column_name=>'ID_USUARIO_RESPONSABLE'
,p_display_order=>24
,p_column_identifier=>'O'
,p_column_label=>'Id Usuario Responsable'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175027084177626310)
,p_db_column_name=>'FUNCIONARIO_RESPONSABLE'
,p_display_order=>34
,p_column_identifier=>'P'
,p_column_label=>'Funcionario Responsable'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175027683516626316)
,p_db_column_name=>'FECHA_FINALIZADO'
,p_display_order=>44
,p_column_identifier=>'Q'
,p_column_label=>'Fecha Finalizado'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(168045717258840099)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1680458'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_ENTIDAD:NOMBRE_EE:SEDE:ESPECIALIDAD:PROGRAMA:DANE:NUM_RADICADO:FECHA:MUNICIPIO:TIPO_POBLACION:TIPO_INSTITUCION:SECTOR:DIRECCION:ESTADO:ID_USUARIO_RESPONSABLE:FUNCIONARIO_RESPONSABLE:FECHA_FINALIZADO'
);
wwv_flow_api.component_end;
end;
/
