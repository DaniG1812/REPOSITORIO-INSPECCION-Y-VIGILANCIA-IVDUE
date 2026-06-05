prompt --application/shared_components/security/authentications/iv_auth_custom2
begin
--   Manifest
--     AUTHENTICATION: IV_AUTH_CUSTOM2
--   Manifest End
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>156885887846173619
,p_default_application_id=>171
,p_default_id_offset=>0
,p_default_owner=>'IVDUE'
);
wwv_flow_api.create_authentication(
 p_id=>wwv_flow_api.id(168482638792189085)
,p_name=>'IV_AUTH_CUSTOM2'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attribute_03=>'IV_AUTH_PKG.autenticar'
,p_attribute_05=>'N'
,p_invalid_session_type=>'LOGIN'
,p_logout_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
);
wwv_flow_api.component_end;
end;
/
