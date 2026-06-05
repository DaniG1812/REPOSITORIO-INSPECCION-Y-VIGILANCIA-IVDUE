prompt --application/pages/page_00032
begin
--   Manifest
--     PAGE: 00032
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
 p_id=>32
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'IV_IE_FORM'
,p_alias=>'IV-IE-FORM'
,p_page_mode=>'MODAL'
,p_step_title=>'IV_IE_FORM'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>'var htmldb_delete_message=''"DELETE_CONFIRM_MSG"'';'
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_api.id(168615224396160285)
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260526104337'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(340143558846319872)
,p_plug_name=>unistr('Registrar Instituci\00F3n')
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159390847293740517)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'TABLE'
,p_query_table=>'IV_ENTIDAD_BASE'
,p_include_rowid_column=>true
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_required_role=>wwv_flow_api.id(168615224396160285)
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(340147434835319963)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159391811757740518)
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_attribute_01=>'N'
,p_attribute_02=>'TEXT'
,p_attribute_03=>'Y'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172977930595288680)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(340147434835319963)
,p_button_name=>'CANCEL'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Cancelar'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172978349518288681)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(340147434835319963)
,p_button_name=>'DELETE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_image_alt=>'Eliminar'
,p_button_position=>'REGION_TEMPLATE_DELETE'
,p_button_redirect_url=>'javascript:apex.confirm(htmldb_delete_message,''DELETE'');'
,p_button_execute_validations=>'N'
,p_button_condition=>'P32_ID_ENTIDAD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172978749970288681)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(340147434835319963)
,p_button_name=>'SAVE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Aplicar cambios'
,p_button_position=>'REGION_TEMPLATE_NEXT'
,p_button_condition=>'P32_ID_ENTIDAD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(172979196238288681)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_api.id(340147434835319963)
,p_button_name=>'CREATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(159481778924740585)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear'
,p_button_position=>'REGION_TEMPLATE_NEXT'
,p_button_condition=>'P32_ID_ENTIDAD'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172968540609288671)
,p_name=>'P32_NOMBRE_EE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Nombre'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172968935772288673)
,p_name=>'P32_TIPO_ESTABLECIMIENTO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Tipo Establecimiento'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:Instituci\00F3n Educativa;INSTITUCION EDUCATIVA,Centro Educativo;CENTRO EDUCATIVO,ETDH;ETDH')
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172969381173288673)
,p_name=>'P32_NIT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Nit'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172969791558288674)
,p_name=>'P32_CODIGO_DANE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_item_source_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Codigo Dane'
,p_source=>'CODIGO_DANE'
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
 p_id=>wwv_flow_api.id(172970152586288674)
