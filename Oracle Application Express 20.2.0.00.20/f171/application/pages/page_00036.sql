prompt --application/pages/page_00036
begin
--   Manifest
--     PAGE: 00036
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
 p_id=>36
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'mirar documento '
,p_alias=>'MIRAR-DOCUMENTO'
,p_step_title=>'mirar documento '
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.pdf-viewer-container { ',
'    margin-top: 20px; ',
'    border: 2px solid #1e293b; ',
'    border-radius: 12px; ',
'    overflow: hidden; ',
'    background: #475569;',
'    box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1), 0 8px 10px -6px rgba(0, 0, 0, 0.1);',
'} ',
'.pdf-viewer-header { ',
'    background: #1e293b; ',
'    color: #f8fafc; ',
'    padding: 12px 20px; ',
'    display: flex; ',
'    justify-content: space-between; ',
'    align-items: center; ',
'} ',
'.pdf-viewer-header h3 { ',
'    margin: 0; ',
'    font-size: 15px; ',
'    font-weight: 600; ',
'} ',
'.pdf-iframe { ',
'    width: 100%; ',
unistr('    height: 750px; /* Incrementado para facilitar lectura c\00F3moda */'),
'    border: none; ',
'    background: #ffffff;',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260603132050'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(510228443446225093)
,p_name=>'Documentos Adjuntos'
,p_template=>wwv_flow_api.id(159419220530740538)
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    ID_DOCUMENTO,',
'    NOMBRE_ARCHIVO,',
'    FECHA_CARGA,',
'    RUTA_ARCHIVO,',
'    ''<button type="button" onclick="verPDF('' || ID_DOCUMENTO || '', '''''' || REPLACE(NOMBRE_ARCHIVO, '''''''', ''\'''''') || '''''')" class="btn-ver-pdf">'' || ',
'    ''<span class="fa fa-eye"></span> Ver PDF</button>'' AS ACCION_VER',
'FROM IV_DOCUMENTO_ADJUNTO',
'WHERE ID_TRAMITE_REQUISITO = :P36_TRAMITE',
'ORDER BY FECHA_CARGA DESC'))
,p_ajax_items_to_submit=>'P36_TRAMITE,P36_ID_DOCUMENTO'
,p_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(175665757226630834)
,p_query_column_id=>1
,p_column_alias=>'ID_DOCUMENTO'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(175665816300630835)
,p_query_column_id=>2
,p_column_alias=>'NOMBRE_ARCHIVO'
,p_column_display_sequence=>20
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(175665932834630836)
,p_query_column_id=>3
,p_column_alias=>'FECHA_CARGA'
,p_column_display_sequence=>30
,p_column_heading=>'Fecha Carga'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(175666010043630837)
,p_query_column_id=>4
,p_column_alias=>'RUTA_ARCHIVO'
,p_column_display_sequence=>40
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(175667055103630847)
,p_query_column_id=>5
,p_column_alias=>'ACCION_VER'
,p_column_display_sequence=>50
,p_column_heading=>'Ver'
,p_use_as_row_header=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(999999999999999996)
,p_plug_name=>'Visor PDF'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159390847293740517)
,p_plug_display_sequence=>25
,p_plug_display_point=>'BODY'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="pdfViewerContainer" class="pdf-viewer-container">',
'    <div class="pdf-viewer-header">',
'        <h3>',
'            <span class="fa fa-file-pdf-o"></span> ',
'            <span id="pdfFileName">&P36_NOMBRE_ARCHIVO.</span>',
'        </h3>',
unistr('        <button type="button" class="btn-cerrar-pdf" onclick="cerrarPDF()">\00BF Cerrar</button>'),
'    </div>',
'    <iframe id="pdfIframe" ',
'            class="pdf-iframe" ',
'            src=""',
'            width="100%"',
'            height="700px"',
'            frameborder="0">',
'    </iframe>',
'</div>'))
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_branch(
 p_id=>wwv_flow_api.id(172200722256010833)
,p_branch_action=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172199508523010821)
,p_name=>'P36_TRAMITE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(510228443446225093)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172199646427010822)
,p_name=>'P36_NOMBRE_REQUI'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(510228443446225093)
,p_prompt=>'Requisito'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172200032990010826)
,p_name=>'P36_NOMBRE_ARCHIVO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(510228443446225093)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(173970264106958206)
,p_name=>'P36_ID_DOCUMENTO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(510228443446225093)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175667100964630848)
,p_name=>'P36_TRAMITE_RADICADO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(510228443446225093)
,p_prompt=>unistr('Tr\00E1mite Radicado')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'Y'
,p_attribute_02=>'VALUE'
,p_attribute_04=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(999999999999999997)
,p_name=>'P36_PDF_URL'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(510228443446225093)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(173065276984611432)
,p_name=>'Refrescar Reporte'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P36_TRAMITE'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(173065668895611433)
,p_event_id=>wwv_flow_api.id(173065276984611432)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(510228443446225093)
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(999999999999999995)
,p_name=>'Inicializar Visor'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(999999999999999994)
,p_event_id=>wwv_flow_api.id(999999999999999995)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'window.verPDF = function(idDocumento, nombreArchivo) {',
'    if (!idDocumento || idDocumento === "") return;',
'',
'    // Sincronizar el ID en el Session State local',
'    apex.item("P36_ID_DOCUMENTO").setValue(idDocumento);',
'    ',
unistr('    // Cambiar el t\00EDtulo del encabezado del visor'),
'    document.getElementById("pdfFileName").innerHTML = "<span class=''fa fa-file-pdf-o''></span> " + nombreArchivo;',
'    ',
unistr('    // Construimos la URL REST apuntando a tu propio m\00F3dulo reci\00E9n creado.'),
unistr('    // Usamos window.location.origin para que sirva autom\00E1ticamente en desarrollo o producci\00F3n.'),
'    var urlRest = window.location.origin + "/ords/ivdue/visor_documentos/download_pdf/" + idDocumento;',
'',
'    // Asignamos la ruta al iframe y mostramos el visor',
'    document.getElementById("pdfIframe").src = urlRest;',
'    document.getElementById("pdfViewerContainer").style.display = "block";',
'};',
'',
'window.cerrarPDF = function() {',
'    document.getElementById("pdfViewerContainer").style.display = "none";',
'    document.getElementById("pdfIframe").src = "";',
'};',
'',
unistr('// Disparador autom\00E1tico en la carga inicial'),
'let idInicial = apex.item("P36_ID_DOCUMENTO").getValue();',
'let nombreArchivoInicial = apex.item("P36_NOMBRE_ARCHIVO").getValue() || "MODELORELACIONALGOB2026.pdf";',
'',
'if (idInicial && idInicial !== "") {',
'    window.verPDF(idInicial, nombreArchivoInicial);',
'} else {',
'    document.getElementById("pdfViewerContainer").style.display = "none";',
'}'))
);
wwv_flow_api.component_end;
end;
/
