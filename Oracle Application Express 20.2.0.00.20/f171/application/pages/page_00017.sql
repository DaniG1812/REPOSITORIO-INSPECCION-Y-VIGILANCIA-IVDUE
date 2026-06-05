prompt --application/pages/page_00017
begin
--   Manifest
--     PAGE: 00017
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
 p_id=>17
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>unistr('Formulario Gesti\00F3n de Funcionarios')
,p_alias=>unistr('FORMULARIO-GESTI\00D3N-DE-FUNCIONARIOS')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Formulario Gesti\00F3n de Funcionarios')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>'var htmldb_delete_message=''"DELETE_CONFIRM_MSG"'';'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604000218'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(168785918887011931)
,p_plug_name=>unistr('Formulario Gesti\00F3n de Funcionarios')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'TABLE'
,p_query_table=>'IV_USUARIO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(168789517775011984)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(168785918887011931)
,p_button_name=>'SAVE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Aplicar cambios'
,p_button_position=>'REGION_TEMPLATE_CHANGE'
,p_button_condition=>'P17_ID_USUARIO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(168788332033011983)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(168785918887011931)
,p_button_name=>'CANCEL'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Cancelar'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.:::'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(168789904073011984)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_api.id(168785918887011931)
,p_button_name=>'CREATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear'
,p_button_position=>'REGION_TEMPLATE_CREATE'
,p_button_condition=>'P17_ID_USUARIO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(168789164075011984)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(168785918887011931)
,p_button_name=>'DELETE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Elimiar'
,p_button_position=>'REGION_TEMPLATE_DELETE'
,p_button_redirect_url=>unistr('javascript:apex.confirm("est\00E1 seguro que desea eliminar",''DELETE'');')
,p_button_execute_validations=>'N'
,p_button_condition=>'P17_ID_USUARIO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_api.create_page_branch(
 p_id=>wwv_flow_api.id(168790288360011984)
