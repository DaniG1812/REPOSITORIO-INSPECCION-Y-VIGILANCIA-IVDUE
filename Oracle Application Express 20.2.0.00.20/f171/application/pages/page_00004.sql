prompt --application/pages/page_00004
begin
--   Manifest
--     PAGE: 00004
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
 p_id=>4
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'subir pdf'
,p_alias=>'SUBIR-PDF'
,p_page_mode=>'MODAL'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>'var htmldb_delete_message=''"DELETE_CONFIRM_MSG"'';'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260602165532'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(172353157123464119)
,p_plug_name=>'Subir Requisito'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'TABLE'
,p_query_table=>'IV_DOCUMENTO_ADJUNTO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172361027749464281)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(172353157123464119)
,p_button_name=>'SAVE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Aplicar Cambios'
,p_button_position=>'REGION_TEMPLATE_CHANGE'
,p_button_condition=>'P4_ID_DOCUMENTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172359848941464280)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(172353157123464119)
,p_button_name=>'CANCEL'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Cancelar'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172361418698464281)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_api.id(172353157123464119)
,p_button_name=>'CREATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear'
,p_button_position=>'REGION_TEMPLATE_CREATE'
,p_button_condition=>'P4_ID_DOCUMENTO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172360682251464281)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(172353157123464119)
,p_button_name=>'DELETE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'eliminar '
,p_button_position=>'REGION_TEMPLATE_DELETE'
,p_button_redirect_url=>'javascript:apex.confirm(htmldb_delete_message,''DELETE'');'
,p_button_execute_validations=>'N'
,p_button_condition=>'P4_ID_DOCUMENTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172198709184010813)
,p_name=>'P4_ARCHIVO'
,p_source_data_type=>'BLOB'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_api.id(172353157123464119)
,p_item_source_plug_id=>wwv_flow_api.id(172353157123464119)
,p_prompt=>'Archivo'
,p_source=>'ARCHIVO_CARGADO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_FILE'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'APEX_APPLICATION_TEMP_FILES'
,p_attribute_09=>'SESSION'
,p_attribute_10=>'N'
,p_attribute_11=>'.pdf,.jpg,.png,.doc,.docx'
,p_attribute_12=>'DROPZONE_BLOCK'
,p_attribute_13=>'Subir archivo'
,p_attribute_14=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Arrastra y suelta o haz clic para seleccionarlo (PDF, im\00E1genes o Word)'),
''))
,p_attribute_15=>'10240'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172353511133464119)
,p_name=>'P4_ID_DOCUMENTO'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(172353157123464119)
,p_item_source_plug_id=>wwv_flow_api.id(172353157123464119)
,p_source=>'ID_DOCUMENTO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172353814509464155)
,p_name=>'P4_ID_TRAMITE_REQUISITO'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(172353157123464119)
,p_item_source_plug_id=>wwv_flow_api.id(172353157123464119)
,p_prompt=>'ID TRAMITE_REQUISITO'
,p_source=>'ID_TRAMITE_REQUISITO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_api.id(159480963561740582)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172354249887464173)
,p_name=>'P4_NOMBRE_ARCHIVO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(172353157123464119)
,p_item_source_plug_id=>wwv_flow_api.id(172353157123464119)
,p_source=>'NOMBRE_ARCHIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172354692873464191)
,p_name=>'P4_RUTA_ARCHIVO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_api.id(172353157123464119)
,p_item_source_plug_id=>wwv_flow_api.id(172353157123464119)
,p_source=>'RUTA_ARCHIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172355007361464208)
,p_name=>'P4_ID_USUARIO_CARGA'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(172353157123464119)
,p_item_source_plug_id=>wwv_flow_api.id(172353157123464119)
,p_source=>'ID_USUARIO_CARGA'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172355432148464226)
,p_name=>'P4_FECHA_CARGA'
,p_source_data_type=>'DATE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_api.id(172353157123464119)
,p_item_source_plug_id=>wwv_flow_api.id(172353157123464119)
,p_source=>'FECHA_CARGA'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175570268990785303)
,p_name=>'P4_ID_TRAMITE'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_api.id(172353157123464119)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(175570373382785304)
,p_name=>'New'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(172359848941464280)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(175570454295785305)
,p_event_id=>wwv_flow_api.id(175570373382785304)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172362258775464282)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Process form subir pdf'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_file_name   VARCHAR2(255);',
'    l_mime_type   VARCHAR2(255);',
'    l_blob        BLOB;',
'    l_file        UTL_FILE.FILE_TYPE;',
'    l_buffer      RAW(32767);',
'    l_amount      BINARY_INTEGER := 32767;',
'    l_pos         INTEGER := 1;',
'    l_blob_length INTEGER;',
'    l_path        CONSTANT VARCHAR2(500) := ''/Backup/Server/DirOraRamon/IvDue/'';',
'    v_id_usuario  NUMBER; ',
'    v_estado_tramite VARCHAR2(50);',
'BEGIN',
'    SELECT t.ESTADO_TRAMITE',
'      INTO v_estado_tramite',
'      FROM IV_TRAMITE t',
'      JOIN IV_TRAMITE_REQUISITO tr ON t.ID_TRAMITE = tr.ID_TRAMITE',
'     WHERE tr.ID_TRAMITE_REQUISITO = :P4_ID_TRAMITE_REQUISITO;',
'',
'    IF v_estado_tramite = ''FINALIZADO'' THEN',
unistr('        RAISE_APPLICATION_ERROR(-20002, ''Acci\00F3n no permitida: El tr\00E1mite se encuentra FINALIZADO y no admite nuevos documentos.'');'),
'    END IF;',
'',
unistr('    -- 2. L\00F3gica de subida (Consolidada en un solo bloque fluido)'),
'    IF :P4_ARCHIVO IS NOT NULL THEN',
'        ',
'        -- Capturar el ID del usuario de forma segura',
'        BEGIN',
'            SELECT ID_USUARIO',
'              INTO v_id_usuario',
'              FROM IV_USUARIO',
'             WHERE UPPER(CORREO) = UPPER(:APP_USER);',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_id_usuario := NULL; ',
'        END;',
'',
'        -- Obtener datos del archivo temporal',
'        SELECT filename, mime_type, blob_content ',
'          INTO l_file_name, l_mime_type, l_blob',
'          FROM apex_application_temp_files ',
'         WHERE name = :P4_ARCHIVO;',
'',
'        l_blob_length := DBMS_LOB.getlength(l_blob);',
'',
unistr('        -- Abrir y escribir archivo f\00EDsico en el servidor'),
'        l_file := UTL_FILE.fopen(''IVDUE'', l_file_name, ''wb'', 32767);',
'        WHILE l_pos <= l_blob_length LOOP',
'            l_amount := LEAST(32767, l_blob_length - l_pos + 1);',
'            DBMS_LOB.read(l_blob, l_amount, l_pos, l_buffer);',
'            UTL_FILE.put_raw(l_file, l_buffer, TRUE);',
'            l_pos := l_pos + l_amount;',
'        END LOOP;',
'        UTL_FILE.fclose(l_file);',
'',
unistr('        -- Inserci\00F3n en la tabla'),
'        INSERT INTO IV_DOCUMENTO_ADJUNTO (',
'            ID_DOCUMENTO, ',
'            ID_TRAMITE_REQUISITO, ',
'            NOMBRE_ARCHIVO, ',
'            RUTA_ARCHIVO, ',
'            ID_USUARIO_CARGA,',
'            FECHA_CARGA,',
'            MIMETYPE',
'        ) VALUES (',
'            SEQ_DOCUMENTO.NEXTVAL, ',
'            :P4_ID_TRAMITE_REQUISITO, ',
'            l_file_name, ',
'            l_path || l_file_name, ',
'            v_id_usuario,',
'            SYSDATE,',
'            l_mime_type',
'        );',
'        ',
unistr('        -- Retornar el ID generado a los \00EDtems de la p\00E1gina'),
'        :P4_ID_DOCUMENTO := SEQ_DOCUMENTO.CURRVAL;',
'        :P4_ID_USUARIO_CARGA := v_id_usuario;',
'    END IF;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        IF UTL_FILE.is_open(l_file) THEN',
'            UTL_FILE.fclose(l_file);',
'        END IF;',
'        RAISE;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(174633368205593410)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'CERRAR_MODAL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(172361418698464281)
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172361820485464282)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_api.id(172353157123464119)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form subir pdf'
);
wwv_flow_api.component_end;
end;
/
