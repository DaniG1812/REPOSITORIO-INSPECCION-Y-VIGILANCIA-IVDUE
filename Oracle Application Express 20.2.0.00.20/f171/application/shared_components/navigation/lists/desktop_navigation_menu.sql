prompt --application/shared_components/navigation/lists/desktop_navigation_menu
begin
--   Manifest
--     LIST: Desktop Navigation Menu
--   Manifest End
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>156885887846173619
,p_default_application_id=>171
,p_default_id_offset=>0
,p_default_owner=>'IVDUE'
);
wwv_flow_api.create_list(
 p_id=>wwv_flow_api.id(159364716885740498)
,p_name=>'Desktop Navigation Menu'
,p_list_status=>'PUBLIC'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(166585246273758641)
,p_list_item_display_sequence=>10010
,p_list_item_link_text=>'INSTITUCIONES'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:2:::'
,p_list_item_icon=>'fa-address-card-o'
,p_security_scheme=>wwv_flow_api.id(168615224396160285)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(166586255013790807)
,p_list_item_display_sequence=>10020
,p_list_item_link_text=>'CIRCULARES'
,p_list_item_link_target=>'f?p=&APP_ID.:5:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-briefcase'
,p_security_scheme=>wwv_flow_api.id(168615404393170730)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(171484678460192696)
,p_list_item_display_sequence=>10110
,p_list_item_link_text=>'Novedades'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-newspaper-o'
,p_parent_list_item_id=>wwv_flow_api.id(166586255013790807)
,p_security_scheme=>wwv_flow_api.id(168615404393170730)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(171492984044213260)
,p_list_item_display_sequence=>10120
,p_list_item_link_text=>'Requisitos'
,p_list_item_link_target=>'f?p=&APP_ID.:30:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-check-square-o'
,p_parent_list_item_id=>wwv_flow_api.id(166586255013790807)
,p_security_scheme=>wwv_flow_api.id(168615404393170730)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(175313944855198887)
,p_list_item_display_sequence=>10150
,p_list_item_link_text=>unistr('Dise\00F1ar')
,p_list_item_link_target=>'f?p=&APP_ID.:38:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-map-o'
,p_parent_list_item_id=>wwv_flow_api.id(166586255013790807)
,p_security_scheme=>wwv_flow_api.id(168615404393170730)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(175550093391417945)
,p_list_item_display_sequence=>10160
,p_list_item_link_text=>'Ver todas'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>' fa-history'
,p_parent_list_item_id=>wwv_flow_api.id(166586255013790807)
,p_security_scheme=>wwv_flow_api.id(168615404393170730)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(166586795816833482)
,p_list_item_display_sequence=>10030
,p_list_item_link_text=>'REPORTES'
,p_list_item_link_target=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-bar-chart'
,p_security_scheme=>'!'||wwv_flow_api.id(168615087179149668)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(169092169599565392)
,p_list_item_display_sequence=>10060
,p_list_item_link_text=>unistr('ADMINISTRACI\00D3N')
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user-wrench'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'FROM IV_USUARIO',
'WHERE TRIM(UPPER(CORREO)) = TRIM(UPPER(:APP_USER))',
'  AND ID_ROL IN (1, 2)'))
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(169124228837848994)
,p_list_item_display_sequence=>10070
,p_list_item_link_text=>unistr('Gesti\00F3n de Funcionarios')
,p_list_item_link_target=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-users'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'FROM IV_USUARIO',
'WHERE TRIM(UPPER(CORREO)) = TRIM(UPPER(:APP_USER))',
'  AND ID_ROL = 1'))
,p_parent_list_item_id=>wwv_flow_api.id(169092169599565392)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(169124553885855430)
,p_list_item_display_sequence=>10080
,p_list_item_link_text=>unistr('Gesti\00F3n de Administradores')
,p_list_item_link_target=>'f?p=&APP_ID.:18:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-user-secret'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'FROM IV_USUARIO',
'WHERE TRIM(UPPER(CORREO)) = TRIM(UPPER(:APP_USER))',
'  AND ID_ROL = 2'))
,p_parent_list_item_id=>wwv_flow_api.id(169092169599565392)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(169125598574883831)
,p_list_item_display_sequence=>10090
,p_list_item_link_text=>unistr('CONFIGURACI\00D3N')
,p_list_item_link_target=>'f?p=&APP_ID.:10000:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-cogs'
,p_security_scheme=>wwv_flow_api.id(168615087179149668)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(175104254234596132)
,p_list_item_display_sequence=>10130
,p_list_item_link_text=>'NOVEDADES'
,p_list_item_link_target=>'f?p=&APP_ID.:28:&SESSION.::&DEBUG.:28:::'
,p_list_item_icon=>'fa-newspaper-o'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 FROM IV_USUARIO ',
'WHERE TRIM(UPPER(CORREO)) = TRIM(UPPER(:APP_USER))',
'  AND ID_ROL NOT IN (1, 2)'))
,p_security_scheme=>wwv_flow_api.id(168615224396160285)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.create_list_item(
 p_id=>wwv_flow_api.id(175207546675986648)
,p_list_item_display_sequence=>10140
,p_list_item_link_text=>'EXPORTAR'
,p_list_item_link_target=>'f?p=&APP_ID.:35:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-share-square-o'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 FROM IV_USUARIO ',
'WHERE TRIM(UPPER(CORREO)) = TRIM(UPPER(:APP_USER))',
'  AND ID_ROL NOT IN (2)'))
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_api.component_end;
end;
/
