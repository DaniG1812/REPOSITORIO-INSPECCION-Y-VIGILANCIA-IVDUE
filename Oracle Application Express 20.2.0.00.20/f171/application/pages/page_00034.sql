prompt --application/pages/page_00034
begin
--   Manifest
--     PAGE: 00034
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
 p_id=>34
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'VERDETALLETRAMITESFINALIZADOS'
,p_alias=>'VERDETALLETRAMITESFINALIZADOS'
,p_step_title=>'VERDETALLETRAMITESFINALIZADOS'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'body.ig-readonly-mode .a-IG-toolbar .a-Toolbar-btn,',
'body.ig-readonly-mode .a-IG-toolbar button,',
'body.ig-readonly-mode .a-GV-rowEdit {',
'    display: none !important;',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260524172832'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(509142209226455230)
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
 p_id=>wwv_flow_api.id(516021137417720251)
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
 p_id=>wwv_flow_api.id(516022722895720266)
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
,p_plug_display_when_condition=>'P34_READONLY'
,p_plug_display_when_cond2=>'Y'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172424498994347567)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(516021137417720251)
,p_button_name=>'BACK_TO_DASHBOARD'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Volver al Dashboard'
,p_button_position=>'BELOW_BOX'
,p_button_redirect_url=>'f?p=&APP_ID.:2:&SESSION.'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172425151083347568)
,p_name=>'P34_CIRCULAR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(509142209226455230)
,p_prompt=>'Circular'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'SELECT NUM_TITULO AS display_value, ID_CIRCULAR AS return_value FROM IV_CIRCULAR ORDER BY NUM_TITULO'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_display_when=>'P34_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NULL'
,p_read_only_when=>'P34_NUM_RADICADO'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172425561824347568)
,p_name=>'P34_CIRCULAR_NOMBRE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(509142209226455230)
,p_prompt=>'Circular Nombre'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P34_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172425917475347568)
,p_name=>'P34_TIPO_NOVEDAD'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(509142209226455230)
,p_prompt=>'Novedad'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
unistr('    LPAD('' '', (LEVEL-1)*3, '' '') || CASE WHEN LEVEL=1 THEN TIPO_NOVEDAD ELSE ''\2022 '' || TIPO_NOVEDAD END AS display_value,'),
'    ID_NOVEDAD AS return_value',
'FROM IV_NOVEDAD',
'WHERE ID_CIRCULAR = :P34_CIRCULAR',
'START WITH ID_NOVEDAD_PADRE IS NULL',
'CONNECT BY PRIOR ID_NOVEDAD = ID_NOVEDAD_PADRE',
'ORDER SIBLINGS BY TIPO_NOVEDAD'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P34_CIRCULAR'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_display_when=>'P34_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172426332089347569)
,p_name=>'P34_TIPO_NOVEDAD_NOMBRE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(509142209226455230)
,p_prompt=>'Tipo Novedad Nombre'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P34_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172426714906347569)
,p_name=>'P34_NUM_RADICADO'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(509142209226455230)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('N\00FAmero Radicado')
,p_source=>'NUMERO_RADICADO'
,p_source_type=>'DB_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_read_only_when=>'P34_NUM_RADICADO'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172427193709347569)
,p_name=>'P34_NOMBRE_ENTIDAD'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(509142209226455230)
,p_prompt=>'Nombre Entidad'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172427550457347569)
,p_name=>'P34_ID_ENTIDAD'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_api.id(509142209226455230)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172427973892347569)
,p_name=>'P34_ESTADO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(509142209226455230)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172428318514347569)
,p_name=>'P34_READONLY'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_api.id(509142209226455230)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(172429128311347571)
,p_name=>'New'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172429690920347572)
,p_event_id=>wwv_flow_api.id(172429128311347571)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function hideIGButtons() {',
'    var isReadOnly = (apex.item(''P34_READONLY'').getValue() === ''Y'');',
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
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172428733500347570)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'CARGAR_DATOS_INICIALES'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    -- Asignar valores de debug (opcional)',
'    :P34_DEBUG := ''Radicado: '' || NVL(:P34_NUM_RADICADO, ''NULL'') || ',
'                  '' | Tipo Novedad: '' || NVL(:P34_TIPO_NOVEDAD, ''NULL'');',
'',
'    IF :P34_NUM_RADICADO IS NOT NULL THEN',
'        BEGIN',
'            SELECT t.ESTADO_TRAMITE, ',
'                   c.ID_CIRCULAR, ',
'                   n.ID_NOVEDAD,',
'                   c.NUM_TITULO, ',
'                   n.TIPO_NOVEDAD',
'            INTO :P34_ESTADO, ',
'                 :P34_CIRCULAR, ',
'                 :P34_TIPO_NOVEDAD,',
'                 :P34_CIRCULAR_NOMBRE, ',
'                 :P34_TIPO_NOVEDAD_NOMBRE',
'            FROM IV_TRAMITE t',
'            LEFT JOIN IV_NOVEDAD n ON t.ID_NOVEDAD = n.ID_NOVEDAD',
'            LEFT JOIN IV_CIRCULAR c ON n.ID_CIRCULAR = c.ID_CIRCULAR',
'            WHERE t.NUMERO_RADICADO = :P34_NUM_RADICADO;',
'            ',
'            IF :P34_ESTADO = ''FINALIZADO'' THEN',
'                :P34_READONLY := ''Y'';',
'            ELSE',
'                :P34_READONLY := ''N'';',
'            END IF;',
'            ',
'            :P34_DEBUG := :P34_DEBUG || '' | DB - Tipo Novedad: '' || NVL(:P34_TIPO_NOVEDAD, ''NULL'');',
'        EXCEPTION WHEN NO_DATA_FOUND THEN',
'            :P34_ESTADO := NULL;',
'            :P34_READONLY := ''N'';',
'            :P34_CIRCULAR := NULL;',
'            :P34_TIPO_NOVEDAD := NULL;',
'        END;',
'    ELSE',
'        :P34_DEBUG := :P34_DEBUG || '' | No hay radicado'';',
'        -- ...',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
