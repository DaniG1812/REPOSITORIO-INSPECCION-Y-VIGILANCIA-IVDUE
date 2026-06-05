prompt --application/shared_components/security/authorizations/auth_funcionario
begin
--   Manifest
--     SECURITY SCHEME: AUTH_FUNCIONARIO
--   Manifest End
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>156885887846173619
,p_default_application_id=>171
,p_default_id_offset=>0
,p_default_owner=>'IVDUE'
);
wwv_flow_api.create_security_scheme(
 p_id=>wwv_flow_api.id(168615224396160285)
,p_name=>'AUTH_FUNCIONARIO'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attribute_01=>'return IV_AUTHZ_PKG.tiene_rol(:APP_USER, ''Funcionario'');'
,p_error_message=>unistr('No tienes acceso a esta p\00E1gina')
,p_caching=>'BY_USER_BY_SESSION'
);
wwv_flow_api.component_end;
end;
/
