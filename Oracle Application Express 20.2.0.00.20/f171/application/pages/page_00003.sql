prompt --application/pages/page_00003
begin
--   Manifest
--     PAGE: 00003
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
 p_id=>3
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'Tramites'
,p_alias=>'SOLICITUD-DE-NOVEDADES'
,p_step_title=>'Solicitud de Novedades'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'body.ig-readonly-mode .a-IG-toolbar .a-Toolbar-btn,',
'body.ig-readonly-mode .a-IG-toolbar button,',
'body.ig-readonly-mode .a-GV-rowEdit {',
'    display: none !important;',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604044033'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(164496576212773404)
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
 p_id=>wwv_flow_api.id(171375504404038425)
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
 p_id=>wwv_flow_api.id(171377089882038440)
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
,p_plug_display_when_condition=>'P3_READONLY'
,p_plug_display_when_cond2=>'Y'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(171375699976038426)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(171375504404038425)
,p_button_name=>'BACK_TO_DASHBOARD'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Volver al Dashboard'
,p_button_position=>'BELOW_BOX'
,p_button_redirect_url=>'f?p=&APP_ID.:2:&SESSION.'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(171377232549038442)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(171375504404038425)
,p_button_name=>unistr('CREAR_TR\00C1MITE')
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Crear Tr\00E1mite')
,p_button_position=>'BELOW_BOX'
);
wwv_flow_api.create_page_branch(
 p_id=>wwv_flow_api.id(174633501878593412)
,p_branch_name=>'VOLVER_PAGINA_2'
,p_branch_action=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:2::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_api.id(171377232549038442)
,p_branch_sequence=>10
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(164496695806773405)
,p_name=>'P3_CIRCULAR'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(164496576212773404)
,p_prompt=>'Circular'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NUM_TITULO AS display_value, ',
'       ID_CIRCULAR AS return_value',
'  FROM IV_CIRCULAR',
' WHERE VIGENTE = ''S''',
' ORDER BY NUM_TITULO ASC'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_display_when=>'P3_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NULL'
,p_read_only_when=>'P3_NUM_RADICADO'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(164496742831773406)
,p_name=>'P3_TIPO_NOVEDAD'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(164496576212773404)
,p_prompt=>'Novedad'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
unistr('    LPAD('' '', (LEVEL-1)*3, '' '') || CASE WHEN LEVEL=1 THEN TIPO_NOVEDAD ELSE ''\2022 '' || TIPO_NOVEDAD END AS display_value,'),
'    ID_NOVEDAD AS return_value',
'FROM IV_NOVEDAD',
'WHERE ID_CIRCULAR = :P3_CIRCULAR',
'START WITH ID_NOVEDAD_PADRE IS NULL',
'CONNECT BY PRIOR ID_NOVEDAD = ID_NOVEDAD_PADRE',
'ORDER SIBLINGS BY TIPO_NOVEDAD'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P3_CIRCULAR'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_display_when=>'P3_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(169814007490353501)
,p_name=>'P3_NUM_RADICADO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(164496576212773404)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('N\00FAmero Radicado')
,p_source=>'NUMERO_RADICADO'
,p_source_type=>'DB_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_read_only_when=>'P3_NUM_RADICADO'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171374893577038418)
,p_name=>'P3_ID_ENTIDAD'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_api.id(164496576212773404)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171374911631038419)
,p_name=>'P3_NOMBRE_ENTIDAD'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(164496576212773404)
,p_prompt=>'Nombre Entidad'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171376583066038435)
,p_name=>'P3_CIRCULAR_NOMBRE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(164496576212773404)
,p_prompt=>'Circular Nombre'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P3_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171376660854038436)
,p_name=>'P3_TIPO_NOVEDAD_NOMBRE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(164496576212773404)
,p_prompt=>'Tipo Novedad Nombre'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P3_NUM_RADICADO'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171376784235038437)
,p_name=>'P3_ESTADO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(164496576212773404)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171376872389038438)
,p_name=>'P3_READONLY'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_api.id(164496576212773404)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(175029166686626331)
,p_validation_name=>'Validar Radicado Duplicado'
,p_validation_sequence=>5
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 ',
'FROM IV_TRAMITE ',
'WHERE UPPER(TRIM(NUMERO_RADICADO)) = UPPER(TRIM(:P3_NUM_RADICADO))',
'  AND (:P3_ID_TRAMITE IS NOT NULL AND ID_TRAMITE != :P3_ID_TRAMITE)'))
,p_validation_type=>'NOT_EXISTS'
,p_error_message=>unistr('El n\00FAmero de radicado ya existe. Por favor ingrese otro.')
,p_when_button_pressed=>wwv_flow_api.id(171377232549038442)
,p_associated_item=>wwv_flow_api.id(169814007490353501)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(171375054157038420)
,p_validation_name=>'NumRadicado no nulo'
,p_validation_sequence=>10
,p_validation=>'P3_NUM_RADICADO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Debe ingresar el n\00FAmero de radicado asignado por el SAC.'),
''))
,p_associated_item=>wwv_flow_api.id(169814007490353501)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(164499225060773431)
,p_name=>'New'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(164499369287773432)
,p_event_id=>wwv_flow_api.id(164499225060773431)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function hideIGButtons() {',
'    var isReadOnly = (apex.item(''P3_READONLY'').getValue() === ''Y'');',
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
 p_id=>wwv_flow_api.id(171376950944038439)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'CARGAR_DATOS_INICIALES'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    IF :P3_NUM_RADICADO IS NOT NULL THEN',
'        BEGIN',
'            SELECT t.ESTADO_TRAMITE, ',
'                   c.ID_CIRCULAR, ',
'                   n.ID_NOVEDAD,',
'                   c.NUM_TITULO, ',
'                   n.TIPO_NOVEDAD',
'            INTO :P3_ESTADO, ',
'                 :P3_CIRCULAR, ',
'                 :P3_TIPO_NOVEDAD,',
'                 :P3_CIRCULAR_NOMBRE, ',
'                 :P3_TIPO_NOVEDAD_NOMBRE',
'            FROM IV_TRAMITE t',
'            LEFT JOIN IV_NOVEDAD n ON t.ID_NOVEDAD = n.ID_NOVEDAD',
'            LEFT JOIN IV_CIRCULAR c ON n.ID_CIRCULAR = c.ID_CIRCULAR',
'            WHERE t.NUMERO_RADICADO = :P3_NUM_RADICADO;',
'            ',
'            IF :P3_ESTADO = ''FINALIZADO'' THEN',
'                :P3_READONLY := ''Y'';',
'            ELSE',
'                :P3_READONLY := ''N'';',
'            END IF;',
'        EXCEPTION WHEN NO_DATA_FOUND THEN',
'            :P3_ESTADO := NULL;',
'            :P3_READONLY := ''N'';',
'            :P3_CIRCULAR := NULL;',
'            :P3_TIPO_NOVEDAD := NULL;',
'        END;',
'    ELSE',
'        :P3_ESTADO := NULL;',
'        :P3_READONLY := ''N'';',
'        :P3_CIRCULAR := NULL;',
'        :P3_TIPO_NOVEDAD := NULL;',
'        :P3_CIRCULAR_NOMBRE := NULL;',
'        :P3_TIPO_NOVEDAD_NOMBRE := NULL;',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(171375413107038424)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'CREAR_TRAMITE_SI_NO_EXISTE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_id_tramite NUMBER;',
'    v_id_usuario NUMBER;',
unistr('    -- Definimos la excepci\00F3n para el error de restricci\00F3n \00FAnica'),
'    e_dup_val EXCEPTION;',
'    PRAGMA EXCEPTION_INIT(e_dup_val, -1); ',
'BEGIN',
'    -- 1. Obtener ID del usuario activo',
'    BEGIN',
'        SELECT ID_USUARIO INTO v_id_usuario',
'        FROM IV_USUARIO',
'        WHERE UPPER(CORREO) = UPPER(:APP_USER)',
'          AND ESTADO = ''ACTIVO''',
'          AND ROWNUM = 1;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            v_id_usuario := 1;',
'    END;',
'',
unistr('    -- 2. Insertar tr\00E1mite'),
unistr('    -- Si el radicado ya existe en la tabla, esto disparar\00E1 la excepci\00F3n DUP_VAL_ON_INDEX (-1)'),
'    INSERT INTO IV_TRAMITE (',
'        ID_TRAMITE, ID_ENTIDAD, NUMERO_RADICADO, ID_NOVEDAD,',
'        ESTADO_TRAMITE, FECHA_SOLICITUD, ID_USUARIO_RESPONSABLE, ETAPA_ACTUAL',
'    ) VALUES (',
'        IV_TRAMITE_SEQ.NEXTVAL, :P3_ID_ENTIDAD, :P3_NUM_RADICADO, :P3_TIPO_NOVEDAD,',
'        ''ACTIVO'', SYSDATE, v_id_usuario, ''PENDIENTE''',
'    ) RETURNING ID_TRAMITE INTO v_id_tramite;',
'',
'    -- 3. Precargar requisitos asociados',
'    INSERT INTO IV_TRAMITE_REQUISITO (',
'        ID_TRAMITE_REQUISITO, ID_TRAMITE, ID_REQUISITO, ESTADO_REVISION',
'    )',
'    SELECT SEQ_IV_TRAMITE_REQUISITO.NEXTVAL, v_id_tramite, ID_REQUISITO, ''PENDIENTE''',
'    FROM IV_NOVEDAD_REQUISITO',
'    WHERE ID_NOVEDAD = :P3_TIPO_NOVEDAD;',
'',
'EXCEPTION',
'    -- Capturamos el error de duplicado (ORA-00001)',
'    WHEN e_dup_val OR DUP_VAL_ON_INDEX THEN',
unistr('        RAISE_APPLICATION_ERROR(-20001, ''El n\00FAmero de radicado '' || :P3_NUM_RADICADO || '' ya se encuentra registrado en el sistema.'');'),
'    ',
'    -- Capturamos cualquier otro error inesperado',
'    WHEN OTHERS THEN',
unistr('        RAISE_APPLICATION_ERROR(-20002, ''Ocurri\00F3 un error inesperado al guardar el tr\00E1mite: '' || SQLERRM);'),
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(171377232549038442)
);
wwv_flow_api.component_end;
end;
/
