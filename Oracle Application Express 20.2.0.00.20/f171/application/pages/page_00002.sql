prompt --application/pages/page_00002
begin
--   Manifest
--     PAGE: 00002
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
 p_id=>2
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'tarjetas'
,p_alias=>'TARJETAS'
,p_step_title=>'tarjetas'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* =========================================',
'   1. DASHBOARD HEADER (Tarjetas Superiores)',
'   ========================================= */',
'.dashboard-header {',
'  background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);',
'  border: 1px solid #e5e7eb;',
'  border-radius: 18px;',
'  padding: 24px;',
'  margin-bottom: 18px;',
'  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.06);',
'}',
'',
'.dashboard-title {',
'  display: flex;',
'  align-items: center;',
'  gap: 16px;',
'  margin-bottom: 20px;',
'}',
'',
'.dashboard-icon {',
'  width: 56px;',
'  height: 56px;',
'  border-radius: 16px;',
'  background: #e0f2fe;',
'  color: #0284c7;',
'  display: flex;',
'  align-items: center;',
'  justify-content: center;',
'  font-size: 26px;',
'}',
'',
'.dashboard-title h1 {',
'  margin: 0;',
'  font-size: 28px;',
'  font-weight: 800;',
'  color: #0f172a;',
'}',
'',
'.dashboard-title p {',
'  margin: 4px 0 0;',
'  color: #64748b;',
'  font-size: 14px;',
'}',
'',
'.dashboard-stats {',
'  display: grid;',
'  grid-template-columns: repeat(3, 1fr); ',
'  gap: 14px;',
'}',
'',
'.stat-card {',
'  background: #ffffff;',
'  border: 1px solid #e5e7eb;',
'  border-radius: 14px;',
'  padding: 14px;',
'  display: flex;',
'  align-items: center;',
'  gap: 12px;',
'}',
'',
'.stat-icon {',
'  width: 38px;',
'  height: 38px;',
'  border-radius: 999px;',
'  display: flex;',
'  align-items: center;',
'  justify-content: center;',
'  font-size: 17px;',
'}',
'',
'.stat-card strong {',
'  display: block;',
'  color: #0f172a;',
'  font-size: 14px;',
'}',
'',
'.stat-card p {',
'  margin: 2px 0 0;',
'  color: #64748b;',
'  font-size: 12px;',
'}',
'',
'@media (max-width: 900px) {',
'  .dashboard-stats { grid-template-columns: repeat(2, 1fr); }',
'}',
'',
'@media (max-width: 600px) {',
'  .dashboard-title { align-items: flex-start; }',
'  .dashboard-stats { grid-template-columns: 1fr; }',
'}',
'',
'/* =========================================',
'   2. FILTROS DASHBOARD (Inputs Superiores)',
'   ========================================= */',
'.filtros-dashboard .t-Form-fieldContainer { margin-bottom: 0 !important; }',
'',
'.filtros-dashboard .apex-item-text,',
'.filtros-dashboard .apex-item-select {',
'  border-radius: 12px !important;',
'  border: 1px solid #dbe2ea !important;',
'  min-height: 42px;',
'  box-shadow: none !important;',
'  transition: all .18s ease;',
'}',
'',
'.filtros-dashboard .apex-item-text:focus,',
'.filtros-dashboard .apex-item-select:focus {',
'  border-color: #3b82f6 !important;',
'  box-shadow: 0 0 0 3px rgba(59,130,246,.12) !important;',
'}',
'',
'.filtros-dashboard .t-Form-label {',
'  font-weight: 700;',
'  color: #334155;',
'  margin-bottom: 6px;',
'}',
'',
'.filtros-dashboard .apex-item-icon { color: #64748b; }',
'',
'@media (max-width: 768px) {',
'  .filtros-dashboard { padding: 14px; }',
'}',
'',
'/* =========================================',
unistr('   3. ESTILOS DE ESTADOS (P\00EDldoras/Badges)'),
'   ========================================= */',
'.estado {',
'    padding: 4px 10px;',
'    border-radius: 999px;',
'    font-weight: 700;',
'    font-size: 11px;',
'}',
'',
'.badge-gris { background-color: #6b7280 !important; color: white !important; }',
'.badge-naranja { background-color: #f97316 !important; color: white !important; }',
'.badge-amarillo { background-color: #facc15 !important; color: #1f2937 !important; }',
'.badge-azul { background-color: #3b82f6 !important; color: white !important; }',
'.badge-verde { background-color: #22c55e !important; color: white !important; }',
'',
'/* =========================================',
unistr('   4. REPORTE INTERACTIVO (Tabla de Tr\00E1mites)'),
'   ========================================= */',
'.a-IRR-header {',
'    background-color: #1f3c88 !important;',
'    color: #ffffff !important;',
'    border-bottom: none !important;',
'}',
'',
'.a-IRR-header a {',
'    color: #ffffff !important;',
'    font-weight: 600 !important;',
'}',
'',
'.a-IRR-table td {',
'    border-bottom: 1px solid #f1f5f9 !important;',
'    padding: 12px 16px !important;',
'    color: #334155 !important;',
'}',
'',
unistr('/* \00A1AQU\00CD ESTABA EL ERROR! Faltaba el punto y coma y la llave */'),
'.a-IRR-table tr:hover td {',
'    background-color: #f8fafc !important;',
'    transition: background-color 0.2s ease;',
'}',
'',
'/* =========================================',
'   5. TARJETAS (ESTILOS INTERNOS)',
'   ========================================= */',
'.card-apex-mini {',
'  margin-top: 12px;',
'  display: grid;',
'  gap: 8px;',
'}',
'',
'.info-line {',
'  display: flex;',
'  justify-content: space-between;',
'  gap: 12px;',
'  font-size: 13px;',
'}',
'',
'.info-label {',
'  color: #64748b;',
'  font-weight: 600;',
'}',
'',
'.info-value {',
'  color: #0f172a;',
'  font-weight: 600;',
'  text-align: right;',
'}',
'',
'/* =========================================',
'   TARJETA ESPECIAL "AGREGAR ENTIDAD"',
'   ========================================= */',
'',
'/* 1. Volver la tarjeta nativa de APEX invisible y ocultar su encabezado/botones */',
'.card-add-wrapper {',
'  border: none !important;',
'  background: transparent !important;',
'  box-shadow: none !important;',
'}',
'.card-add-wrapper .a-CardView-header,',
'.card-add-wrapper .a-CardView-actions { ',
'  display: none !important; ',
'} ',
'.card-add-wrapper .a-CardView-body { ',
'  padding: 0 !important; ',
'  height: 100% !important;',
'}',
'',
unistr('/* 2. Dibujar la l\00EDnea punteada y dar efecto hover */'),
'.card-add {',
'  height: 100%;',
'  min-height: 180px;',
'  border: 2px dashed #cbd5e1;',
'  border-radius: 18px;',
'  display: flex;',
'  flex-direction: column;',
'  justify-content: center;',
'  align-items: center;',
'  text-decoration: none;',
'  background: #fafafa;',
'  transition: all .2s ease;',
'}',
'.card-add:hover {',
'  background: #f1f5f9;',
'  border-color: #3b82f6;',
'  transform: translateY(-3px);',
'}',
'.add-icon {',
'  width: 56px;',
'  height: 56px;',
'  border-radius: 999px;',
'  background: #e2e8f0;',
'  color: #2563eb;',
'  font-size: 36px;',
'  font-weight: 800;',
'  display: flex;',
'  align-items: center;',
'  justify-content: center;',
'  margin-bottom: 12px;',
'}',
'.add-title {',
'  font-size: 17px;',
'  font-weight: 800;',
'  color: #0f172a;',
'}',
'/* =========================================',
unistr('   7. PERSONALIZACI\00D3N GRID APEX'),
'   ========================================= */',
'#tarjetas_dashboard .a-CardView-item {',
'  background: #ffffff !important;',
'  border: 1px solid #e5e7eb !important;',
'  border-radius: 18px !important;',
'  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.06) !important;',
'  overflow: hidden !important;',
'  transition: transform .18s ease, box-shadow .18s ease, border-color .18s ease !important;',
'  padding: 0 !important;',
'}',
'',
'#tarjetas_dashboard .a-CardView-item:hover {',
'  transform: translateY(-4px) !important;',
'  box-shadow: 0 14px 32px rgba(15, 23, 42, 0.12) !important;',
'  border-color: #cbd5e1 !important;',
'}',
'',
'#tarjetas_dashboard .a-CardView-header {',
'  padding: 18px 18px 14px 18px !important;',
'  border-bottom: 1px solid #f1f5f9 !important;',
'  background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%) !important;',
'}',
'',
'#tarjetas_dashboard .a-CardView-title {',
'  color: #0f172a !important;',
'  font-size: 16px !important;',
'  font-weight: 800 !important;',
'  line-height: 1.25 !important;',
'}',
'',
'#tarjetas_dashboard .a-CardView-subTitle {',
'  color: #64748b !important;',
'  font-size: 12px !important;',
'  margin-top: 4px !important;',
'}',
'',
'#tarjetas_dashboard .a-CardView-body {',
'  padding: 18px !important;',
'  background: #ffffff !important;',
'}',
'',
'',
'/* --- X DENTRO DEL BUSCADOR (CORREGIDO) --- */',
'',
unistr('/* 1. Anclamos la posici\00F3n al contenedor EXACTO del input, no al contenedor externo */'),
'.filtros-dashboard .t-Form-itemWrapper {',
'    position: relative !important;',
'}',
'',
'/* 2. Ajustamos la X para que flote perfectamente dentro del borde derecho */',
'.btn-limpiar-adentro {',
'    position: absolute !important;',
'    right: 12px !important;',
'    top: 50% !important;',
'    transform: translateY(-50%) !important;',
'    color: #94a3b8;',
'    cursor: pointer;',
'    z-index: 999 !important; /* Asegura que nada la tape */',
'    font-size: 16px;',
'    padding: 4px;',
'    transition: color 0.2s ease;',
'}',
'',
'/* 3. Color rojo al pasar el mouse */',
'.btn-limpiar-adentro:hover {',
'    color: #ef4444 !important; ',
'}',
'',
'/* 4. Mantenemos el espacio para que el texto no choque con la X */',
'.filtros-dashboard .apex-item-text {',
'    padding-right: 35px !important;',
'}',
'',
unistr('/* Mejora visual para los iconos de informaci\00F3n */'),
'.fa-info-circle {',
'    margin-left: 5px;',
'    font-size: 14px;',
'    transition: color 0.3s;',
'}',
'.fa-info-circle:hover {',
'    color: #1e40af !important;',
'}',
'',
''))
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_api.id(168615224396160285)
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604050732'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(158483526240821427)
,p_plug_name=>'Buscar y filtrar'
,p_region_css_classes=>'filtros-dashboard'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159390847293740517)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(159848590104404208)
,p_plug_name=>'Reporte'
,p_region_name=>'region_reporte'
,p_region_css_classes=>'cards_dashboard'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159417342431740537)
,p_plug_display_sequence=>30
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    t.NUMERO_RADICADO,',
'    e.NOMBRE_EE AS ESTABLECIMIENTO,',
'    m.NOMBRE AS MUNICIPIO,',
'    NVL(e.CODIGO_DANE, ''Sin DANE'') AS CODIGO_DANE,',
'    t.FECHA_SOLICITUD,',
'    NVL(t.ESTADO_TRAMITE, ''PENDIENTE'') AS ESTADO,',
'    NVL(t.ETAPA_ACTUAL, ''Sin iniciar'') AS ETAPA,',
'    ',
'    CASE TRIM(UPPER(t.ESTADO_TRAMITE))',
'        WHEN ''ACTIVO''     THEN ''badge-amarillo''',
'        WHEN ''FINALIZADO'' THEN ''badge-verde''',
'        ELSE ''badge-gris''',
'    END AS ESTADO_CSS,',
'    ',
'    CASE TRIM(UPPER(t.ESTADO_TRAMITE))',
unistr('        WHEN ''ACTIVO''     THEN ''Gestionar Tr\00E1mite'''),
unistr('        WHEN ''FINALIZADO'' THEN ''Ver Tr\00E1mite'''),
unistr('        ELSE ''Gestionar Tr\00E1mite'''),
'    END AS ACCION_TEXTO,',
'    ',
'    -- Columnas ocultas necesarias para el enlace APEX',
'    e.ID_ENTIDAD,',
'    t.ESTADO_TRAMITE AS ESTADO_PURO',
'FROM IV_TRAMITE t',
'JOIN IV_ENTIDAD_BASE e ON t.ID_ENTIDAD = e.ID_ENTIDAD',
'LEFT JOIN IV_LOCALIDAD l ON e.ID_ENTIDAD = l.ID_ENTIDAD',
'LEFT JOIN IV_MUNICIPIO m ON l.ID_MUNICIPIO = m.ID_MUNICIPIO',
'WHERE t.ID_USUARIO_RESPONSABLE = :P2_ID_USUARIO_ACTUAL',
'  AND ( :P2_ESTADO = ''TODOS'' OR :P2_ESTADO IS NULL ',
'        OR (:P2_ESTADO = ''ACTIVO'' AND t.ESTADO_TRAMITE = ''ACTIVO'')',
'        OR (:P2_ESTADO = ''FINALIZADO'' AND t.ESTADO_TRAMITE = ''FINALIZADO'') )',
'  AND ( :P2_BUSCAR IS NULL ',
unistr('        -- Las b\00FAsquedas ahora est\00E1n separadas para usar los \00EDndices'),
'        OR UPPER(e.NOMBRE_EE) LIKE ''%'' || UPPER(:P2_BUSCAR) || ''%''',
'        OR UPPER(m.NOMBRE) LIKE ''%'' || UPPER(:P2_BUSCAR) || ''%''',
'        OR UPPER(t.NUMERO_RADICADO) LIKE ''%'' || UPPER(:P2_BUSCAR) || ''%'' )',
'ORDER BY t.FECHA_SOLICITUD DESC',
'/*SELECT ',
'    t.NUMERO_RADICADO AS NUM_RADICADO,',
'    e.NOMBRE_EE AS ESTABLECIMIENTO,',
'    m.NOMBRE AS MUNICIPIO,',
unistr('    NVL(e.CODIGO_DANE, ''Sin DANE'') AS CODIGO_DANE, -- Aqu\00ED est\00E1 la columna DANE sola'),
'    t.FECHA_SOLICITUD,',
'    NVL(t.ESTADO_TRAMITE, ''PENDIENTE'') AS ESTADO,',
'    NVL(t.ETAPA_ACTUAL, ''Sin iniciar'') AS ETAPA,',
'    ',
'    CASE TRIM(UPPER(t.ESTADO_TRAMITE))',
'        WHEN ''ACTIVO''     THEN ''badge-amarillo''',
'        WHEN ''FINALIZADO'' THEN ''badge-verde''',
'        ELSE ''badge-gris''',
'    END AS ESTADO_CSS,',
'    ',
'    CASE TRIM(UPPER(t.ESTADO_TRAMITE))',
unistr('        WHEN ''ACTIVO''     THEN ''Gestionar Tr\00E1mite'''),
unistr('        WHEN ''FINALIZADO'' THEN ''Ver Tr\00E1mite'''),
unistr('        ELSE ''Gestionar Tr\00E1mite'''),
'    END AS ACCION_TEXTO,',
'    ',
'    APEX_PAGE.GET_URL(',
'        p_page => 26,',
'        p_items => ''P26_NUM_RADICADO,P26_NOMBRE_ENTIDAD,P26_ID_ENTIDAD,P26_ESTADO'',',
'        p_values => NVL(t.NUMERO_RADICADO, ''0'') || '','' || REPLACE(NVL(e.NOMBRE_EE, ''ND''), '','', ''\,'') || '','' || NVL(TO_CHAR(e.ID_ENTIDAD), ''0'') || '','' || NVL(t.ESTADO_TRAMITE, ''ND'')',
'    ) AS ACCION_URL',
'',
'FROM IV_TRAMITE t',
'JOIN IV_ENTIDAD_BASE e ON t.ID_ENTIDAD = e.ID_ENTIDAD',
'LEFT JOIN IV_LOCALIDAD l ON e.ID_ENTIDAD = l.ID_ENTIDAD',
'LEFT JOIN IV_MUNICIPIO m ON l.ID_MUNICIPIO = m.ID_MUNICIPIO',
'',
'WHERE t.ID_USUARIO_RESPONSABLE = :P2_ID_USUARIO_ACTUAL',
'  AND ( :P2_ESTADO = ''TODOS'' OR :P2_ESTADO IS NULL ',
'        OR (:P2_ESTADO = ''ACTIVO'' AND TRIM(UPPER(t.ESTADO_TRAMITE)) = ''ACTIVO'')',
'        OR (:P2_ESTADO = ''FINALIZADO'' AND TRIM(UPPER(t.ESTADO_TRAMITE)) = ''FINALIZADO'') )',
'  AND ( :P2_BUSCAR IS NULL ',
'        OR UPPER(e.NOMBRE_EE || '' '' || m.NOMBRE || '' '' || t.NUMERO_RADICADO) LIKE ''%'' || UPPER(:P2_BUSCAR) || ''%'' )',
'ORDER BY t.FECHA_SOLICITUD DESC*/'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P2_ESTADO,P2_ID_USUARIO_ACTUAL'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_required_role=>wwv_flow_api.id(168615224396160285)
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_document_header=>'APEX'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Reporte'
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
 p_id=>wwv_flow_api.id(170745810047685501)
