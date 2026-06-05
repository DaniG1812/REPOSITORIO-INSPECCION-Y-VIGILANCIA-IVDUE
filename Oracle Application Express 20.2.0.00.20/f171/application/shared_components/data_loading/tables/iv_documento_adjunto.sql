prompt --application/shared_components/data_loading/tables/iv_documento_adjunto
begin
--   Manifest
--     IV_DOCUMENTO_ADJUNTO
--   Manifest End
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>156885887846173619
,p_default_application_id=>171
,p_default_id_offset=>0
,p_default_owner=>'IVDUE'
);
wwv_flow_api.create_load_table(
 p_id=>wwv_flow_api.id(172243853705413052)
,p_name=>'subir pdf'
,p_owner=>'#OWNER#'
,p_table_name=>'IV_DOCUMENTO_ADJUNTO'
,p_unique_column_1=>'ID_DOCUMENTO'
,p_is_uk1_case_sensitive=>'N'
,p_is_uk2_case_sensitive=>'N'
,p_is_uk3_case_sensitive=>'N'
,p_skip_validation=>'N'
);
wwv_flow_api.component_end;
end;
/