,p_branch_action=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168618785270371711)
,p_name=>'P17_PASSWORD'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(168785918887011931)
,p_prompt=>unistr('Contrase\00F1a')
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168618890676371712)
,p_name=>'P_17_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(168785918887011931)
,p_item_source_plug_id=>wwv_flow_api.id(168785918887011931)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>50
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168618952352371713)
,p_name=>'P17_CORREO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(168785918887011931)
,p_item_source_plug_id=>wwv_flow_api.id(168785918887011931)
,p_prompt=>'Correo'
,p_source=>'CORREO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>100
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168619094128371714)
,p_name=>'P17_APELLIDO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(168785918887011931)
,p_item_source_plug_id=>wwv_flow_api.id(168785918887011931)
,p_prompt=>'Apellido'
,p_source=>'APELLIDO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>50
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168619154722371715)
,p_name=>'P17_ESTADO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(168785918887011931)
,p_prompt=>'Estado'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:ACTIVO;ACTIVO,INACTIVO;INACTIVO'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168619354275371717)
,p_name=>'P17_ID_ROL'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_api.id(168785918887011931)
,p_item_source_plug_id=>wwv_flow_api.id(168785918887011931)
,p_source=>'ID_ROL'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168619413188371718)
,p_name=>'P17_FECHA_CREACION'
,p_source_data_type=>'DATE'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(168785918887011931)
,p_item_source_plug_id=>wwv_flow_api.id(168785918887011931)
,p_source=>'FECHA_CREACION'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168619636611371720)
,p_name=>'P17_PASSWORD_SALT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_api.id(168785918887011931)
,p_item_source_plug_id=>wwv_flow_api.id(168785918887011931)
,p_source=>'PASSWORD_SALT'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168619716870371721)
,p_name=>'P17_PASSWORD_HASH'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_api.id(168785918887011931)
,p_item_source_plug_id=>wwv_flow_api.id(168785918887011931)
,p_source=>'PASSWORD_HASH'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(168786271631011931)
,p_name=>'P17_ID_USUARIO'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(168785918887011931)
,p_item_source_plug_id=>wwv_flow_api.id(168785918887011931)
,p_source=>'ID_USUARIO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(168619292086371716)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GENERAR_PASSWORD'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    v_salt varchar2(100);',
'begin',
'',
'    v_salt := IV_AUTH_PKG.generar_salt;',
'',
'    :P17_PASSWORD_SALT := v_salt;',
'',
'    :P17_PASSWORD_HASH :=',
'        IV_AUTH_PKG.hash_password(',
'            :P17_PASSWORD,',
'            v_salt',
'        );',
'',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(168789904073011984)
,p_process_when=>'P17_PASSWORD'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(168619527764371719)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'ASIGNAR_ROL_FUNCIONARIO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID_ROL',
'into :P17_ID_ROL',
'from IV_ROL',
'where NOMBRE = ''Funcionario'';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(168790739499011984)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_api.id(168785918887011931)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>unistr('Initialize form Formulario Gesti\00F3n de Funcionarios')
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(173405389453939219)
,p_process_sequence=>40
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GUARDAR '
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_id_usuario   NUMBER;',
'    v_salt         VARCHAR2(64);',
'    v_hash         VARCHAR2(64);',
'    v_id_rol_func  CONSTANT NUMBER := 3; -- ID del rol ''Funcionario''',
'BEGIN',
'    ------------------------------------------------------------',
unistr('    -- 1. ELIMINAR (si el bot\00F3n es DELETE)'),
'    ------------------------------------------------------------',
'    IF :REQUEST = ''DELETE'' THEN',
'        DELETE FROM IV_USUARIO',
'        WHERE ID_USUARIO = :P17_ID_USUARIO;',
'        ',
'        IF SQL%ROWCOUNT > 0 THEN',
'            apex_application.g_print_success_message := ''Usuario eliminado correctamente.'';',
'        ELSE',
'            apex_error.add_error(',
unistr('                p_message          => ''No se encontr\00F3 el usuario.'','),
'                p_display_location => apex_error.c_inline_in_notification',
'            );',
'        END IF;',
'        RETURN;',
'    END IF;',
'',
'    ------------------------------------------------------------',
'    -- 2. INSERT (si no existe ID)',
'    ------------------------------------------------------------',
'    IF :P17_ID_USUARIO IS NULL THEN',
unistr('        -- Generar salt y hash SOLO si hay contrase\00F1a'),
'        IF :P17_PASSWORD IS NOT NULL THEN',
'            v_salt := IV_AUTH_PKG.generar_salt;',
'            v_hash := IV_AUTH_PKG.hash_password(:P17_PASSWORD, v_salt);',
'        ELSE',
unistr('            -- Si no hay contrase\00F1a, usar valores por defecto? Mejor exigirla.'),
'            apex_error.add_error(',
unistr('                p_message          => ''Debe ingresar una contrase\00F1a para el nuevo usuario.'','),
'                p_display_location => apex_error.c_inline_in_notification',
'            );',
'            RETURN;',
'        END IF;',
'',
'        SELECT SEQ_IV_USUARIO.NEXTVAL INTO v_id_usuario FROM DUAL;',
'',
'        INSERT INTO IV_USUARIO (',
'            ID_USUARIO,',
'            NOMBRE,',
'            APELLIDO,',
'            CORREO,',
'            ID_ROL,',
'            ESTADO,',
'            FECHA_CREACION,',
'            PASSWORD_SALT,',
'            PASSWORD_HASH',
'        ) VALUES (',
'            v_id_usuario,',
'            UPPER(TRIM(:P_17_NOMBRE)),       -- Corregido: P_17_NOMBRE',
'            UPPER(TRIM(:P17_APELLIDO)),',
'            LOWER(TRIM(:P17_CORREO)),',
'            v_id_rol_func,',
'            NVL(:P17_ESTADO, ''ACTIVO''),',
'            SYSDATE,',
'            v_salt,',
'            v_hash',
'        );',
'',
'        :P17_ID_USUARIO := v_id_usuario;',
'        apex_application.g_print_success_message := ''Usuario creado correctamente.'';',
'',
'    ------------------------------------------------------------',
'    -- 3. UPDATE (si existe ID)',
'    ------------------------------------------------------------',
'    ELSE',
unistr('        -- Solo actualizar password si se ingres\00F3 una nueva'),
'        IF :P17_PASSWORD IS NOT NULL THEN',
'            v_salt := IV_AUTH_PKG.generar_salt;',
'            v_hash := IV_AUTH_PKG.hash_password(:P17_PASSWORD, v_salt);',
'            ',
'            UPDATE IV_USUARIO',
'            SET NOMBRE      = UPPER(TRIM(:P_17_NOMBRE)),   -- Corregido',
'                APELLIDO    = UPPER(TRIM(:P17_APELLIDO)),',
'                CORREO      = LOWER(TRIM(:P17_CORREO)),',
'                ESTADO      = :P17_ESTADO,',
'                PASSWORD_SALT = v_salt,',
'                PASSWORD_HASH = v_hash',
'            WHERE ID_USUARIO = :P17_ID_USUARIO;',
'        ELSE',
unistr('            -- Conservar la contrase\00F1a existente'),
'            UPDATE IV_USUARIO',
'            SET NOMBRE      = UPPER(TRIM(:P_17_NOMBRE)),   -- Corregido',
'                APELLIDO    = UPPER(TRIM(:P17_APELLIDO)),',
'                CORREO      = LOWER(TRIM(:P17_CORREO)),',
'                ESTADO      = :P17_ESTADO',
'            WHERE ID_USUARIO = :P17_ID_USUARIO;',
'        END IF;',
'',
'        apex_application.g_print_success_message := ''Usuario actualizado correctamente.'';',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