,p_max_row_count=>'1000000'
,p_max_rows_per_page=>'20'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_show_display_row_count=>'Y'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF:RTF:EMAIL'
,p_owner=>'ADMIN_IVDUE'
,p_internal_uid=>170745810047685501
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170746725051685510)
,p_db_column_name=>'MUNICIPIO'
,p_display_order=>90
,p_column_identifier=>'B'
,p_column_label=>'Municipio'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(170747209477685515)
,p_db_column_name=>'ESTADO'
,p_display_order=>140
,p_column_identifier=>'C'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(171376127257038431)
,p_db_column_name=>'ESTADO_CSS'
,p_display_order=>260
,p_column_identifier=>'L'
,p_column_label=>'Estado Css'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173406985821939235)
,p_db_column_name=>'ESTABLECIMIENTO'
,p_display_order=>280
,p_column_identifier=>'AC'
,p_column_label=>'Establecimiento'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173407003110939236)
,p_db_column_name=>'ETAPA'
,p_display_order=>290
,p_column_identifier=>'AD'
,p_column_label=>'Etapa'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173407871196939244)
,p_db_column_name=>'ACCION_TEXTO'
,p_display_order=>340
,p_column_identifier=>'AI'
,p_column_label=>'Accion'
,p_column_link=>'f?p=&APP_ID.:26:&SESSION.::&DEBUG.:Y,:P26_NUM_RADICADO,P26_NOMBRE_ENTIDAD,P26_ID_ENTIDAD,P26_ESTADO:#NUMERO_RADICADO#,#ESTABLECIMIENTO#,#ID_ENTIDAD#,#ESTADO_PURO#'
,p_column_linktext=>'#ACCION_TEXTO#'
,p_allow_computations=>'N'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(174826119102600706)
,p_db_column_name=>'FECHA_SOLICITUD'
,p_display_order=>370
,p_column_identifier=>'AM'
,p_column_label=>'Fecha Solicitud'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175026100529626301)
,p_db_column_name=>'CODIGO_DANE'
,p_display_order=>380
,p_column_identifier=>'AN'
,p_column_label=>'Codigo Dane'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175027718774626317)
,p_db_column_name=>'NUMERO_RADICADO'
,p_display_order=>390
,p_column_identifier=>'AO'
,p_column_label=>'Numero Radicado'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175027838625626318)
,p_db_column_name=>'ID_ENTIDAD'
,p_display_order=>400
,p_column_identifier=>'AP'
,p_column_label=>'Id Entidad'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(175027934984626319)
,p_db_column_name=>'ESTADO_PURO'
,p_display_order=>410
,p_column_identifier=>'AQ'
,p_column_label=>'Estado Puro'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(170754675665686826)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1707547'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_display_rows=>20
,p_view_mode=>'REPORT'
,p_report_columns=>'MUNICIPIO:ESTADO:CODIGO_DANE:ESTABLECIMIENTO:ETAPA:ACCION_TEXTO:FECHA_SOLICITUD::NUMERO_RADICADO:ID_ENTIDAD:ESTADO_PURO'
,p_sort_column_1=>'ID_ENTIDAD'
,p_sort_direction_1=>'DESC'
,p_break_on=>'0:0:0:0:0'
,p_break_enabled_on=>'0:0:0:0:0'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(168620088612371724)
,p_plug_name=>'Header Dashboard'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159390847293740517)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="dashboard-header">',
'  <div class="dashboard-title">',
'    <div class="dashboard-icon"><span class="fa fa-bar-chart"></span></div>',
'    <div>',
unistr('      <h1>Resumen de Gesti\00F3n</h1>'),
unistr('      <p>Monitoreo de tr\00E1mites asignados</p>'),
'    </div>',
'  </div>',
'',
'  <div class="dashboard-stats" style="grid-template-columns: repeat(3, 1fr);">',
'    ',
'    <div class="stat-card">',
'      <div class="stat-icon" style="color: #3b82f6; background: #eff6ff;">',
'        <span class="fa fa-building-o"></span>',
'      </div>',
'      <div>',
'        <strong>&P2_TOTAL_INST.</strong>',
'        <p>Total instituciones</p>',
'      </div>',
'    </div>',
'',
'    <div class="stat-card">',
'      <div class="stat-icon" style="color: #d97706; background: #fef3c7;">',
'        <span class="fa fa-clock-o"></span>',
'      </div>',
'      <div>',
'        <strong>&P2_TOTAL_ACTIVOS.</strong>',
'        <p>Activos</p>',
'      </div>',
'    </div>',
'',
'    <div class="stat-card">',
'      <div class="stat-icon" style="color: #16a34a; background: #dcfce7;">',
'        <span class="fa fa-check-circle-o"></span>',
'      </div>',
'      <div>',
'        <strong>&P2_TOTAL_FIN.</strong>',
'        <p>Finalizados</p>',
'      </div>',
'    </div>',
'',
'  </div>',
'</div>'))
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(171373358529038403)
,p_plug_name=>'Tarjetas'
,p_region_name=>'tarjetas_dashboard'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159394061692740519)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH parametros AS (',
'    SELECT UPPER(TRIM(:P2_BUSCAR)) AS BUSCAR_UPPER,',
'           :P2_BUSCAR              AS BUSCAR_RAW,',
'           :P2_ID_USUARIO_ACTUAL   AS ID_USER',
'      FROM DUAL',
'),',
'datos_filtrados AS (',
'    SELECT v.ID_ENTIDAD,',
'           v.NOMBRE_EE,',
'           v.DANE,',
'           v.MUNICIPIO,',
'           v.ZONA,',
'           v.TIPO_INSTITUCION,',
'           v.NIT,',
'           v.FECHA_ACTUALIZA,',
'           v.EDITOR_CORREO,',
'           ',
'           (SELECT COUNT(*) ',
'              FROM IV_TRAMITE t ',
'             WHERE t.ID_ENTIDAD = v.ID_ENTIDAD ',
'               AND t.ID_USUARIO_RESPONSABLE = p.ID_USER) AS TOTAL_TRAMITES',
'               ',
'      FROM VISTA_TARJETAS v',
'      CROSS JOIN parametros p',
'     WHERE p.BUSCAR_RAW IS NULL',
'        OR (',
'            CASE',
'                WHEN UPPER(v.DANE) LIKE ''%'' || p.BUSCAR_UPPER || ''%'' THEN 1',
'                WHEN UPPER(v.NIT)  LIKE ''%'' || p.BUSCAR_UPPER || ''%'' THEN 1',
'                WHEN UPPER(v.NOMBRE_EE)        LIKE ''%'' || p.BUSCAR_UPPER || ''%'' THEN 1',
'                WHEN UPPER(v.MUNICIPIO)        LIKE ''%'' || p.BUSCAR_UPPER || ''%'' THEN 1',
'                WHEN UPPER(v.ZONA)             LIKE ''%'' || p.BUSCAR_UPPER || ''%'' THEN 1',
'                WHEN UPPER(v.TIPO_INSTITUCION) LIKE ''%'' || p.BUSCAR_UPPER || ''%'' THEN 1',
'                ELSE 0',
'            END = 1',
'           )',
')',
'SELECT ID_ENTIDAD, ',
'       NOMBRE_EE, ',
'       DANE, ',
'       MUNICIPIO, ',
'       ZONA, ',
'       TIPO_INSTITUCION, ',
'       NIT, ',
'       FECHA_ACTUALIZA, ',
'       EDITOR_CORREO, ',
'       NVL(TOTAL_TRAMITES, 0) AS TOTAL_TRAMITES,',
'       CASE WHEN NVL(TOTAL_TRAMITES, 0) > 0 THEN '''' ELSE ''u-hidden'' END AS CLASE_MOSTRAR_CONTADOR,',
'       '''' AS CLASE_TARJETA, ',
'       '''' AS CLASE_BOTON, ',
'       '''' AS CLASE_NORMAL, ',
'       ''u-hidden'' AS CLASE_AGREGAR, ',
'       1 AS ORDEN',
'  FROM datos_filtrados',
'UNION ALL',
'SELECT -1, ''Agregar Entidad'', NULL, NULL, NULL, NULL, NULL, TO_DATE(NULL), NULL, 0, ''u-hidden'', ''card-add-wrapper'', ''u-hidden'', ''u-hidden'', '''', 0 ',
'  FROM DUAL',
'ORDER BY ORDEN ASC, FECHA_ACTUALIZA DESC NULLS LAST, NOMBRE_EE ASC'))
,p_optimizer_hint=>'20'
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_ajax_items_to_submit=>'P2_BUSCAR,P2_ID_USUARIO_ACTUAL'
,p_plug_query_num_rows=>15
,p_plug_query_num_rows_type=>'SET'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_show_total_row_count=>true
);
wwv_flow_api.create_card(
 p_id=>wwv_flow_api.id(171373490512038404)
,p_region_id=>wwv_flow_api.id(171373358529038403)
,p_layout_type=>'GRID'
,p_component_css_classes=>'&CLASE_TARJETA.'
,p_title_adv_formatting=>false
,p_title_column_name=>'NOMBRE_EE'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'DANE'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>true
,p_second_body_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="&CLASE_NORMAL.">',
'    <div class="card-apex-mini">',
'        <div class="info-line"><span class="info-label">Municipio</span><span class="info-value">&MUNICIPIO.</span></div>',
'        <div class="info-line"><span class="info-label">Zona</span><span class="info-value">&ZONA.</span></div>',
unistr('        <div class="info-line"><span class="info-label">Tipo Instituci\00F3n</span><span class="info-value">&TIPO_INSTITUCION.</span></div>'),
unistr('        <div class="info-line"><span class="info-label">Actualizaci\00F3n</span>'),
'            <span class="info-value" style="display:inline-flex; align-items:center; gap:6px;">',
'                &FECHA_ACTUALIZA.',
unistr('                <span class="fa fa-info-circle" style="color:#3b82f6; cursor:help; font-size:14px;" title="\00DAltima edici\00F3n por: &EDITOR_CORREO."></span>'),
'            </span>',
'        </div>',
'',
'        <div class="&CLASE_MOSTRAR_CONTADOR." style="margin-top: 8px; padding: 4px; background-color: #eff6ff; color: #1d4ed8; border-radius: 4px; text-align: center; font-size: 12px; font-weight: bold;">',
unistr('            <span class="fa fa-folder-open-o"></span> Tienes &TOTAL_TRAMITES. tr\00E1mite(s) aqu\00ED'),
'        </div>',
'    </div>',
'</div>',
'',
'<div class="&CLASE_AGREGAR.">',
'    <a class="card-add" href="f?p=&APP_ID.:14:&SESSION.::&DEBUG.::P14_ID_ENTIDAD:">',
'        <div class="add-icon">+</div>',
'        <div class="add-title">Agregar Entidad</div>',
'    </a>',
'</div>'))
,p_icon_source_type=>'STATIC_CLASS'
,p_icon_css_classes=>'fa-building-o'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_api.create_card_action(
 p_id=>wwv_flow_api.id(175028070276626320)
,p_card_id=>wwv_flow_api.id(171373490512038404)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>10
,p_label=>'Editar'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:14:&SESSION.::&DEBUG.::P14_ID_ENTIDAD:&ID_ENTIDAD.'
,p_button_display_type=>'ICON'
,p_icon_css_classes=>'fa-pencil'
,p_action_css_classes=>'&CLASE_BOTON.'
,p_is_hot=>false
);
wwv_flow_api.create_card_action(
 p_id=>wwv_flow_api.id(175028194623626321)
,p_card_id=>wwv_flow_api.id(171373490512038404)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>20
,p_label=>unistr('Nuevo Tr\00E1mite')
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.::P3_ID_ENTIDAD,P3_NOMBRE_ENTIDAD:&ID_ENTIDAD.,&NOMBRE_EE.'
,p_button_display_type=>'TEXT'
,p_action_css_classes=>'&CLASE_BOTON.'
,p_is_hot=>true
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(171374161430038411)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(158483526240821427)
,p_button_name=>'BTN_CAMBIAR_VISTA'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>wwv_flow_api.id(159481819047740585)
,p_button_image_alt=>'Cambiar Vista'
,p_button_position=>'BELOW_BOX'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-th-large'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(170748294745685525)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(159848590104404208)
,p_button_name=>'BTN_NUEVA_ENTIDAD'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>wwv_flow_api.id(159481819047740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear Establecimiento'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:14:&SESSION.::&DEBUG.:14::'
,p_icon_css_classes=>'fa-plus-square'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(173405020699939216)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(159848590104404208)
,p_button_name=>'BTN_REFRESH_DASHBOARD'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481021459740582)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Refrescar'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_icon_css_classes=>'fa-refresh'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(173656672898440726)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(171373358529038403)
,p_button_name=>'TARJETASREFRESH'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481021459740582)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Tarjetasrefresh'
,p_button_position=>'TOP_AND_BOTTOM'
,p_icon_css_classes=>'fa-refresh'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168620129434371725)
,p_name=>'P2_TOTAL_INST'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(158483526240821427)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168620273555371726)
,p_name=>'P2_TOTAL_ACTIVOS'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(158483526240821427)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168620455064371728)
,p_name=>'P2_TOTAL_FIN'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(158483526240821427)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171373530114038405)
,p_name=>'P2_BUSCAR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(158483526240821427)
,p_prompt=>'Buscar'
,p_post_element_text=>unistr('<i class="fa fa-times btn-limpiar-adentro" onclick="$s(''P2_BUSCAR'', ''''); apex.page.submit(''LIMPIAR'');" title="Limpiar b\00FAsqueda"></i>')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171374054921038410)
,p_name=>'P2_MODO_VISTA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(158483526240821427)
,p_item_default=>'REPORTE'
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171374646336038416)
,p_name=>'P2_ESTADO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(158483526240821427)
,p_item_default=>'TODOS'
,p_prompt=>'Estado'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC:Todos;TODOS,Activos;ACTIVO,Finalizados;FINALIZADO'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--radioButtonGroup'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'4'
,p_attribute_02=>'NONE'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(173403703540939203)
,p_name=>'P2_ID_USUARIO_ACTUAL'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(158483526240821427)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(173405285425939218)
,p_name=>'P2_REFRESH'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(159848590104404208)
,p_item_default=>'Y'
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(173656961225440729)
,p_name=>'P2_REFRESHTARJETAS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(171373358529038403)
,p_item_default=>'Y'
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(171374229837038412)
,p_name=>'Alternar Vistas'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(171374161430038411)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.component_end;
end;
/
begin
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>156885887846173619
,p_default_application_id=>171
,p_default_id_offset=>0
,p_default_owner=>'IVDUE'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(171374399095038413)
,p_event_id=>wwv_flow_api.id(171374229837038412)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'let modoActual = apex.item("P2_MODO_VISTA").getValue();',
'',
'if (modoActual === "REPORTE") {',
'    // Cambiar a TARJETAS',
'    apex.item("P2_MODO_VISTA").setValue("TARJETAS");',
'    $("#region_reporte").hide();',
'    $("#tarjetas_dashboard").fadeIn();',
'    $("#P2_BUSCAR_CONTAINER").fadeIn();',
'    $("#P2_ESTADO_CONTAINER").hide();   ',
'    $("#BTN_CAMBIAR_VISTA .t-Button-label").text("Ver Reporte Normal");',
'    $("#BTN_CAMBIAR_VISTA .t-Icon").removeClass("fa-th-large").addClass("fa-table");',
'} else {',
'    // Cambiar a REPORTE',
'    apex.item("P2_MODO_VISTA").setValue("REPORTE");',
'    $("#tarjetas_dashboard").hide();',
'    $("#P2_BUSCAR_CONTAINER").hide();',
'    $("#region_reporte").fadeIn();',
'    $("#P2_ESTADO_CONTAINER").show();   ',
'    $("#BTN_CAMBIAR_VISTA .t-Button-label").text("Ver Tarjetas");',
'    $("#BTN_CAMBIAR_VISTA .t-Icon").removeClass("fa-table").addClass("fa-th-large");',
'}'))
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(171374429767038414)
,p_name=>'Ocultar Tarjetas por defecto'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(171374511081038415)
,p_event_id=>wwv_flow_api.id(171374429767038414)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('// 1. Leemos qu\00E9 vista dej\00F3 el usuario guardada en la sesi\00F3n de APEX'),
'let modoGuardado = apex.item("P2_MODO_VISTA").getValue();',
'',
'// 2. Si el usuario estaba viendo las Tarjetas, mantenemos esa vista activa',
'if (modoGuardado === "TARJETAS") {',
'    $("#region_reporte").hide();',
'    $("#tarjetas_dashboard").show();',
'    $("#P2_BUSCAR_CONTAINER").show();',
'    ',
unistr('    // Ajustamos el texto e \00EDcono del bot\00F3n para que coincida'),
'    $("#BTN_CAMBIAR_VISTA .t-Button-label").text("Ver Reporte Normal");',
'    $("#BTN_CAMBIAR_VISTA .t-Icon").removeClass("fa-th-large").addClass("fa-table");',
'',
unistr('// 3. Si estaba en REPORTE (o la p\00E1gina est\00E1 abriendo por primera vez)'),
'} else {',
'    $("#tarjetas_dashboard").hide();',
'    $("#P2_BUSCAR_CONTAINER").hide();',
'    $("#region_reporte").show();',
'    ',
unistr('    // Ajustamos el texto e \00EDcono del bot\00F3n para que coincida'),
'    $("#BTN_CAMBIAR_VISTA .t-Button-label").text("Ver Tarjetas");',
'    $("#BTN_CAMBIAR_VISTA .t-Icon").removeClass("fa-table").addClass("fa-th-large");',
'}'))
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(173656069014440720)
,p_name=>'Refrescar al cerrar dialogo'
,p_event_sequence=>30
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(171373358529038403)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(173656110446440721)
,p_event_id=>wwv_flow_api.id(173656069014440720)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(159848590104404208)
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(173656201368440722)
,p_name=>'Refrescar para reporte interactivo'
,p_event_sequence=>40
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(159848590104404208)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(173656369209440723)
,p_event_id=>wwv_flow_api.id(173656201368440722)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(159848590104404208)
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(174634938550593426)
,p_name=>'Refrescar al cerrar modal 14'
,p_event_sequence=>50
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(171373358529038403)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174635008379593427)
,p_event_id=>wwv_flow_api.id(174634938550593426)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(174828923469600734)
,p_name=>'Refrescar Reporte por Estado'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_ESTADO'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174829098128600735)
,p_event_id=>wwv_flow_api.id(174828923469600734)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(159848590104404208)
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(168620526599371729)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'CARGAR_METRICAS_HEADER'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_id_usuario NUMBER;',
'BEGIN',
'    -- Obtener el ID del usuario actual',
'    BEGIN',
'        SELECT ID_USUARIO INTO v_id_usuario',
'        FROM IV_USUARIO',
'        WHERE UPPER(CORREO) = UPPER(:APP_USER);',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            v_id_usuario := NULL;',
'    END;',
'',
'    IF v_id_usuario IS NOT NULL THEN',
'        ',
unistr('        --Total de instituciones (distintas) donde el usuario tiene tr\00E1mites'),
'        SELECT COUNT(DISTINCT ID_ENTIDAD) INTO :P2_TOTAL_INST',
'        FROM IV_TRAMITE',
'        WHERE ID_USUARIO_RESPONSABLE = v_id_usuario;',
'',
unistr('        -- Tr\00E1mites activos '),
'        SELECT COUNT(*) INTO :P2_TOTAL_ACTIVOS',
'        FROM IV_TRAMITE',
'        WHERE UPPER(ESTADO_TRAMITE) = ''ACTIVO''',
'          AND ID_USUARIO_RESPONSABLE = v_id_usuario;',
'',
unistr('        -- Tr\00E1mites finalizados '),
'        SELECT COUNT(*) INTO :P2_TOTAL_FIN',
'        FROM IV_TRAMITE',
'        WHERE UPPER(ESTADO_TRAMITE) = ''FINALIZADO''',
'          AND ID_USUARIO_RESPONSABLE = v_id_usuario;',
'          ',
'    ELSE',
'        :P2_TOTAL_INST := 0;',
'        :P2_TOTAL_ACTIVOS := 0;',
'        :P2_TOTAL_FIN := 0;',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(173403890758939204)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar ID Usuario Actual'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT ID_USUARIO',
'    INTO :P2_ID_USUARIO_ACTUAL',
'    FROM IV_USUARIO',
'    WHERE UPPER(CORREO) = UPPER(:APP_USER);',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        :P2_ID_USUARIO_ACTUAL := NULL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(173405126295939217)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Recargar dashboard'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
unistr('    -- Limpiar cach\00E9 de la p\00E1gina actual para forzar recarga'),
'    apex_util.clear_page_cache(p_page_id => 2);',
'    ',
unistr('    -- Forzar la recarga completa de la p\00E1gina'),
'    :P2_REFRESH := ''Y'';',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(173405020699939216)
);
wwv_flow_api.component_end;
end;
/
