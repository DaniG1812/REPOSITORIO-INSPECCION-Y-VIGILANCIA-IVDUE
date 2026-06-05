prompt --application/pages/page_00035
begin
--   Manifest
--     PAGE: 00035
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
 p_id=>35
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'MATRIZ CIRCULAR VS REQUISITOS'
,p_alias=>'MATRIZ-CIRCULAR-VS-REQUISITOS'
,p_step_title=>'MATRIZ CIRCULAR VS REQUISITOS'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604051246'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(175127209055295724)
,p_plug_name=>'MATRIZ CIRCULAR VS REQUISITOS'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159417342431740537)
,p_plug_display_sequence=>20
,p_plug_display_point=>'BODY'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
unistr('    -- Colecci\00F3n para las columnas finales "hojas" donde se cruzan los requisitos con ''X'''),
'    TYPE T_NOV IS RECORD (',
'        ID_NOVEDAD   IVDUE.IV_NOVEDAD.ID_NOVEDAD%TYPE,',
'        TIPO_NOVEDAD IVDUE.IV_NOVEDAD.TIPO_NOVEDAD%TYPE',
'    );',
'    TYPE T_NOV_LIST IS TABLE OF T_NOV INDEX BY PLS_INTEGER;',
'    V_LEAVES T_NOV_LIST;',
'    ',
'    V_COUNT NUMBER := 0;',
'    V_NOMBRE_CIRCULAR VARCHAR2(500);',
'BEGIN',
'    IF :P35_ID_CIRCULAR IS NULL THEN',
'        HTP.p(q''[<div class="t-Alert t-Alert--info"><div class="t-Alert-wrap"><div class="t-Alert-content">No se ha especificado una circular para generar la matriz.</div></div></div>]'');',
'    ELSE',
unistr('        -- 0. Obtenemos el t\00EDtulo de la Circular para el s\00FAper-encabezado'),
'        BEGIN',
'            SELECT NUM_TITULO INTO V_NOMBRE_CIRCULAR',
'            FROM IVDUE.IV_CIRCULAR',
'            WHERE ID_CIRCULAR = :P35_ID_CIRCULAR;',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                V_NOMBRE_CIRCULAR := ''Matriz de Requisitos'';',
'        END;',
'',
unistr('        -- 1. Obtenemos \00DANICAMENTE las Novedades "Hoja" (Hijas o Padres solitarios)'),
'        SELECT l.ID_NOVEDAD, l.TIPO_NOVEDAD',
'        BULK COLLECT INTO V_LEAVES',
'        FROM IVDUE.IV_NOVEDAD l',
'        WHERE l.ID_CIRCULAR = :P35_ID_CIRCULAR',
'          AND (l.ID_NOVEDAD_PADRE IS NOT NULL ',
'               OR NOT EXISTS (SELECT 1 FROM IVDUE.IV_NOVEDAD sub WHERE sub.ID_NOVEDAD_PADRE = l.ID_NOVEDAD))',
'        ORDER BY NVL(l.ID_NOVEDAD_PADRE, l.ID_NOVEDAD), l.ID_NOVEDAD;',
'',
'        IF V_LEAVES.COUNT = 0 THEN',
'            HTP.p(q''[<div class="t-Alert t-Alert--warning"><div class="t-Alert-wrap"><div class="t-Alert-content">La circular seleccionada no cuenta con novedades asociadas.</div></div></div>]'');',
'        ELSE',
unistr('            -- Bot\00F3n de Exportaci\00F3n a Excel'),
'            HTP.p(q''[',
'                <div style="margin-bottom: 10px; text-align: right;">',
'                    <button type="button" onclick="exportarExcelMatriz()" class="t-Button t-Button--success t-Button--small t-Button--icon t-Button--iconLeft">',
'                        <span class="t-Icon fa fa-file-excel-o" aria-hidden="true"></span> Exportar a Excel',
'                    </button>',
'                </div>',
'            ]'');',
'',
'            -- Contenedor con Scroll Horizontal',
'            HTP.p(q''[<div class="t-Report-wrap" style="width: 100%; max-width: 100%; overflow-x: auto; white-space: nowrap; border: 1px solid lightgray; margin-bottom: 20px;">]'');',
'            HTP.p(q''[<table id="tblMatrizCircular" class="t-Report-report" style="width:100%; border-collapse:collapse; background-color:white; font-size: 11px;">]'');',
'            ',
'            HTP.p(q''[<thead>]'');',
'            ',
'            -- ==========================================',
unistr('            -- FILA 1 DE ENCABEZADOS (T\00CDTULO DE CIRCULAR)'),
'            -- ==========================================',
'            HTP.p(q''[<tr>]'');',
'            -- Nota: ROWSPAN="3" para que abarque hasta abajo',
'            HTP.p(q''[<th rowspan="3" class="t-Report-colHead" style="border:1px solid lightgray; padding:4px 8px; background-color:whitesmoke; width: 40px; text-align:center; vertical-align: middle;">ID</th>]'');',
'            HTP.p(q''[<th rowspan="3" class="t-Report-colHead" style="border:1px solid lightgray; padding:4px 8px; background-color:whitesmoke; text-align:left; min-width: 200px; vertical-align: middle;">Requisito Documental</th>]'');',
'            ',
unistr('            -- El colspan din\00E1mico con V_LEAVES.COUNT cubrir\00E1 todas las novedades'),
'            HTP.p(q''[<th colspan="]'' || V_LEAVES.COUNT || q''[" class="t-Report-colHead" style="border:1px solid lightgray; padding:8px; background-color:rgb(240, 240, 240); text-align:center; font-size: 13px; font-weight: bold; color:rgb(0,107,182);"'
||'>]'' || APEX_ESCAPE.HTML(V_NOMBRE_CIRCULAR) || q''[</th>]'');',
'            HTP.p(q''[</tr>]'');',
'            ',
'            -- ==========================================',
'            -- FILA 2 DE ENCABEZADOS (NOVEDADES PADRE)',
'            -- ==========================================',
'            HTP.p(q''[<tr>]'');',
'            FOR P IN (',
'                SELECT p.ID_NOVEDAD, p.TIPO_NOVEDAD,',
'                       (SELECT COUNT(*) FROM IVDUE.IV_NOVEDAD c WHERE c.ID_NOVEDAD_PADRE = p.ID_NOVEDAD) as CHILD_COUNT',
'                FROM IVDUE.IV_NOVEDAD p',
'                WHERE p.ID_CIRCULAR = :P35_ID_CIRCULAR',
'                  AND p.ID_NOVEDAD_PADRE IS NULL',
'                ORDER BY p.ID_NOVEDAD',
'            ) LOOP',
'                IF P.CHILD_COUNT > 0 THEN',
'                    HTP.p(q''[<th colspan="]'' || P.CHILD_COUNT || q''[" class="t-Report-colHead" style="border:1px solid lightgray; padding:4px 8px; background-color:whitesmoke; text-align:center; white-space: normal; min-width: 150px;">]'' || APEX_ESCA'
||'PE.HTML(P.TIPO_NOVEDAD) || q''[</th>]'');',
'                ELSE',
'                    -- Nota: ROWSPAN="2" para los padres que no tienen hijas, para que se alineen con la fila 3',
'                    HTP.p(q''[<th rowspan="2" class="t-Report-colHead" style="border:1px solid lightgray; padding:4px 8px; background-color:whitesmoke; text-align:center; vertical-align: middle; white-space: normal; min-width:100px;">]'' || APEX_ESCAPE'
||'.HTML(P.TIPO_NOVEDAD) || q''[</th>]'');',
'                END IF;',
'            END LOOP;',
'            HTP.p(q''[</tr>]'');',
'            ',
'            -- ==========================================',
'            -- FILA 3 DE ENCABEZADOS (NOVEDADES HIJAS)',
'            -- ==========================================',
'            HTP.p(q''[<tr>]'');',
'            FOR C IN (',
'                SELECT c.ID_NOVEDAD, c.TIPO_NOVEDAD',
'                FROM IVDUE.IV_NOVEDAD c',
'                WHERE c.ID_CIRCULAR = :P35_ID_CIRCULAR',
'                  AND c.ID_NOVEDAD_PADRE IS NOT NULL',
'                ORDER BY c.ID_NOVEDAD_PADRE, c.ID_NOVEDAD',
'            ) LOOP',
'                HTP.p(q''[<th class="t-Report-colHead" style="border:1px solid lightgray; padding:4px 8px; background-color:#fdfdfd; text-align:center; min-width:80px; white-space: normal;">]'' || APEX_ESCAPE.HTML(C.TIPO_NOVEDAD) || q''[</th>]'');',
'            END LOOP;',
'            HTP.p(q''[</tr>]'');',
'            ',
'            HTP.p(q''[</thead>]'');',
'            ',
'            -- ==========================================',
'            -- CUERPO DE LA MATRIZ (LAS ''X'')',
'            -- ==========================================',
'            HTP.p(q''[<tbody>]'');',
'            ',
'            FOR R IN (',
'                SELECT r.ID_REQUISITO, r.NOMBRE ',
'                FROM IVDUE.IV_REQUISITO r',
'                WHERE r.ACTIVO = ''S'' ',
'                  AND EXISTS (',
'                      SELECT 1 ',
'                      FROM IVDUE.IV_NOVEDAD_REQUISITO nr',
'                      JOIN IVDUE.IV_NOVEDAD n ON nr.ID_NOVEDAD = n.ID_NOVEDAD',
'                      WHERE nr.ID_REQUISITO = r.ID_REQUISITO',
'                        AND n.ID_CIRCULAR = :P35_ID_CIRCULAR',
'                  )',
'                ORDER BY r.ID_REQUISITO',
'            ) LOOP',
'                HTP.p(q''[<tr style="transition: background-color 0.2s;" onmouseover="this.style.backgroundColor=''whitesmoke'';" onmouseout="this.style.backgroundColor=''transparent'';">]'');',
'                HTP.p(q''[<td class="t-Report-cell" style="border:1px solid lightgray; padding:4px 8px; text-align:center; font-weight:bold; color:rgb(85,85,85);">]'' || R.ID_REQUISITO || q''[</td>]'');',
'                HTP.p(q''[<td class="t-Report-cell" style="border:1px solid lightgray; padding:4px 8px; color:rgb(51,51,51); white-space: normal;">]'' || APEX_ESCAPE.HTML(R.NOMBRE) || q''[</td>]'');',
'                ',
'                FOR I IN 1..V_LEAVES.COUNT LOOP',
'                    SELECT COUNT(*) INTO V_COUNT',
'                    FROM IVDUE.IV_NOVEDAD_REQUISITO',
'                    WHERE ID_NOVEDAD = V_LEAVES(I).ID_NOVEDAD',
'                      AND ID_REQUISITO = R.ID_REQUISITO;',
'                      ',
'                    IF V_COUNT > 0 THEN',
'                        HTP.p(q''[<td class="t-Report-cell" style="border:1px solid lightgray; padding:4px 8px; text-align:center; font-weight:bold; color:rgb(0,107,182); background-color:aliceblue; font-size: 13px;">X</td>]'');',
'                    ELSE',
'                        HTP.p(q''[<td class="t-Report-cell" style="border:1px solid lightgray; padding:4px 8px; text-align:center; color:lightgray;">-</td>]'');',
'                    END IF;',
'                END LOOP;',
'                HTP.p(q''[</tr>]'');',
'            END LOOP;',
'            ',
'            HTP.p(q''[</tbody></table></div>]'');',
'',
'            -- Script Javascript Exportador',
'            HTP.p(q''[',
'                <script>',
'                function exportarExcelMatriz() {',
'                    var tabla = document.getElementById(''tblMatrizCircular'');',
'                    var html = tabla.outerHTML;',
'                    var blob = new Blob([''\ufeff'', html], { type: ''application/vnd.ms-excel'' });',
'                    var url = URL.createObjectURL(blob);',
'                    var a = document.createElement(''a'');',
'                    a.href = url;',
'                    a.download = ''Matriz_Requisitos_Circular.xls'';',
'                    document.body.appendChild(a);',
'                    a.click();',
'                    document.body.removeChild(a);',
'                }',
'                </script>',
'            ]'');',
'        END IF;',
'    END IF;',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(175186546231669914)
,p_plug_name=>'Exportar Circular '
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(159419220530740538)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175186454761669913)
,p_name=>'P35_ID_CIRCULAR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(175186546231669914)
,p_prompt=>'Circular'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NUM_TITULO AS display_value, ',
'       ID_CIRCULAR AS return_value',
'  FROM IV_CIRCULAR',
' ORDER BY NUM_TITULO ASC'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione una Circular -'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(159480645584740582)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'POPUP'
,p_attribute_02=>'FIRST_ROWSET'
,p_attribute_03=>'N'
,p_attribute_04=>'N'
,p_attribute_05=>'N'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(176182820464848948)
,p_name=>'Refrescar matriz'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P35_ID_CIRCULAR'
,p_bind_type=>'bind'
,p_bind_event_type=>'change'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176182997343848949)
,p_event_id=>wwv_flow_api.id(176182820464848948)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'Y'
);
wwv_flow_api.component_end;
end;
/