,p_name=>'P32_CORREO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Correo'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172970560083288674)
,p_name=>'P32_TELEFONO'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Telefono'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172970953357288674)
,p_name=>'P32_RESPONSABLE'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Responsable'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172971329159288674)
,p_name=>'P32_ZONA'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Zona'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:Urbano;URBANO,Rural;RURAL'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172971762932288675)
,p_name=>'P32_RESOLUCION_APROB_IE'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>unistr('Resoluci\00F3n de aprobaci\00F3n ')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172972151369288675)
,p_name=>'P32_SECTOR'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Sector'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:Oficial (P\00FAblico);OFICIAL,No Oficial (Privado);NO OFICIAL')
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172972507221288675)
,p_name=>'P32_RESOLUCION_ETDH'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>unistr('Resoluci\00F3n')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172972999314288675)
,p_name=>'P32_PROGRAMA'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Programa'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172973317926288675)
,p_name=>'P32_NIVEL_FORMACION'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>unistr('Nivel de formaci\00F3n')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:T\00E9cnico;TECNICO,Auxiliar;AUXILIAR,Otro;OTRO')
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172973785315288675)
,p_name=>'P32_MODALIDAD_ETDH'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Modalidad'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:Presencial;PRESENCIAL,Virtual;VIRTUAL,A Distancia;A DISTANCIA'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172974130469288676)
,p_name=>'P32_RESOLUCION_APROB_ETDH'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>unistr('Resolucion Aprobaci\00F3n')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172974501618288676)
,p_name=>'P32_DURACION_MESES'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Duracion Meses'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_03=>'right'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172974966949288676)
,p_name=>'P32_MUNICIPIO'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Municipio'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOMBRE as display_value, ',
'       ID_MUNICIPIO as return_value',
'FROM IVDUE.IV_MUNICIPIO',
unistr('WHERE UPPER(NOMBRE) <> ''POPAY\00C1N'' -- Mantengo tu regla de excluir Popay\00E1n'),
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'POPUP'
,p_attribute_02=>'FIRST_ROWSET'
,p_attribute_03=>'N'
,p_attribute_04=>'N'
,p_attribute_05=>'Y'
,p_attribute_06=>'0'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172975384243288676)
,p_name=>'P32_ID_ENTIDAD'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172975779170288676)
,p_name=>'P32_DIRECCION'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Direccion'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172976198071288677)
,p_name=>'P32_TIPO_POBLACION'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>unistr('Tipo poblaci\00F3n')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOMBRE as display_value, ID_TIPO_POBLACION as return_value ',
'FROM IV_TIPO_POBLACION ORDER BY NOMBRE'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172976529313288677)
,p_name=>'P32_ESPECIALIDAD'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_api.id(340143558846319872)
,p_prompt=>'Especialidad'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(172979605231288681)
,p_validation_name=>'Formulario obligatorio'
,p_validation_sequence=>10
,p_validation=>'P32_CODIGO_DANE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('El C\00F3digo DANE es obligatorio para Instituciones y Centros Educativos.')
,p_validation_condition=>'P32_TIPO_ESTABLECIMIENTO'
,p_validation_condition2=>'ETDH'
,p_validation_condition_type=>'VAL_OF_ITEM_IN_COND_NOT_EQ_COND2'
,p_when_button_pressed=>wwv_flow_api.id(172979196238288681)
,p_associated_item=>wwv_flow_api.id(172969791558288674)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(172980330519288682)
,p_name=>'Cancel Dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(172977930595288680)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172980892456288682)
,p_event_id=>wwv_flow_api.id(172980330519288682)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(172983622615288684)
,p_name=>'Cambiar Obligatoriedad DANE'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P32_TIPO_ESTABLECIMIENTO'
,p_condition_element=>'P32_TIPO_ESTABLECIMIENTO'
,p_triggering_condition_type=>'NOT_EQUALS'
,p_triggering_expression=>'ETDH'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172984167345288684)
,p_event_id=>wwv_flow_api.id(172983622615288684)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P32_CODIGO_DANE'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172984651975288684)
,p_event_id=>wwv_flow_api.id(172983622615288684)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P32_CODIGO_DANE'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(172981275631288682)
,p_name=>unistr('Mostrar/Ocultar Campos seg\00FAn Tipo')
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P32_TIPO_ESTABLECIMIENTO'
,p_condition_element=>'P32_TIPO_ESTABLECIMIENTO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'ETDH'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172981717846288682)
,p_event_id=>wwv_flow_api.id(172981275631288682)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P32_PROGRAMA,P32_RESOLUCION_ETDH,P32_NIVEL_FORMACION,P32_MODALIDAD_ETDH,P32_RESOLUCION_APROB_ETDH,P32_DURACION_MESES'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172982781760288683)
,p_event_id=>wwv_flow_api.id(172981275631288682)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P32_PROGRAMA,P32_NIVEL_FORMACION,P32_MODALIDAD_ETDH,P32_RESOLUCION_APROB_ETDH,P32_DURACION_MESES,P32_RESOLUCION_ETDH'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172982230693288683)
,p_event_id=>wwv_flow_api.id(172981275631288682)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P32_ESPECIALIDAD,P32_RESOLUCION_APROB_IE'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(172983266686288683)
,p_event_id=>wwv_flow_api.id(172981275631288682)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P32_ESPECIALIDAD,P32_RESOLUCION_APROB_IE'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172979960780288681)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172977217447288678)
,p_process_sequence=>20
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_region_id=>wwv_flow_api.id(340143558846319872)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Guardar_Establecimiento'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
'    v_id_entidad       NUMBER;',
'    v_id_tipo_inst     NUMBER;',
'    v_id_usuario       NUMBER;',
'    v_dane_final       VARCHAR2(100);',
'    v_count            NUMBER;',
'',
'BEGIN',
'',
'    ------------------------------------------------------------',
'    -- 1. VALIDAR USUARIO LOGUEADO',
'    ------------------------------------------------------------',
'    BEGIN',
'',
'        SELECT ID_USUARIO',
'        INTO v_id_usuario',
'        FROM IVDUE.IV_USUARIO',
'        WHERE UPPER(CORREO)=UPPER(:APP_USER)',
'          AND ESTADO=''ACTIVO''',
'          AND ROWNUM=1;',
'',
'    EXCEPTION',
'',
'        WHEN NO_DATA_FOUND THEN',
'            raise_application_error(',
'                -20001,',
'                ''No existe usuario activo asociado a: ''||:APP_USER',
'            );',
'',
'        WHEN TOO_MANY_ROWS THEN',
'            raise_application_error(',
'                -20002,',
unistr('                ''Existe m\00E1s de un usuario activo con ese correo.'''),
'            );',
'',
'    END;',
'',
'',
'    ------------------------------------------------------------',
'    -- 2. VALIDAR TIPO ESTABLECIMIENTO',
'    ------------------------------------------------------------',
'    CASE :P32_TIPO_ESTABLECIMIENTO',
'',
'        WHEN ''INSTITUCION EDUCATIVA'' THEN',
'            v_id_tipo_inst := 1;',
'',
'        WHEN ''CENTRO EDUCATIVO'' THEN',
'            v_id_tipo_inst := 2;',
'',
'        WHEN ''ETDH'' THEN',
'            v_id_tipo_inst := 3;',
'',
'        ELSE',
'            raise_application_error(',
'                -20003,',
unistr('                ''Debe seleccionar un tipo de establecimiento v\00E1lido.'''),
'            );',
'',
'    END CASE;',
'',
'',
'    ------------------------------------------------------------',
'    -- 3. VALIDAR TIPO POBLACION',
'    ------------------------------------------------------------',
'    IF :P32_TIPO_POBLACION IS NULL THEN',
'',
'        raise_application_error(',
'            -20004,',
unistr('            ''Debe seleccionar tipo de poblaci\00F3n.'''),
'        );',
'',
'    END IF;',
'',
'',
'    SELECT COUNT(*)',
'    INTO v_count',
'    FROM IVDUE.IV_TIPO_POBLACION',
'    WHERE ID_TIPO_POBLACION=:P32_TIPO_POBLACION;',
'',
'    IF v_count=0 THEN',
'',
'        raise_application_error(',
'            -20005,',
unistr('            ''Tipo de poblaci\00F3n inv\00E1lido.'''),
'        );',
'',
'    END IF;',
'',
'',
'    ------------------------------------------------------------',
'    -- 4. VALIDAR MUNICIPIO',
'    ------------------------------------------------------------',
'    IF :P32_MUNICIPIO IS NULL THEN',
'',
'        raise_application_error(',
'            -20006,',
'            ''Debe seleccionar municipio.''',
'        );',
'',
'    END IF;',
'',
'',
'    SELECT COUNT(*)',
'    INTO v_count',
'    FROM IVDUE.IV_MUNICIPIO',
'    WHERE ID_MUNICIPIO=:P32_MUNICIPIO;',
'',
'    IF v_count=0 THEN',
'',
'        raise_application_error(',
'            -20007,',
unistr('            ''Municipio inv\00E1lido.'''),
'        );',
'',
'    END IF;',
'',
'',
'    ------------------------------------------------------------',
'    -- 5. VALIDAR CAMPOS REQUERIDOS',
'    ------------------------------------------------------------',
'    IF :P32_NOMBRE_EE IS NULL THEN',
'        raise_application_error(',
'            -20008,',
'            ''Nombre del establecimiento obligatorio.''',
'        );',
'    END IF;',
'',
'    IF :P32_NIT IS NULL THEN',
'        raise_application_error(',
'            -20009,',
'            ''NIT obligatorio.''',
'        );',
'    END IF;',
'',
'    IF :P32_CORREO IS NULL THEN',
'        raise_application_error(',
'            -20010,',
'            ''Correo obligatorio.''',
'        );',
'    END IF;',
'',
'    IF :P32_RESPONSABLE IS NULL THEN',
'        raise_application_error(',
'            -20011,',
'            ''Responsable obligatorio.''',
'        );',
'    END IF;',
'',
'    IF :P32_ZONA IS NULL THEN',
'        raise_application_error(',
'            -20012,',
'            ''Zona obligatoria.''',
'        );',
'    END IF;',
'',
'    IF :P32_SECTOR IS NULL THEN',
'        raise_application_error(',
'            -20013,',
'            ''Sector obligatorio.''',
'        );',
'    END IF;',
'',
'    IF :P32_DIRECCION IS NULL THEN',
'        raise_application_error(',
'            -20014,',
unistr('            ''Direcci\00F3n obligatoria.'''),
'        );',
'    END IF;',
'',
'',
'    ------------------------------------------------------------',
'    -- 6. CODIGO DANE',
'    ------------------------------------------------------------',
'    IF :P32_TIPO_ESTABLECIMIENTO=''ETDH''',
'       AND :P32_CODIGO_DANE IS NULL THEN',
'',
'        v_dane_final :=',
'            ''ETDH-''||',
'            TO_CHAR(',
'                SYSDATE,',
'                ''YYYYMMDDHH24MISS''',
'            );',
'',
'    ELSE',
'',
'        IF :P32_CODIGO_DANE IS NULL THEN',
'',
'            raise_application_error(',
'                -20015,',
unistr('                ''C\00F3digo DANE obligatorio.'''),
'            );',
'',
'        END IF;',
'',
'        v_dane_final :=',
'            TRIM(:P32_CODIGO_DANE);',
'',
'    END IF;',
'',
'',
'    ------------------------------------------------------------',
'    -- 7. VALIDAR NIT DUPLICADO',
'    ------------------------------------------------------------',
'    SELECT COUNT(*)',
'    INTO v_count',
'    FROM IVDUE.IV_ENTIDAD_BASE',
'    WHERE TRIM(NIT)=TRIM(:P32_NIT);',
'',
'    IF v_count>0 THEN',
'',
'        raise_application_error(',
'            -20016,',
unistr('            ''Ya existe una instituci\00F3n registrada con ese NIT.'''),
'        );',
'',
'    END IF;',
'',
'',
'    ------------------------------------------------------------',
'    -- 8. VALIDAR DANE DUPLICADO',
'    ------------------------------------------------------------',
'    SELECT COUNT(*)',
'    INTO v_count',
'    FROM IVDUE.IV_ENTIDAD_BASE',
'    WHERE TRIM(CODIGO_DANE)=TRIM(v_dane_final);',
'',
'    IF v_count>0 THEN',
'',
'        raise_application_error(',
'            -20017,',
unistr('            ''El c\00F3digo DANE ya se encuentra registrado.'''),
'        );',
'',
'    END IF;',
'',
'',
'    ------------------------------------------------------------',
'    -- 9. GENERAR ID',
'    ------------------------------------------------------------',
'    SELECT IVDUE.SEQ_IV_ENTIDAD_BASE.NEXTVAL',
'    INTO v_id_entidad',
'    FROM dual;',
'',
'',
'    ------------------------------------------------------------',
'    -- 10. INSERT TABLA PADRE',
'    ------------------------------------------------------------',
'    INSERT INTO IVDUE.IV_ENTIDAD_BASE (',
'',
'        ID_ENTIDAD,',
'        ID_TIPO_INSTITUCION,',
'        ID_USUARIO,',
'        NOMBRE_EE,',
'        NIT,',
'        CODIGO_DANE,',
'        CORREO,',
'        TELEFONO,',
'        ID_TIPO_POBLACION,',
'        FECHA_CREACION,',
'        RESPONSABLE,',
'        ZONA',
'',
'    )',
'    VALUES (',
'',
'        v_id_entidad,',
'        v_id_tipo_inst,',
'        v_id_usuario,',
'        UPPER(TRIM(:P32_NOMBRE_EE)),',
'        TRIM(:P32_NIT),',
'        v_dane_final,',
'        LOWER(TRIM(:P32_CORREO)),',
'        TRIM(:P32_TELEFONO),',
'        :P32_TIPO_POBLACION,',
'        SYSDATE,',
'        UPPER(TRIM(:P32_RESPONSABLE)),',
'        UPPER(TRIM(:P32_ZONA))',
'',
'    );',
'',
'',
'    ------------------------------------------------------------',
'    -- 11. INSERT LOCALIDAD',
'    ------------------------------------------------------------',
'    INSERT INTO IVDUE.IV_LOCALIDAD (',
'',
'        ID_LOCALIDAD,',
'        ID_ENTIDAD,',
'        DIRECCION,',
'        ID_MUNICIPIO,',
'        SECTOR',
'',
'    )',
'    VALUES (',
'',
'        IVDUE.SEQ_IV_LOCALIDAD.NEXTVAL,',
'        v_id_entidad,',
'        UPPER(TRIM(:P32_DIRECCION)),',
'        :P32_MUNICIPIO,',
'        UPPER(TRIM(:P32_SECTOR))',
'',
'    );',
'',
'',
'    ------------------------------------------------------------',
'    -- 12. INSERT TABLAS HIJAS',
'    ------------------------------------------------------------',
'    IF v_id_tipo_inst=3 THEN',
'',
'        IF :P32_PROGRAMA IS NULL THEN',
'            raise_application_error(',
'                -20018,',
'                ''Programa ETDH obligatorio.''',
'            );',
'        END IF;',
'',
'        INSERT INTO IVDUE.IV_ETDH (',
'',
'            ID_ENTIDAD,',
'            RESOLUCION,',
'            PROGRAMA,',
'            NIVEL_FORMACION,',
'            MODALIDAD_ETDH,',
'            RESOLUCION_APROBACION,',
'            DURACION_MESES',
'',
'        )',
'        VALUES (',
'',
'            v_id_entidad,',
'            UPPER(TRIM(:P32_RESOLUCION_ETDH)),',
'            UPPER(TRIM(:P32_PROGRAMA)),',
'            UPPER(TRIM(:P32_NIVEL_FORMACION)),',
'            UPPER(TRIM(:P32_MODALIDAD_ETDH)),',
'            UPPER(TRIM(:P32_RESOLUCION_APROB_ETDH)),',
'            :P32_DURACION_MESES',
'',
'        );',
'',
'    ELSE',
'',
'        INSERT INTO IVDUE.IV_IE (',
'',
'            ID_ENTIDAD,',
'            ESPECIALIDAD,',
'            RESOLUCION_APROBACION',
'',
'        )',
'        VALUES (',
'',
'            v_id_entidad,',
'            UPPER(TRIM(:P32_ESPECIALIDAD)),',
'            UPPER(TRIM(:P32_RESOLUCION_APROB_IE))',
'',
'        );',
'',
'    END IF;',
'',
'',
'    ------------------------------------------------------------',
'    -- 13. DEVOLVER ID',
'    ------------------------------------------------------------',
'    :P32_ID_ENTIDAD := v_id_entidad;',
'',
'',
'    ------------------------------------------------------------',
'    -- 14. MENSAJE',
'    ------------------------------------------------------------',
'    apex_application.g_print_success_message :=',
unistr('        ''Instituci\00F3n registrada correctamente.'';'),
'',
'',
'EXCEPTION',
'',
'    WHEN OTHERS THEN',
'',
'        apex_error.add_error(',
'            p_message          => SQLERRM,',
'            p_display_location => apex_error.c_inline_in_notification',
'        );',
'',
'        RAISE;',
'',
'END;',
'/'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'#SQLERRM#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
