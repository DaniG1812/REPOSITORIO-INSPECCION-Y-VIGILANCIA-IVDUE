prompt --application/pages/page_00007
begin
--   Manifest
--     PAGE: 00007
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
 p_id=>7
,p_user_interface_id=>wwv_flow_api.id(159504469300740603)
,p_name=>'Editar'
,p_alias=>'EDITAR'
,p_step_title=>'Editar'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_IVDUE'
,p_last_upd_yyyymmddhh24miss=>'20260604022334'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(166456028501846720)
,p_plug_name=>'Report 1'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(159417342431740537)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'TABLE'
,p_query_table=>'IV_CIRCULAR'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_page_header=>'Report 1'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(166456406286846720)
,p_name=>'Report 1'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'C'
,p_download_formats=>'CSV:HTML:EMAIL:XLSX:PDF:RTF'
,p_detail_link=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.:RP:P8_ID_CIRCULAR:\#ID_CIRCULAR#\'
,p_detail_link_text=>'<span aria-label="Edit"><span class="fa fa-edit" aria-hidden="true" title="Edit"></span></span>'
,p_owner=>'ADMIN_IVDUE'
,p_internal_uid=>166456406286846720
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(166456509413846720)
,p_db_column_name=>'ID_CIRCULAR'
,p_display_order=>0
,p_column_identifier=>'A'
,p_column_label=>'Id Circular'
,p_column_type=>'NUMBER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(166405539359768413)
,p_db_column_name=>'NUM_TITULO'
,p_display_order=>10
,p_column_identifier=>'B'
,p_column_label=>'Num Titulo'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(166405602910768414)
,p_db_column_name=>'DESCRIPCION'
,p_display_order=>20
,p_column_identifier=>'C'
,p_column_label=>'Descripcion'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(166405789862768415)
,p_db_column_name=>'FECHA_EMISION'
,p_display_order=>30
,p_column_identifier=>'D'
,p_column_label=>'Fecha Emision'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(166405851020768416)
,p_db_column_name=>'VIGENTE'
,p_display_order=>40
,p_column_identifier=>'E'
,p_column_label=>'Vigente'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(166405965314768417)
,p_db_column_name=>'ID_USUARIO_REGISTRA'
,p_display_order=>50
,p_column_identifier=>'F'
,p_column_label=>'Id Usuario Registra'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(166457488576850159)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1664575'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_CIRCULAR:NUM_TITULO:DESCRIPCION:FECHA_EMISION:VIGENTE:ID_USUARIO_REGISTRA'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(176179018238848910)
,p_name=>'REFRESCAR'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(166456028501846720)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(176179160425848911)
,p_event_id=>wwv_flow_api.id(176179018238848910)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(166456028501846720)
);
wwv_flow_api.component_end;
end;
/
