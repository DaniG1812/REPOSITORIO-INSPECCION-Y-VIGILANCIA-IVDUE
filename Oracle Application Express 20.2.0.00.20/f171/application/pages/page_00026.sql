prompt --application/pages/page_00026
begin
--   Manifest
--     PAGE: 00026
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
 p_id=>26
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'REQUISITOS DOCUMENTALES'
,p_alias=>'REQUISITOS-DOCUMENTALES'
,p_step_title=>'REQUISITOS DOCUMENTALES'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'body.ig-readonly-mode .a-IG-toolbar .a-Toolbar-btn,',
'body.ig-readonly-mode .a-IG-toolbar button,',
'body.ig-readonly-mode .a-GV-rowEdit {',
'    display: none !important;',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260603131848'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(172645054527152803)
,p_plug_name=>'Requisitos Documentales'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159417342431740537)
,p_plug_display_sequence=>60
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT tr.ID_TRAMITE_REQUISITO,',
'       r.NOMBRE AS REQUISITO_DOCUMENTAL,',
'       tr.ESTADO_REVISION,',
'       tr.OBSERVACION,',
'       tr.FECHA_CARGA,',
'       u.NOMBRE || '' '' || u.APELLIDO AS USUARIO_CARGA,',
'       da.NOMBRE_ARCHIVO,',
'       da.RUTA_ARCHIVO,',
'       da.ID_DOCUMENTO,',
unistr('       NULL AS ELIMINAR_ARCHIVO -- Nueva columna para el bot\00F3n'),
'FROM IV_TRAMITE_REQUISITO tr',
'JOIN IV_REQUISITO r ON tr.ID_REQUISITO = r.ID_REQUISITO',
'LEFT JOIN IV_DOCUMENTO_ADJUNTO da ON tr.ID_TRAMITE_REQUISITO = da.ID_TRAMITE_REQUISITO',
'LEFT JOIN IV_USUARIO u ON da.ID_USUARIO_CARGA = u.ID_USUARIO',
'WHERE tr.ID_TRAMITE = :P26_ID_TRAMITE'))
,p_plug_source_type=>'NATIVE_IG'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Requisitos Documentales'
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
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(172645219862152805)
,p_name=>'ID_TRAMITE_REQUISITO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_TRAMITE_REQUISITO'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Id Tramite Requisito'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>30
,p_value_alignment=>'RIGHT'
,p_attribute_03=>'right'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_is_required=>false
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>true
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(172645344750152806)
,p_name=>'REQUISITO_DOCUMENTAL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REQUISITO_DOCUMENTAL'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_LINK'
,p_heading=>'Requisito Documental'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_link_target=>'f?p=&APP_ID.:36:&SESSION.::&DEBUG.::P36_ID_DOCUMENTO,P36_NOMBRE_REQUI,P36_TRAMITE,P36_NOMBRE_ARCHIVO,P36_TRAMITE_RADICADO:&ID_DOCUMENTO.,&REQUISITO_DOCUMENTAL.,&ID_TRAMITE_REQUISITO.,&NOMBRE_ARCHIVO.,&P26_NUM_RADICADO.'
,p_link_text=>'&REQUISITO_DOCUMENTAL.'
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_include_in_export=>true
,p_escape_on_http_output=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(172645494146152807)
,p_name=>'ESTADO_REVISION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ESTADO_REVISION'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Estado Revision'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>false
,p_lov_type=>'STATIC'
,p_lov_source=>'STATIC:CUMPLE;CUMPLE,NO CUMPLE;NO CUMPLE'
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_lov_null_text=>'PENDIENTE'
,p_lov_null_value=>'PENDIENTE'
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_default_type=>'STATIC'
,p_default_expression=>'PENDIENTE'
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(172645598651152808)
,p_name=>'OBSERVACION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'OBSERVACION'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Observacion'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attribute_01=>'Y'
,p_attribute_02=>'N'
,p_attribute_03=>'N'
,p_attribute_04=>'BOTH'
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(172645644949152809)
,p_name=>'FECHA_CARGA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'FECHA_CARGA'
,p_data_type=>'DATE'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>70
,p_attribute_01=>'Y'
,p_filter_is_required=>false
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_is_primary_key=>false
,p_include_in_export=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(172645777350152810)
,p_name=>'USUARIO_CARGA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'USUARIO_CARGA'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>80
,p_attribute_01=>'Y'
,p_filter_is_required=>false
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_is_primary_key=>false
,p_include_in_export=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(172645861177152811)
,p_name=>'NOMBRE_ARCHIVO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NOMBRE_ARCHIVO'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Nombre Archivo'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attribute_01=>'Y'
,p_attribute_02=>'N'
,p_attribute_03=>'N'
,p_attribute_04=>'BOTH'
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(172645956073152812)
,p_name=>'ARCHIVO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RUTA_ARCHIVO'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_LINK'
,p_heading=>'Ruta Archivo'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_link_target=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.::P4_ID_TRAMITE_REQUISITO,P4_ID_USUARIO_CARGA,P4_ID_TRAMITE:&ID_TRAMITE_REQUISITO.,&USUARIO_CARGA.,&P26_ID_TRAMITE.'
,p_link_text=>'<span class="fa fa-upload" aria-hidden="true"></span>'
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_include_in_export=>true
,p_escape_on_http_output=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173969924332958203)
,p_name=>'ID_DOCUMENTO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_DOCUMENTO'
,p_data_type=>'NUMBER'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>110
,p_attribute_01=>'Y'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_is_primary_key=>false
,p_include_in_export=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(174549975980830725)
,p_name=>'APEX$ROW_ACTION'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(174550009240830726)
,p_name=>'APEX$ROW_SELECTOR'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attribute_01=>'Y'
,p_attribute_02=>'Y'
,p_attribute_03=>'N'
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(174550290091830728)
,p_name=>'ELIMINAR_ARCHIVO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ELIMINAR_ARCHIVO'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HTML_EXPRESSION'
,p_heading=>'Eliminar Archivo'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{if ID_DOCUMENTO/}',
'    <a href="javascript:void(0);" class="btn-eliminar-archivo" data-id="&ID_DOCUMENTO.">',
'        <span class="fa fa-trash-o" aria-hidden="true" style="color:red; font-size: 16px;"></span>',
'    </a>',
'{endif/}'))
,p_link_target=>'javascript:void(0);'
,p_link_attributes=>'class="btn-eliminar-archivo" data-id="&ID_DOCUMENTO."'
,p_filter_is_required=>false
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_include_in_export=>true
);
wwv_flow_api.create_interactive_grid(
 p_id=>wwv_flow_api.id(172645131309152804)
,p_internal_uid=>172645131309152804
,p_is_editable=>true
,p_edit_operations=>'u'
,p_lost_update_check_type=>'VALUES'
,p_submit_checked_rows=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>false
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
);
wwv_flow_api.create_ig_report(
 p_id=>wwv_flow_api.id(172652778114243480)
,p_interactive_grid_id=>wwv_flow_api.id(172645131309152804)
,p_static_id=>'1726528'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
);
wwv_flow_api.create_ig_report_view(
 p_id=>wwv_flow_api.id(172652965619243480)
,p_report_id=>wwv_flow_api.id(172652778114243480)
,p_view_type=>'GRID'
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(172653402588243481)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>1
,p_column_id=>wwv_flow_api.id(172645219862152805)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(172654311155243484)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>2
,p_column_id=>wwv_flow_api.id(172645344750152806)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(172655241693243486)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>3
,p_column_id=>wwv_flow_api.id(172645494146152807)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(172656161816243487)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>4
,p_column_id=>wwv_flow_api.id(172645598651152808)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(172657094680243489)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>5
,p_column_id=>wwv_flow_api.id(172645644949152809)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(172657984054243491)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>6
,p_column_id=>wwv_flow_api.id(172645777350152810)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(172658896765243493)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>7
,p_column_id=>wwv_flow_api.id(172645861177152811)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(172659741958243494)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>8
,p_column_id=>wwv_flow_api.id(172645956073152812)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173978912176045772)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>9
,p_column_id=>wwv_flow_api.id(173969924332958203)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(174585754889543527)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>0
,p_column_id=>wwv_flow_api.id(174549975980830725)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(174608999422714303)
,p_view_id=>wwv_flow_api.id(172652965619243480)
,p_display_seq=>10
,p_column_id=>wwv_flow_api.id(174550290091830728)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(336718626514107664)
,p_plug_name=>unistr('Informaci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(343597554705372685)
,p_plug_name=>unistr('Botones de Navegaci\00F3n')
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159391811757740518)
,p_plug_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(343599140183372700)
,p_plug_name=>'Mensaje'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159409609277740530)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div style="background-color: #fef3c7; border-left: 4px solid #f59e0b; padding: 6px 12px; margin-bottom: 12px; font-size: 13px; display: flex; align-items: center; gap: 10px;">',
'    <span class="fa fa-exclamation-triangle" style="color: #d97706;"></span>',
unistr('    <span><strong>Tr\00E1mite FINALIZADO</strong> \2013 Solo consulta. No se permiten modificaciones.</span>'),
'</div>'))
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P26_READONLY'
,p_plug_display_when_cond2=>'Y'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172227901030334272)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(343597554705372685)
,p_button_name=>'BACK_TO_DASHBOARD'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Volver al Dashboard'
,p_button_position=>'BELOW_BOX'
,p_button_redirect_url=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:2::'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(174551699650830742)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(343597554705372685)
,p_button_name=>'BTN_GUARDAR_ETAPA'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Guardar'
,p_button_position=>'REGION_TEMPLATE_NEXT'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>'P26_READONLY'
,p_button_condition2=>'Y'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_NOT_EQ_COND2'
);
wwv_flow_api.create_page_branch(
 p_id=>wwv_flow_api.id(174551802563830744)
,p_branch_name=>'VOLVER_PAGINA_2'
,p_branch_action=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:2::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'BTN_GUARDAR_ETAPA'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172229012028334273)
,p_name=>'P26_CIRCULAR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_prompt=>'Circular'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'SELECT NUM_TITULO AS display_value, ID_CIRCULAR AS return_value FROM IV_CIRCULAR ORDER BY NUM_TITULO'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_display_when=>'P26_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NULL'
,p_read_only_when=>'P26_NUM_RADICADO'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172229407244334274)
,p_name=>'P26_CIRCULAR_NOMBRE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_prompt=>'Circular Nombre'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P26_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172229861350334274)
,p_name=>'P26_TIPO_NOVEDAD'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_prompt=>'Novedad'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
unistr('    LPAD('' '', (LEVEL-1)*3, '' '') || CASE WHEN LEVEL=1 THEN TIPO_NOVEDAD ELSE ''\2022 '' || TIPO_NOVEDAD END AS display_value,'),
'    ID_NOVEDAD AS return_value',
'FROM IV_NOVEDAD',
'WHERE ID_CIRCULAR = :P26_CIRCULAR',
'START WITH ID_NOVEDAD_PADRE IS NULL',
'CONNECT BY PRIOR ID_NOVEDAD = ID_NOVEDAD_PADRE',
'ORDER SIBLINGS BY TIPO_NOVEDAD'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P26_CIRCULAR'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_display_when=>'P26_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172230286167334275)
,p_name=>'P26_TIPO_NOVEDAD_NOMBRE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_prompt=>'Tipo Novedad Nombre'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P26_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172230610787334275)
,p_name=>'P26_NUM_RADICADO'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('N\00FAmero Radicado')
,p_source=>'NUMERO_RADICADO'
,p_source_type=>'DB_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_read_only_when=>'P26_NUM_RADICADO'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172231068005334275)
,p_name=>'P26_NOMBRE_ENTIDAD'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_prompt=>'Nombre Entidad'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172231475527334275)
,p_name=>'P26_ID_ENTIDAD'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172231818614334275)
,p_name=>'P26_ESTADO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172232247244334275)
,p_name=>'P26_READONLY'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172646000722152813)
,p_name=>'P26_ID_TRAMITE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174550327073830729)
,p_name=>'P26_DOC_A_ELIMINAR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(172645054527152803)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174550966741830735)
,p_name=>'P26_ETAPA_ACTUAL'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_item_default=>'PENDIENTE'
,p_prompt=>'ETAPA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:Pendiente visita;Pendiente visita,Se env\00EDa a jur\00EDdica a revisi\00F3n;Se env\00EDa a jur\00EDdica a revisi\00F3n,Se env\00EDa a despacho;Se env\00EDa a despacho,Se env\00EDa a MinSalud para concepto;Se env\00EDa a MinSalud para concepto,Se env\00EDa para ajustes;Se env\00EDa para aju')
||'stes,FINALIZADO;FINALIZADO'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174551003194830736)
,p_name=>'P26_NUM_ACTO_ADMINISTRATIVO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_prompt=>'Numero Acto Administrativo'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174551121703830737)
,p_name=>'P26_ESTADO_EDITABLE'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_api.id(336718626514107664)
,p_prompt=>'Estado '
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:ACTIVO;ACTIVO,FINALIZADO;FINALIZADO'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174632480876593401)
,p_validation_name=>'VAL_ACTO_ADMINISTRATIVO'
,p_validation_sequence=>10
,p_validation=>'P26_NUM_ACTO_ADMINISTRATIVO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('El n\00FAmero de acto administrativo es obligatorio para finalizar el tr\00E1mite.')
,p_validation_condition=>'P26_ESTADO_EDITABLE'
,p_validation_condition2=>'FINALIZADO'
,p_validation_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_when_button_pressed=>wwv_flow_api.id(174551699650830742)
,p_associated_item=>wwv_flow_api.id(174551121703830737)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174633498918593411)
,p_validation_name=>'VAL_COHERENCIA_FINALIZADO'
,p_validation_sequence=>20
,p_validation=>':P26_ESTADO_EDITABLE != ''FINALIZADO'' OR :P26_ETAPA_ACTUAL = ''FINALIZADO'''
,p_validation2=>'PLSQL'
,p_validation_type=>'EXPRESSION'
,p_error_message=>'Finalizar Etapa'
,p_validation_condition=>'BTN_GUARDAR_ETAPA'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_api.id(174550966741830735)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(172233864552334280)
,p_name=>'New'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172234337325334280)
,p_event_id=>wwv_flow_api.id(172233864552334280)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function hideIGButtons() {',
'    var isReadOnly = (apex.item(''P26_READONLY'').getValue() === ''Y'');',
'    if (isReadOnly) {',
unistr('        // Oculta bot\00F3n Save (button)'),
'        $(''.a-Button-label:contains("Save")'').closest(''button'').hide();',
unistr('        // Oculta bot\00F3n Edit (label con clase a-Button)'),
'        $(''label.a-Button:contains("Edit")'').hide();',
unistr('        // Tambi\00E9n oculta cualquier bot\00F3n que tenga data-action="edit" o data-action="save"'),
'        $(''.a-IG-toolbar [data-action="save"], .a-IG-toolbar [data-action="edit"]'').hide();',
unistr('        // Oculta \00EDconos de edici\00F3n por fila'),
'        $(''.a-GV-rowEdit'').hide();',
'    } else {',
'        $(''.a-Button-label:contains("Save")'').closest(''button'').show();',
'        $(''label.a-Button:contains("Edit")'').show();',
'        $(''.a-IG-toolbar [data-action="save"], .a-IG-toolbar [data-action="edit"]'').show();',
'        $(''.a-GV-rowEdit'').show();',
'    }',
'}',
'',
unistr('// Ejecutar al cargar y despu\00E9s de cada refresh'),
'$(document).ready(function() {',
'    hideIGButtons();',
'    $(''#R164496806330773407_ig'').on(''apexafterrefresh'', hideIGButtons);',
'});'))
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(173970053290958204)
,p_name=>'Refrescar reporte'
,p_event_sequence=>20
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(172645054527152803)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(173970149199958205)
,p_event_id=>wwv_flow_api.id(173970053290958204)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(172645054527152803)
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(174550437725830730)
,p_name=>'DA_ELIMINAR_ARCHIVO'
,p_event_sequence=>30
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'.btn-eliminar-archivo'
,p_bind_type=>'live'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174550554372830731)
,p_event_id=>wwv_flow_api.id(174550437725830730)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('// Atrapamos el enlace m\00E1s cercano que tenga la clase y extraemos el ID'),
'var docId = $(this.triggeringElement).closest(''.btn-eliminar-archivo'').attr(''data-id'');',
'',
unistr('// Guardamos el ID en el \00EDtem oculto'),
'apex.item("P26_DOC_A_ELIMINAR").setValue(docId);'))
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174550694489830732)
,p_event_id=>wwv_flow_api.id(174550437725830730)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CONFIRM'
,p_attribute_01=>unistr('\00BFEst\00E1 seguro que desea eliminar este documento f\00EDsicamente del servidor? Esta acci\00F3n no se puede deshacer.')
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174550758677830733)
,p_event_id=>wwv_flow_api.id(174550437725830730)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_nombre VARCHAR2(255);',
'BEGIN',
unistr('    -- Validar que el \00EDtem tenga un valor antes de ejecutar'),
'    IF :P26_DOC_A_ELIMINAR IS NOT NULL THEN',
'        BEGIN',
'            -- 1. Buscar nombre del archivo',
'            SELECT NOMBRE_ARCHIVO INTO v_nombre ',
'            FROM IV_DOCUMENTO_ADJUNTO ',
'            WHERE ID_DOCUMENTO = TO_NUMBER(:P26_DOC_A_ELIMINAR);',
'            ',
'            -- 2. Eliminar del servidor',
'            BEGIN',
'                UTL_FILE.FREMOVE(''IVDUE'', v_nombre);',
'            EXCEPTION ',
'                WHEN OTHERS THEN ',
unistr('                    NULL; -- Omitimos si el archivo f\00EDsico ya no existe'),
'            END;',
'            ',
'            -- 3. Eliminar de la base de datos',
'            DELETE FROM IV_DOCUMENTO_ADJUNTO WHERE ID_DOCUMENTO = TO_NUMBER(:P26_DOC_A_ELIMINAR);',
'            ',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                -- Si no encuentra el registro, simplemente no hace nada y no rompe la app',
'                NULL; ',
'        END;',
'    END IF;',
'END;'))
,p_attribute_02=>'P26_DOC_A_ELIMINAR'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174550847974830734)
,p_event_id=>wwv_flow_api.id(174550437725830730)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(172645054527152803)
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(174551214010830738)
,p_name=>'AL_CAMBIAR_ESTADO_FINALIZADO'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_ESTADO_EDITABLE'
,p_condition_element=>'P26_ESTADO_EDITABLE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'FINALIZADO'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174551396942830739)
,p_event_id=>wwv_flow_api.id(174551214010830738)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_ETAPA_ACTUAL'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'FINALIZADO'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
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
 p_id=>wwv_flow_api.id(174551589159830741)
