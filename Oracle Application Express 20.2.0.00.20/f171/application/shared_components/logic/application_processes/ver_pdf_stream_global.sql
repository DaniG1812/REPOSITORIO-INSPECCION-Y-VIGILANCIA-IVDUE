prompt --application/shared_components/logic/application_processes/ver_pdf_stream_global
begin
--   Manifest
--     APPLICATION PROCESS: VER_PDF_STREAM_GLOBAL
--   Manifest End
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>156885887846173619
,p_default_application_id=>171
,p_default_id_offset=>0
,p_default_owner=>'IVDUE'
);
wwv_flow_api.create_flow_process(
 p_id=>wwv_flow_api.id(175870985278060000)
,p_process_sequence=>1
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'VER_PDF_STREAM_GLOBAL'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_bfile         BFILE;',
'    v_nombre        VARCHAR2(255);',
'    v_mimetype      VARCHAR2(255);',
'    l_blob          BLOB;',
'    l_dest_offset   NUMBER := 1;',
'    l_src_offset    NUMBER := 1;',
'    v_id_documento  NUMBER;',
'BEGIN',
'    -- Capturamos el ID del documento usando la variable AJAX global x01',
'    v_id_documento := TO_NUMBER(apex_application.g_x01);',
'',
'    IF v_id_documento IS NULL THEN',
'        OWA_UTIL.mime_header(''text/plain'', FALSE);',
'        OWA_UTIL.http_header_close;',
'        HTP.p(''Error: ID de documento invalido o no suministrado.'');',
'        RETURN;',
'    END IF;',
'',
'    -- Buscar metadatos del archivo',
'    SELECT NOMBRE_ARCHIVO, MIMETYPE',
'      INTO v_nombre, v_mimetype',
'      FROM IV_DOCUMENTO_ADJUNTO',
'     WHERE ID_DOCUMENTO = v_id_documento;',
'',
unistr('    -- Apuntar al directorio f\00EDsico en el servidor'),
'    l_bfile := BFILENAME(''IVDUE'', v_nombre);',
'    ',
unistr('    -- Comprobaci\00F3n segura de existencia f\00EDsica en disco'),
'    IF DBMS_LOB.FILEEXISTS(l_bfile) = 1 THEN',
'        ',
'        DBMS_LOB.createtemporary(l_blob, TRUE);',
'        DBMS_LOB.fileopen(l_bfile, DBMS_LOB.file_readonly);',
'        ',
'        DBMS_LOB.loadblobfromfile (',
'            dest_lob    => l_blob,',
'            src_bfile   => l_bfile,',
'            amount      => DBMS_LOB.lobmaxsize,',
'            dest_offset => l_dest_offset,',
'            src_offset  => l_src_offset',
'        );',
'        DBMS_LOB.fileclose(l_bfile);',
'',
'        -- Configurar encabezados HTTP limpios para el iframe',
'        OWA_UTIL.mime_header(NVL(v_mimetype, ''application/pdf''), FALSE);',
'        HTP.p(''Content-Length: '' || DBMS_LOB.getlength(l_blob));',
'        HTP.p(''Content-Disposition: inline; filename="'' || v_nombre || ''"'');',
'        OWA_UTIL.http_header_close;',
'        ',
'        -- Transmitir el flujo binario de forma segura',
'        WPG_DOCLOAD.download_file(l_blob);',
'        DBMS_LOB.freetemporary(l_blob);',
'        ',
'        -- Detener hilos de APEX para que ORDS procese el stream purificado',
'        APEX_APPLICATION.STOP_APEX_ENGINE;',
'    ELSE',
'        OWA_UTIL.mime_header(''text/plain'', FALSE);',
'        OWA_UTIL.http_header_close;',
'        HTP.p(''ERROR: El archivo fisico no existe en el directorio de almacenamiento.'');',
'    END IF;',
'',
'EXCEPTION',
'    WHEN APEX_APPLICATION.E_STOP_APEX_ENGINE THEN',
'        NULL;',
'    WHEN OTHERS THEN',
'        IF DBMS_LOB.isopen(l_bfile) = 1 THEN',
'            DBMS_LOB.fileclose(l_bfile);',
'        END IF;',
'        RAISE;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_security_scheme=>'MUST_NOT_BE_PUBLIC_USER'
);
wwv_flow_api.component_end;
end;
/
