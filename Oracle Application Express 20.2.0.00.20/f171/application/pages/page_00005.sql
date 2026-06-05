prompt --application/pages/page_00005
begin
--   Manifest
--     PAGE: 00005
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
 p_id=>5
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'circulares'
,p_alias=>'CIRCULARES'
,p_step_title=>'circulares'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* ==========================================',
unistr('   ESTILO DE LA FECHA (Igual al T\00EDtulo)'),
'   ========================================== */',
'.card-custom-date {',
'    font-size: 16px !important;',
'    font-weight: 700 !important;',
unistr('    color: #1d3557 !important; /* Mismo color azul oscuro de tus t\00EDtulos */'),
'    letter-spacing: -0.3px;',
'}',
'',
'/* Contenedor del cuerpo para alinear la fecha y el estado */',
'.card-body-container {',
'    display: flex;',
'    align-items: center;',
'    justify-content: space-between;',
'    margin-top: 10px;',
'    padding-top: 10px;',
unistr('    border-top: 1px dashed #e2e8f0; /* L\00EDnea divisoria sutil */'),
'}',
'',
'/* ==========================================',
'   BADGES DE VIGENCIA (Activa / Inactiva)',
'   ========================================== */',
'.status-badge {',
'    display: inline-flex;',
'    align-items: center;',
'    gap: 6px;',
'    padding: 4px 12px;',
'    border-radius: 20px;',
'    font-size: 12px;',
'    font-weight: 700;',
'    text-transform: uppercase;',
'}',
'',
unistr('/* Efecto de parpadeo suave para el punto din\00E1mico (Opcional, se ve genial) */'),
'@keyframes pulse-dot {',
'    0% { transform: scale(0.95); opacity: 0.5; }',
'    50% { transform: scale(1.1); opacity: 1; }',
'    100% { transform: scale(0.95); opacity: 0.5; }',
'}',
'',
'.status-dot {',
'    width: 8px;',
'    height: 8px;',
'    border-radius: 50%;',
'}',
'',
'/* ESTADO: ACTIVA (VIGENTE = S) */',
'.status-badge.status-S {',
'    background-color: #e6f4ea !important;',
'    color: #137333 !important;',
unistr('    border: 1px solid #137333 !important; /* L\00EDnea verde */'),
'}',
'.status-badge.status-S .status-dot {',
'    background-color: #137333;',
'    animation: pulse-dot 2s infinite;',
'}',
'',
'/* ESTADO: INACTIVA (VIGENTE = N) */',
'.status-badge.status-N {',
'    background-color: #fce8e6 !important;',
'    color: #c5221f !important;',
unistr('    border: 1px dashed #c5221f !important; /* L\00EDnea punteada roja */'),
'}',
'.status-badge.status-N .status-dot {',
'    background-color: #c5221f;',
'}',
'',
'/* ==========================================',
unistr('   BOTONES MODERNOS Y DISE\00D1O DE TARJETA'),
'   ========================================== */',
'#cardsRegion .a-CardView-item {',
'    background: #ffffff !important;',
'    border-radius: 16px !important;',
'    border: 1px solid #e2e8f0 !important;',
'    box-shadow: 0 4px 15px rgba(0,0,0,0.05) !important;',
'    transition: all .3s cubic-bezier(0.4, 0, 0.2, 1) !important;',
'}',
'',
'#cardsRegion .a-CardView-item:hover {',
'    transform: translateY(-5px) !important;',
'    box-shadow: 0 12px 25px rgba(29, 53, 87, 0.12) !important;',
'}',
'',
'#cardsRegion .a-CardView-actions {',
'    background: #f8fafc !important;',
'    padding: 16px !important;',
'    border-top: 1px solid #edf2f7 !important;',
'    display: flex !important;',
'    justify-content: center !important;',
'    gap: 10px !important;',
'}',
'',
unistr('/* RE-DISE\00D1O COMPLETO DE LOS BOTONES */'),
'#cardsRegion .t-Button {',
'    background: #ffffff !important;',
'    color: #4a5568 !important;',
'    border: 1px solid #cbd5e1 !important;',
'    border-radius: 8px !important;',
'    padding: 8px 16px !important;',
'    font-size: 13px !important;',
'    font-weight: 600 !important;',
'    box-shadow: 0 2px 4px rgba(0,0,0,0.02) !important;',
'    transition: all 0.2s ease !important;',
'}',
'',
unistr('/* Cambios de color espec\00EDficos y elegantes al pasar el mouse por cada bot\00F3n */'),
'#cardsRegion .t-Button:hover {',
'    background: #1d3557 !important; /* Azul oscuro institucional al hacer hover */',
'    color: #ffffff !important;',
'    border-color: #1d3557 !important;',
'    transform: scale(1.03);',
'    box-shadow: 0 4px 8px rgba(29, 53, 87, 0.2) !important;',
'}',
'',
'/* Asegura que el contenedor del input permita posicionamiento absoluto */',
'.t-Form-itemWrapper {',
'    position: relative !important;',
'}',
'',
unistr('/* Dise\00F1a y posiciona la X dentro del input */'),
'.btn-limpiar-adentro {',
'    position: absolute !important;',
'    right: 12px !important; /* Distancia desde el borde derecho */',
'    top: 50% !important;',
'    transform: translateY(-50%) !important; /* Centrado vertical perfecto */',
'    color: #94a3b8 !important; /* Gris suave por defecto */',
'    cursor: pointer !important;',
'    z-index: 99 !important;',
'    font-size: 16px !important;',
'    padding: 4px !important;',
'    transition: all 0.2s ease !important;',
'}',
'',
'/* Cambia a rojo suave cuando el usuario pasa el mouse por encima */',
'.btn-limpiar-adentro:hover {',
'    color: #ef4444 !important;',
'    transform: translateY(-50%) scale(1.1) !important;',
'}',
'',
'/* Evita que el texto que escribe el usuario se monte debajo de la X */',
'#P5_BUSQUEDA {',
'    padding-right: 36px !important;',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_api.id(168615404393170730)
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604044442'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(165397007351993116)
,p_plug_name=>unistr('GESTI\00D3N DE CIRCULARES')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(165632623088062506)
,p_plug_name=>'Mis Tarjetas circulares'
,p_region_name=>'cardsRegion'
,p_parent_plug_id=>wwv_flow_api.id(165397007351993116)
,p_region_css_classes=>'cards_modern'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159394061692740519)
,p_plug_display_sequence=>20
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID_CIRCULAR,',
'       NUM_TITULO,',
'       DESCRIPCION,',
'       FECHA_EMISION,',
'       VIGENTE,',
'       ID_USUARIO_REGISTRA',
'  FROM IV_CIRCULAR',
' WHERE :P5_BUSQUEDA IS NULL',
'    OR (',
'        CASE ',
unistr('            -- Camino A: Si el t\00E9rmino es de longitud 1, eval\00FAa solo la columna VIGENTE'),
'            WHEN LENGTH(TRIM(:P5_BUSQUEDA)) = 1 ',
'            THEN CASE WHEN UPPER(VIGENTE) = UPPER(TRIM(:P5_BUSQUEDA)) THEN 1 ELSE 0 END',
'            ',
unistr('            -- Camino B: Si es un texto largo, busca coincidencia parcial usando los nuevos \00EDndices'),
'            ELSE CASE WHEN UPPER(NUM_TITULO)  LIKE ''%'' || UPPER(TRIM(:P5_BUSQUEDA)) || ''%'' OR ',
'                           UPPER(DESCRIPCION) LIKE ''%'' || UPPER(TRIM(:P5_BUSQUEDA)) || ''%'' ',
'                      THEN 1 ELSE 0 END',
'        END = 1',
'       )',
' ORDER BY FECHA_EMISION DESC NULLS LAST'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows=>15
,p_plug_query_num_rows_type=>'SET'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_show_total_row_count=>false
);
wwv_flow_api.create_card(
 p_id=>wwv_flow_api.id(165632741005062507)
,p_region_id=>wwv_flow_api.id(165632623088062506)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'NUM_TITULO'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'DESCRIPCION'
,p_body_adv_formatting=>true
,p_body_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="card-body-container">',
'    <span class="card-custom-date">&FECHA_EMISION.</span>',
'    ',
'    <span class="status-badge status-&VIGENTE.">',
'        <span class="status-dot"></span>',
'        &VIGENTE_LABEL.',
'    </span>',
'</div>'))
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
);
wwv_flow_api.create_card_action(
 p_id=>wwv_flow_api.id(165632922727062509)
,p_card_id=>wwv_flow_api.id(165632741005062507)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>20
,p_label=>'Editar'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::P8_ID_CIRCULAR:&ID_CIRCULAR.'
,p_button_display_type=>'TEXT'
,p_is_hot=>false
);
wwv_flow_api.create_card_action(
 p_id=>wwv_flow_api.id(170718457564910735)
,p_card_id=>wwv_flow_api.id(165632741005062507)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>30
,p_label=>'Novedades'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.::P11_CIRCULAR:&ID_CIRCULAR.'
,p_button_display_type=>'TEXT'
,p_is_hot=>false
);
wwv_flow_api.create_card_action(
 p_id=>wwv_flow_api.id(170719515795910746)
,p_card_id=>wwv_flow_api.id(165632741005062507)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>40
,p_label=>'Requisitos '
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:38:&SESSION.::&DEBUG.:28:P38_FILTRO_CIRCULAR:&ID_CIRCULAR.'
,p_button_display_type=>'TEXT'
,p_is_hot=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(176180784038848927)
,p_plug_name=>unistr('Filtros de B\00FAsqueda')
,p_parent_plug_id=>wwv_flow_api.id(165397007351993116)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159390847293740517)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(165397348573993119)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(165397007351993116)
,p_button_name=>'BTN_NUEVA_CIRCULAR'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>wwv_flow_api.id(159481819047740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Nueva Circular'
,p_button_position=>'REGION_TEMPLATE_COPY'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-plus-square'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(166313777016079648)
,p_name=>'P5_ID_CIRCULAR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(165397007351993116)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(176180856092848928)
,p_name=>'P5_BUSQUEDA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(176180784038848927)
,p_prompt=>unistr('Buscar por t\00EDtulo o descripci\00F3n...')
,p_post_element_text=>unistr('<i class="fa fa-times btn-limpiar-adentro" onclick="$s(''P5_BUSQUEDA'', ''''); apex.page.submit(''LIMPIAR'');" title="Limpiar b\00FAsqueda"></i>')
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
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175371035490192435)
,p_name=>'New'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(165397007351993116)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175371166794192436)
,p_event_id=>wwv_flow_api.id(175371035490192435)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(165632623088062506)
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(176181081032848930)
,p_name=>'Filtrar Tarjetas'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P5_BUSQUEDA'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176181166021848931)
,p_event_id=>wwv_flow_api.id(176181081032848930)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(165632623088062506)
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(176181272986848932)
,p_name=>'Filtrar Tarjetas por Estado'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P5_ESTADO'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176181341656848933)
,p_event_id=>wwv_flow_api.id(176181272986848932)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(165632623088062506)
);
wwv_flow_api.component_end;
end;
/