,p_event_id=>wwv_flow_api.id(174551214010830738)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_NUM_ACTO_ADMINISTRATIVO'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174551420723830740)
,p_event_id=>wwv_flow_api.id(174551214010830738)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_NUM_ACTO_ADMINISTRATIVO'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174552412010830750)
,p_event_id=>wwv_flow_api.id(174551214010830738)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_NUM_ACTO_ADMINISTRATIVO'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(174551961008830745)
,p_name=>'CONFIRMAR'
,p_event_sequence=>50
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(174551699650830742)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174552059142830746)
,p_event_id=>wwv_flow_api.id(174551961008830745)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if (apex.item("P26_ESTADO_EDITABLE").getValue() === "FINALIZADO") {',
unistr('    apex.message.confirm("\00BFEst\00E1 seguro que desea finalizarlo? Una vez finalizado no se podr\00E1 modificar el tr\00E1mite, solo consultar.", function(ok) {'),
'        if (ok) {',
'            apex.page.submit("BTN_GUARDAR_ETAPA");',
'        }',
'    });',
'} else {',
'    apex.page.submit("BTN_GUARDAR_ETAPA");',
'}'))
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(174632546583593402)
,p_name=>'AL_CAMBIAR_ACTIVO'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_ESTADO_EDITABLE'
,p_condition_element=>'P26_ESTADO_EDITABLE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'ACTIVO'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(174632641567593403)
,p_event_id=>wwv_flow_api.id(174632546583593402)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_ETAPA_ACTUAL'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(174550178023830727)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(172645054527152803)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Requisitos Documentales - Save Interactive Grid Data'
,p_attribute_01=>'TABLE'
,p_attribute_03=>'IV_TRAMITE_REQUISITO'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P26_ESTADO'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>'ACTIVO'
,p_exec_cond_for_each_row=>'Y'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(174551760001830743)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GUARDAR_ETAPA_BD'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
unistr('    -- 1. Validaci\00F3n manual en el servidor por seguridad (Acto obligatorio si se finaliza)'),
'    IF :P26_ESTADO_EDITABLE = ''FINALIZADO'' AND :P26_NUM_ACTO_ADMINISTRATIVO IS NULL THEN',
unistr('        raise_application_error(-20001, ''El n\00FAmero de acto administrativo es obligatorio para finalizar el tr\00E1mite.'');'),
'    END IF;',
'',
'    -- 2. Actualizar Tabla Principal',
'    UPDATE IV_TRAMITE ',
'    SET ETAPA_ACTUAL = :P26_ETAPA_ACTUAL,',
'        ESTADO_TRAMITE = :P26_ESTADO_EDITABLE,',
'        NUM_ACTO_ADMINISTRATIVO = :P26_NUM_ACTO_ADMINISTRATIVO,',
'        FECHA_FIN_TRAMITE = CASE WHEN :P26_ESTADO_EDITABLE = ''FINALIZADO'' THEN SYSDATE ELSE NULL END',
'    WHERE ID_TRAMITE = TO_NUMBER(:P26_ID_TRAMITE);',
'',
unistr('    -- 3. Insertar Historial para las m\00E9tricas de la P\00E1gina 2'),
'    INSERT INTO IV_TRAMITE_HISTORIAL (ID_TRAMITE, ETAPA, ESTADO, FECHA_CAMBIO, USUARIO_CAMBIO)',
'    VALUES (TO_NUMBER(:P26_ID_TRAMITE), :P26_ETAPA_ACTUAL, :P26_ESTADO_EDITABLE, SYSDATE, :APP_USER);',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'BTN_GUARDAR_ETAPA'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172233468499334279)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'CARGAR_DATOS_INICIALES'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'    :P26_ID_TRAMITE := NULL;',
'    :P26_ESTADO := NULL;',
'    :P26_ESTADO_EDITABLE := NULL;',
'    :P26_CIRCULAR := NULL;',
'    :P26_TIPO_NOVEDAD := NULL;',
'    :P26_CIRCULAR_NOMBRE := NULL;',
'    :P26_TIPO_NOVEDAD_NOMBRE := NULL;',
'    :P26_ETAPA_ACTUAL := NULL;',
'    :P26_NUM_ACTO_ADMINISTRATIVO := NULL;',
'    :P26_READONLY := ''N'';',
'',
'    IF :P26_NUM_RADICADO IS NOT NULL THEN',
'        BEGIN',
unistr('            -- Traer todos los datos del tr\00E1mite'),
'            SELECT t.ID_TRAMITE,',
'                   t.ESTADO_TRAMITE,',
'                   t.ESTADO_TRAMITE, -- Lo traemos dos veces: uno oculto de control y otro para el Select List',
'                   c.ID_CIRCULAR,',
'                   n.ID_NOVEDAD,',
'                   c.NUM_TITULO,',
'                   n.TIPO_NOVEDAD,',
'                   NVL(t.ETAPA_ACTUAL, ''PENDIENTE''),',
'                   t.NUM_ACTO_ADMINISTRATIVO',
'            INTO :P26_ID_TRAMITE,',
'                 :P26_ESTADO,',
'                 :P26_ESTADO_EDITABLE,',
'                 :P26_CIRCULAR,',
'                 :P26_TIPO_NOVEDAD,',
'                 :P26_CIRCULAR_NOMBRE,',
'                 :P26_TIPO_NOVEDAD_NOMBRE,',
'                 :P26_ETAPA_ACTUAL,',
'                 :P26_NUM_ACTO_ADMINISTRATIVO',
'            FROM IV_TRAMITE t',
'            LEFT JOIN IV_NOVEDAD n ON t.ID_NOVEDAD = n.ID_NOVEDAD',
'            LEFT JOIN IV_CIRCULAR c ON n.ID_CIRCULAR = c.ID_CIRCULAR',
'            WHERE t.NUMERO_RADICADO = :P26_NUM_RADICADO',
'            AND ROWNUM = 1;   -- Para evitar TOO-MANY-ROWS si hay duplicados',
'',
unistr('            -- Si se encontr\00F3 el tr\00E1mite, evaluar si est\00E1 finalizado (esto oculta los botones del Grid)'),
'            IF :P26_ESTADO = ''FINALIZADO'' THEN',
'                :P26_READONLY := ''Y'';',
'            ELSE',
'                :P26_READONLY := ''N'';',
'            END IF;',
'',
'        EXCEPTION ',
'            WHEN NO_DATA_FOUND THEN',
unistr('                -- No se encontr\00F3 el radicado, dejar todo NULL'),
'                :P26_ID_TRAMITE := NULL;',
'                :P26_ESTADO := NULL;',
'                :P26_ESTADO_EDITABLE := NULL;',
'                :P26_CIRCULAR := NULL;',
'                :P26_TIPO_NOVEDAD := NULL;',
'                :P26_CIRCULAR_NOMBRE := NULL;',
'                :P26_TIPO_NOVEDAD_NOMBRE := NULL;',
'                :P26_ETAPA_ACTUAL := NULL;',
'                :P26_NUM_ACTO_ADMINISTRATIVO := NULL;',
'                :P26_READONLY := ''N'';',
'        END;',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
