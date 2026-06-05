prompt --application/pages/page_00001
begin
--   Manifest
--     PAGE: 00001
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
 p_id=>1
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'HOMEEE'
,p_alias=>'HOMEEE'
,p_step_title=>'HOMEEE'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.welcome-banner {',
'  background: #2c3e50;',
'  color: white;',
'  padding: 1rem 2rem;',
'  border-radius: 8px;',
'  margin: 1rem 0;',
'  font-size: 1.5rem;',
'  display: flex;',
'  justify-content: space-between;',
'  align-items: center;',
'}',
'.welcome-banner .greeting {',
'  font-weight: bold;',
'  font-size: 1.2em;',
'}',
'.welcome-banner .user {',
'  background: #e67e22;',
'  padding: 5px 12px;',
'  border-radius: 20px;',
'  font-family: monospace;',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260603142745'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(174825940481600704)
,p_plug_name=>'Bienvenido'
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_08'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="welcome-banner">',
'  <span class="greeting"> Bienvenid@</span>',
'  <span class="user">&P1_NOMBRE_COMPLETO.</span>',
'</div>'))
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(175026278179626302)
,p_plug_name=>unistr('Mis Tr\00E1mites por Etapa')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    t.ETAPA_ACTUAL AS LABEL,',
'    COUNT(t.ID_TRAMITE) AS VALUE',
'FROM IV_TRAMITE t',
'JOIN IV_USUARIO u ON t.ID_USUARIO_RESPONSABLE = u.ID_USUARIO',
'WHERE UPPER(u.CORREO) = UPPER(:APP_USER)',
'GROUP BY t.ETAPA_ACTUAL'))
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 FROM IV_USUARIO ',
'WHERE UPPER(CORREO) = UPPER(:APP_USER) AND ID_ROL = 3'))
);
wwv_flow_api.create_jet_chart(
 p_id=>wwv_flow_api.id(175026325193626303)
,p_region_id=>wwv_flow_api.id(175026278179626302)
,p_chart_type=>'pie'
,p_height=>'400'
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'none'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
);
wwv_flow_api.create_jet_chart_series(
 p_id=>wwv_flow_api.id(175026474860626304)
,p_chart_id=>wwv_flow_api.id(175026325193626303)
,p_seq=>10
,p_name=>'New'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    t.ETAPA_ACTUAL AS LA_ETAPA,',
'    COUNT(t.ID_TRAMITE) AS CANTIDAD',
'FROM IV_TRAMITE t',
'JOIN IV_USUARIO u ON t.ID_USUARIO_RESPONSABLE = u.ID_USUARIO',
'WHERE UPPER(u.CORREO) = UPPER(:APP_USER)',
'GROUP BY t.ETAPA_ACTUAL'))
,p_items_value_column_name=>'CANTIDAD'
,p_items_label_column_name=>'LA_ETAPA'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
,p_items_label_display_as=>'LABEL'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(175026799641626307)
,p_plug_name=>unistr('M\00E9tricas Globales (Admin)')
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159394061692740519)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    ''Total Requisitos'' AS METRICA, ',
'    COUNT(*) AS TOTAL, ',
unistr('    ''fa fa-list-ol'' AS ICONO, -- A\00F1adimos ''fa '' expl\00EDcitamente'),
'    ''u-color-1'' AS CLASE_COLOR ',
'FROM IV_REQUISITO',
'UNION ALL',
'SELECT ',
'    ''Circulares Vigentes'', ',
'    COUNT(*), ',
'    ''fa fa-file-text-o'', ',
'    ''u-color-2'' ',
'FROM IV_CIRCULAR WHERE VIGENTE = ''S''',
'UNION ALL',
'SELECT ',
'    ''Usuarios Activos'', ',
'    COUNT(*), ',
'    ''fa fa-users'', ',
'    ''u-color-3'' ',
'FROM IV_USUARIO WHERE ESTADO = ''ACTIVO''',
'UNION ALL',
'SELECT ',
'    ''Total Entidades'', ',
'    COUNT(*), ',
'    ''fa fa-building-o'', ',
'    ''u-color-4'' ',
'FROM IV_ENTIDAD_BASE',
''))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_show_total_row_count=>false
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 FROM IV_USUARIO ',
'WHERE UPPER(CORREO) = UPPER(:APP_USER) AND ID_ROL = 1'))
);
wwv_flow_api.create_card(
 p_id=>wwv_flow_api.id(175026854780626308)
,p_region_id=>wwv_flow_api.id(175026799641626307)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'METRICA'
,p_sub_title_adv_formatting=>false
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'DYNAMIC_CLASS'
,p_icon_class_column_name=>'ICONO'
,p_icon_css_classes=>'CLASE_COLOR'
,p_icon_position=>'START'
,p_badge_column_name=>'TOTAL'
,p_badge_css_classes=>'CLASE_COLOR'
,p_media_adv_formatting=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(175027182578626311)
,p_plug_name=>unistr('M\00E9tricas de Control (Superadmin)')
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159394061692740519)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    ''Administradores Activos'' AS METRICA, ',
'    COUNT(*) AS TOTAL, ',
'    ''fa fa-shield'' AS ICONO, ',
'    ''u-color-7'' AS CLASE_COLOR ',
'FROM IV_USUARIO u',
'JOIN IV_ROL r ON u.ID_ROL = r.ID_ROL',
'WHERE UPPER(u.ESTADO) = ''ACTIVO''',
'  AND UPPER(r.NOMBRE) = ''ADMINISTRADOR'''))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_show_total_row_count=>false
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 ',
'FROM IV_USUARIO u',
'JOIN IV_ROL r ON u.ID_ROL = r.ID_ROL',
'WHERE UPPER(u.CORREO) = UPPER(:APP_USER)',
'  AND UPPER(r.NOMBRE) = ''SUPERADMIN'''))
);
wwv_flow_api.create_card(
 p_id=>wwv_flow_api.id(175027289078626312)
,p_region_id=>wwv_flow_api.id(175027182578626311)
,p_layout_type=>'GRID'
,p_component_css_classes=>'&CLASE_COLOR.'
,p_title_adv_formatting=>false
,p_title_column_name=>'METRICA'
,p_sub_title_adv_formatting=>false
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'DYNAMIC_CLASS'
,p_icon_class_column_name=>'ICONO'
,p_icon_position=>'START'
,p_badge_column_name=>'TOTAL'
,p_badge_label=>'Circular'
,p_media_adv_formatting=>false
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175027434437626314)
,p_name=>'P1_NOMBRE_COMPLETO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(174825940481600704)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175028997994626329)
,p_name=>'New'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P1_FILTRO_RADICADO'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(175027507529626315)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Obtener Nombre Usuario'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT NOMBRE ',
'    INTO :P1_NOMBRE_COMPLETO',
'    FROM IV_USUARIO',
'    WHERE UPPER(CORREO) = UPPER(:APP_USER);',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
unistr('        -- Si por alguna raz\00F3n no encuentra el correo, dejamos el correo por defecto'),
'        :P1_NOMBRE_COMPLETO := :APP_USER;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
