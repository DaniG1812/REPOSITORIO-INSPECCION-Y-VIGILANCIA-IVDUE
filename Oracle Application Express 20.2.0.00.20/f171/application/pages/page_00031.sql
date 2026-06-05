prompt --application/pages/page_00031
begin
--   Manifest
--     PAGE: 00031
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
 p_id=>31
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'mostrar pdf'
,p_alias=>'MOSTRAR-PDF'
,p_step_title=>'mostrar pdf'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260527131438'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172201153619010837)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'New'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_bfile   bfile;',
'    l_blob    blob;',
'begin',
'    dbms_lob.createtemporary(l_blob, TRUE);',
'',
'    l_bfile := bfilename(',
'        ''IVDUE'',',
'        ''79_MODELORELACIONALGOB2026.pdf''',
'    );',
'',
'    dbms_lob.fileopen(l_bfile, dbms_lob.file_readonly);',
'',
'    dbms_lob.loadfromfile(',
'        dest_lob    => l_blob,',
'        src_lob     => l_bfile,',
'        amount      => dbms_lob.getlength(l_bfile)',
'    );',
'',
'    dbms_lob.fileclose(l_bfile);',
'',
'    owa_util.mime_header(''application/pdf'', FALSE);',
'',
'    htp.p(',
'        ''Content-Length: '' ||',
'        dbms_lob.getlength(l_blob)',
'    );',
'',
'    htp.p(',
'        ''Content-Disposition: inline; filename="79_MODELORELACIONALGOB2026.pdf"''',
'    );',
'',
'    owa_util.http_header_close;',
'',
'    wpg_docload.download_file(l_blob);',
'',
'    apex_application.stop_apex_engine;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
