prompt --application/pages/page_00020
begin
--   Manifest
--     PAGE: 00020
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
 p_id=>20
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'Carga PDF'
,p_alias=>'CARGA-PDF'
,p_step_title=>'Carga PDF'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260527134940'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(172197923251010805)
,p_plug_name=>'Cargar Documento'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172198337894010809)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_api.id(172197923251010805)
,p_button_name=>'GUARDAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Guardar'
,p_button_position=>'BODY'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172198061130010806)
,p_name=>'P20_ID_TRAMITE_REQUISITO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(172197923251010805)
,p_prompt=>'P20_ID_TRAMITE_REQUISITO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_03=>'right'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172198279248010808)
,p_name=>'P20_ARCHIVO'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(172197923251010805)
,p_prompt=>'Archivo PDF'
,p_display_as=>'NATIVE_FILE'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'DB_COLUMN'
,p_attribute_06=>'Y'
,p_attribute_08=>'attachment'
,p_attribute_11=>'.pdf,.jpg,.png,.doc,.docx'
,p_attribute_12=>'DROPZONE_BLOCK'
,p_attribute_15=>'10240'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172198517659010811)
,p_name=>'ID_USUARIO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(172197923251010805)
,p_prompt=>'Id Usuario'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID_USUARIO',
'FROM IV_USUARIO',
'WHERE CORREO = :APP_USER'))
,p_source_type=>'EXPRESSION'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_03=>'right'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172198677574010812)
,p_name=>'ID_USUARIO_USER'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(172197923251010805)
,p_prompt=>'Id Usuario User'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov_language=>'PLSQL'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    ID_USUARIO,',
'    NOMBRE,',
'    APELLIDO,',
'    CORREO',
'FROM IV_USUARIO',
'WHERE UPPER(NOMBRE) = UPPER(''ADMIN'');'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172198474116010810)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SUBIR_RUTA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_file_name     VARCHAR2(200);',
'    l_mime_type     VARCHAR2(255);',
'    l_blob          BLOB;',
'    l_file          UTL_FILE.FILE_TYPE;',
'    l_buffer        RAW(32767);',
'    l_amount        BINARY_INTEGER := 32767;',
'    l_pos           INTEGER := 1;',
'    l_blob_length   INTEGER;',
'    l_ruta_base     VARCHAR2(500) := ''/Backup/Server/DirOraRamon/IvDue/'';',
'BEGIN',
'    -- Validar que el archivo ha sido subido en el elemento P2_ARCHIVO',
unistr('    -- Nota: Aseg\00FArate de que :P2_ARCHIVO contenga el nombre del archivo en la tabla temporal'),
'    IF :P2_ARCHIVO IS NOT NULL THEN',
'',
'        -- 1. Obtener el archivo desde la tabla temporal de APEX',
'        SELECT filename, mime_type, blob_content',
'        INTO   l_file_name, l_mime_type, l_blob',
'        FROM apex_application_temp_files',
'        WHERE name = :P2_ARCHIVO;',
'',
'        l_blob_length := DBMS_LOB.getlength(l_blob);',
'',
unistr('        -- 2. Guardar f\00EDsicamente en el servidor usando el directorio IVDUE'),
'        l_file := UTL_FILE.fopen(''IVDUE'', l_file_name, ''wb'', 32767);',
'',
'        WHILE l_pos <= l_blob_length LOOP',
'            l_amount := LEAST(32767, l_blob_length - l_pos + 1);',
'            DBMS_LOB.read(l_blob, l_amount, l_pos, l_buffer);',
'            UTL_FILE.put_raw(l_file, l_buffer, TRUE);',
'            l_pos := l_pos + l_amount;',
'        END LOOP;',
'',
'        UTL_FILE.fclose(l_file);',
'',
'        -- 3. Insertar el registro en IV_DOCUMENTO_ADJUNTO',
'        -- Se asume que :P2_TRAMITE_REQUISITO es el ID necesario para la FK_DOC_TRR',
'        INSERT INTO IV_DOCUMENTO_ADJUNTO (',
'            ID_DOCUMENTO,',
'            ID_TRAMITE_REQUISITO,',
'            NOMBRE_ARCHIVO,',
'            RUTA_ARCHIVO,',
'            FECHA_CARGA',
'        ) VALUES (',
'            SEQ_IV_DOCUMENTO_ADJUNTO.NEXTVAL,',
'            :P2_TRAMITE_REQUISITO,',
'            l_file_name,',
'            l_ruta_base || l_file_name,',
'            SYSDATE',
'        );',
'',
'    END IF;',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        IF UTL_FILE.is_open(l_file) THEN',
'            UTL_FILE.fclose(l_file);',
'        END IF;',
'        RAISE_APPLICATION_ERROR(-20001, ''Error al procesar el archivo: '' || SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(172198337894010809)
);
wwv_flow_api.component_end;
end;
/
