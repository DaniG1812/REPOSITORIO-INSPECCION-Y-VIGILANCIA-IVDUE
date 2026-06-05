prompt --application/shared_components/security/authorizations/auth_usuario_activo
begin
--   Manifest
--     SECURITY SCHEME: AUTH_USUARIO_ACTIVO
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
 p_id=>wwv_flow_api.id(168624650671563030)
,p_name=>'AUTH_USUARIO_ACTIVO'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'return IV_AUTHZ_PKG.tiene_rol(',
'    :APP_USER,',
'    ''Funcionario:Administrador:SuperAdmin''',
');'))
,p_error_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('No tienes acceso a esta p\00E1gina'),
''))
,p_caching=>'BY_USER_BY_SESSION'
);
wwv_flow_api.component_end;
end;
/
