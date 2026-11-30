prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>44381619773395058111
,p_default_application_id=>114131
,p_default_id_offset=>0
,p_default_owner=>'WKSP_ECASTANEDAAORACLEBD'
);
end;
/
 
prompt APPLICATION 114131 - Wheels Alpes
--
-- Application Export:
--   Application:     114131
--   Name:            Wheels Alpes
--   Date and Time:   02:21 Monday November 30, 2026
--   Exported By:     G.ANGARITA1@UNIANDES.EDU.CO
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     38
--       Items:                   74
--       Validations:              3
--       Processes:               33
--       Regions:                 79
--       Buttons:                 54
--       Dynamic Actions:          2
--     Shared Components:
--       Logic:
--         App Settings:           1
--         Build Options:          2
--       Navigation:
--         Lists:                  3
--         Breadcrumbs:            1
--           Entries:             30
--       Security:
--         Authentication:         1
--         Authorization:          6
--         ACL Roles:              3
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   8
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_ECASTANEDAAORACLEBD')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Wheels Alpes')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'WHEELS-ALPES')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'D2C80580A0BFF924FDBAC035DD0BA6C900B4984A4A27214F8BC286367B2C3421'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(7551081354200988840)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>'Wheels Alpes'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_runtime_api_usage=>'T'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'Wheels Alpes'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130013713Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461338202850
,p_version_scn=>'15863987806562'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(7551082257895988842)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(7551083011378988846)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551076931466988834)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551077286324988834)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551077504543988835)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551077857982988835)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551078177197988836)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551078495140988836)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551078719586988836)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551079015998988837)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551079351727988837)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551079652945988838)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551079948105988838)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551080227085988838)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551080526130988839)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7551080814198988839)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/lists/access_control
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(7551133465531989232)
,p_name=>'Access Control'
,p_static_id=>'access-control'
,p_required_patch=>wwv_flow_imp.id(7551085505577988851)
,p_version_scn=>'SH256:323GLOzYK8qCcWg5Qxls4uCIHE3zonulUseqv7P_zl4'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7551134449047989233)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Access Control'
,p_static_id=>'access-control'
,p_list_item_link_target=>'f?p=&APP_ID.:10010:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-key'
,p_list_text_01=>'Change access control settings and disable access control'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7551133935493989232)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Users'
,p_static_id=>'users'
,p_list_item_link_target=>'f?p=&APP_ID.:10011:&APP_SESSION.::&DEBUG.:RP::'
,p_list_item_icon=>'fa-users'
,p_list_text_01=>'Set level of access for authenticated users of this application'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(7551083011378988846)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7551130577915989228)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7551131174672989229)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(7551130577915989228)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7551131670045989229)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(7551130577915989228)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(7551082257895988842)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:XD9gj31s79wYceALi_ab2vhV97vrtM4FDcupzsY7C2A'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261130013450Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7551132273123989230)
,p_list_item_display_sequence=>10000
,p_list_item_link_text=>'Administration'
,p_static_id=>'administration'
,p_list_item_link_target=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-user-wrench'
,p_security_scheme=>wwv_flow_imp.id(7551087276313988853)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7565368637972222397)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Agregar Parada'
,p_static_id=>'agregar-parada'
,p_list_item_link_target=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-forms'
,p_security_scheme=>wwv_flow_imp.id(7749709131249015224)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'5'
,p_created_on=>wwv_flow_imp.dz('20261024221139Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7616715559114647162)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Buscar viajes'
,p_static_id=>'buscar-viajes'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_security_scheme=>wwv_flow_imp.id(7749973634776019977)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'8'
,p_created_on=>wwv_flow_imp.dz('20261025035153Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18631750466209054082)
,p_list_item_display_sequence=>290
,p_list_item_link_text=>'Calificar pasajero'
,p_static_id=>'calificar-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:104:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'104'
,p_created_on=>wwv_flow_imp.dz('20261130012747Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012747Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7621506174579673637)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Cancelar solicitud'
,p_static_id=>'cancelar-solicitud'
,p_list_item_link_target=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(7749973634776019977)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'14'
,p_created_on=>wwv_flow_imp.dz('20261025050011Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18623961703250485434)
,p_list_item_display_sequence=>260
,p_list_item_link_text=>unistr('Crear rese\00F1a')
,p_static_id=>unistr('crear-rese\00F1a')
,p_list_item_link_target=>'f?p=&APP_ID.:101:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'101'
,p_created_on=>wwv_flow_imp.dz('20261130004357Z')
,p_updated_on=>wwv_flow_imp.dz('20261130004357Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7627622281455834841)
,p_list_item_display_sequence=>140
,p_list_item_link_text=>'Demanda por localidad'
,p_static_id=>'demanda-por-localidad'
,p_list_item_link_target=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(7748077585958389083)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'20'
,p_created_on=>wwv_flow_imp.dz('20261025052703Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7617583654364768528)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Gestion de solicitudes'
,p_static_id=>'gestion-de-solicitudes'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(7749709131249015224)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'12'
,p_created_on=>wwv_flow_imp.dz('20261025041207Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7622240868209886921)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Gestionar viaje'
,p_static_id=>'gestionar-viaje'
,p_list_item_link_target=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(7749709131249015224)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'13'
,p_created_on=>wwv_flow_imp.dz('20261025043151Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7625338767529107453)
,p_list_item_display_sequence=>110
,p_list_item_link_text=>'Historial de viajes'
,p_static_id=>'historial-de-viajes'
,p_list_item_link_target=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:::'
,p_security_scheme=>wwv_flow_imp.id(7749973634776019977)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'15'
,p_created_on=>wwv_flow_imp.dz('20261025050836Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7551095165902988894)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7632400761275016779)
,p_list_item_display_sequence=>150
,p_list_item_link_text=>'Ingresos por localidad'
,p_static_id=>'ingresos-por-localidad'
,p_list_item_link_target=>'f?p=&APP_ID.:21:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(7748077585958389083)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'21'
,p_created_on=>wwv_flow_imp.dz('20261025055723Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18490241777044935643)
,p_list_item_display_sequence=>200
,p_list_item_link_text=>unistr('Inicio Rese\00F1as')
,p_static_id=>unistr('inicio-rese\00F1as')
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'6'
,p_created_on=>wwv_flow_imp.dz('20261129173859Z')
,p_updated_on=>wwv_flow_imp.dz('20261129173859Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18627331784948851388)
,p_list_item_display_sequence=>270
,p_list_item_link_text=>unistr('Mis Rese\00F1as')
,p_static_id=>unistr('mis-rese\00F1as')
,p_list_item_link_target=>'f?p=&APP_ID.:102:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'102'
,p_created_on=>wwv_flow_imp.dz('20261130005400Z')
,p_updated_on=>wwv_flow_imp.dz('20261130005400Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7625437935211115678)
,p_list_item_display_sequence=>120
,p_list_item_link_text=>'Modificar datos pasajero'
,p_static_id=>'modificar-datos-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:17:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-forms'
,p_security_scheme=>wwv_flow_imp.id(7749973634776019977)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'17'
,p_created_on=>wwv_flow_imp.dz('20261025050959Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18628358918268602518)
,p_list_item_display_sequence=>280
,p_list_item_link_text=>'Perfil del conductor'
,p_static_id=>'perfil-del-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:103:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'103'
,p_created_on=>wwv_flow_imp.dz('20261130010328Z')
,p_updated_on=>wwv_flow_imp.dz('20261130010328Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7558011164316257781)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Publicar Viaje'
,p_static_id=>'publicar-viaje'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:4:::'
,p_list_item_icon=>'fa-forms'
,p_security_scheme=>wwv_flow_imp.id(7749709131249015224)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'4'
,p_created_on=>wwv_flow_imp.dz('20261024211340Z')
,p_updated_on=>wwv_flow_imp.dz('20261025205607Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7553455098197672474)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Registrar Conductor'
,p_static_id=>'registrar-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-forms'
,p_security_scheme=>wwv_flow_imp.id(7749709131249015224)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'2'
,p_created_on=>wwv_flow_imp.dz('20261024204000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7779373631212829496)
,p_list_item_display_sequence=>190
,p_list_item_link_text=>'Registrar Pasajero'
,p_static_id=>'registrar-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:26:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'26'
,p_created_on=>wwv_flow_imp.dz('20261025191930Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191930Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7556362011586150574)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>unistr('Registrar Veh\00EDculo')
,p_static_id=>unistr('registrar-veh\00EDculo')
,p_list_item_link_target=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-forms'
,p_security_scheme=>wwv_flow_imp.id(7749709131249015224)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'3'
,p_created_on=>wwv_flow_imp.dz('20261024205548Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18633447277381096345)
,p_list_item_display_sequence=>300
,p_list_item_link_text=>unistr('Rese\00F1as recibidas')
,p_static_id=>unistr('rese\00F1as-recibidas')
,p_list_item_link_target=>'f?p=&APP_ID.:105:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'105'
,p_created_on=>wwv_flow_imp.dz('20261130013450Z')
,p_updated_on=>wwv_flow_imp.dz('20261130013450Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18622452274292426180)
,p_list_item_display_sequence=>240
,p_list_item_link_text=>'RFA1 Tablero conductor'
,p_static_id=>'rfa1-tablero-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:16:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'16'
,p_created_on=>wwv_flow_imp.dz('20261130003404Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003404Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18622885379599451613)
,p_list_item_display_sequence=>250
,p_list_item_link_text=>'RFA2 Tablero pasajero'
,p_static_id=>'rfa2-tablero-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:19:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'19'
,p_created_on=>wwv_flow_imp.dz('20261130003819Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003819Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18619431433897307032)
,p_list_item_display_sequence=>210
,p_list_item_link_text=>'RFC1 Top conductores'
,p_static_id=>'rfc1-top-conductores'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'7'
,p_created_on=>wwv_flow_imp.dz('20261130001413Z')
,p_updated_on=>wwv_flow_imp.dz('20261130001413Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18620223099336658293)
,p_list_item_display_sequence=>220
,p_list_item_link_text=>unistr('RFC2 Evoluci\00F3n conductor')
,p_static_id=>unistr('rfc2-evoluci\00F3n-conductor')
,p_list_item_link_target=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'9'
,p_created_on=>wwv_flow_imp.dz('20261130002149Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002149Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18621506605576387410)
,p_list_item_display_sequence=>230
,p_list_item_link_text=>'RFC3 Comparativo universidad'
,p_static_id=>'rfc3-comparativo-universidad'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'10'
,p_created_on=>wwv_flow_imp.dz('20261130002737Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002737Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7625640113617140812)
,p_list_item_display_sequence=>130
,p_list_item_link_text=>'Seleccionar Pasajero'
,p_static_id=>'seleccionar-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:18:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_security_scheme=>wwv_flow_imp.id(7749973634776019977)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'18'
,p_created_on=>wwv_flow_imp.dz('20261025051410Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7619003689418281462)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Solicitar cupo'
,p_static_id=>'solicitar-cupo'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-forms'
,p_security_scheme=>wwv_flow_imp.id(7749973634776019977)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'11'
,p_created_on=>wwv_flow_imp.dz('20261025035450Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7718999335865086402)
,p_list_item_display_sequence=>170
,p_list_item_link_text=>'Tablero del conductor'
,p_static_id=>'tablero-del-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:23:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(7749709131249015224)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'23'
,p_created_on=>wwv_flow_imp.dz('20261025142859Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7735028983363039455)
,p_list_item_display_sequence=>180
,p_list_item_link_text=>'Tablero del pasajero'
,p_static_id=>'tablero-del-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:24:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(7749973634776019977)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'24'
,p_created_on=>wwv_flow_imp.dz('20261025160356Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7715648770593371639)
,p_list_item_display_sequence=>160
,p_list_item_link_text=>'Viajes por conductor y mes'
,p_static_id=>'viajes-por-conductor-y-mes'
,p_list_item_link_target=>'f?p=&APP_ID.:22:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(7748077585958389083)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'22'
,p_created_on=>wwv_flow_imp.dz('20261025141238Z')
,p_updated_on=>wwv_flow_imp.dz('20261025181323Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800000A1B494441547801EC9D5D8F1C4715866BD658C252BC492CCCC6320E9182621C2CCC05022147C4BE8D0212C4029298FC0A242E13B88D941F111C1068C905206E6D';
wwv_flow_imp.g_varchar2_table(2) := '100922CA0D921DE3088B482672162393AC8D8C647B877E6AB77667677AB6BBABAABBB7AADF95CF7477757D9DF73C395533BBD35930FA9102010A08A000F1D4D41801240A8214104041F2A9B1001203410A08A020F9D4580089812005BC010A1A558DB351';
wwv_flow_imp.g_varchar2_table(3) := '40006513CA7E1C1140FDE89ECDA802289B50F6E38800EA47F76C461540D984B21F4704503FBA67336AF700554877E3A5EF3F31691FFDF07BDF1ABA4DEA51215FE7B77B07E8FAD933A756CE9E79E55F2F9E39BFF2E299F1DAFDFB57266DB4B6F69BA1DBA4';
wwv_flow_imp.g_varchar2_table(4) := '1E68845E18DA754ECCD480BD0084E30E9885B1396FC6E6E5B131A78C7EEA2950E8856668370954BDC6716B750A900307C7054CC4406E00E5608AD87365579D0044BAC5398153198FF00A054C688DE6E19D55F7D03A40D691C2A9EAA9A84654050ACDADF6';
wwv_flow_imp.g_varchar2_table(5) := '513B9DEDAC3580DC72C55A3D3BAC4A3A51A08088BD26B1686BBC560062C2F197ABB624C8BB5FF69AC48298B4E16974809828136E63B2EAD35F0162426CFC7B286F191DA03D45DA2C1F4AA57D2BD0466CA202C4A68D94D9B7501ABF5C0162438CCAEFFA95';
wwv_flow_imp.g_varchar2_table(6) := '4603C84E4CD9C72F0A5DB62A6264631569CC6800E9DD56A48874D14D0151AC61A2001493E8588EA99F9D1588B5A18E02D02ECF3E3B2B39D0BBB136D4C10029FBA449201BEA18592818A034E5D3AC512046160A0728E2860CA764DD2940160A1D2D08A018';
wwv_flow_imp.g_varchar2_table(7) := '2930D401B50F532034864100158DF5476061F1EBBD75680C8BF6BDFBA009F4A8C0686C9E0E193E0CA0CCF73F21C2A6D236741FE40D10DF14484524CD7367054262E90DD0CE53D2DDA12820808612E996FCF406E8FE787CB4A539A9DB8414F00628211F35';
wwv_flow_imp.g_varchar2_table(8) := 'D50A0542928100AA10B7EAF6EDBBF7CCCA9DFF6D33CAAADAE5725F0079441240AEAEDE327FBDF91F73F5D62DF3D19D3BDBEC6A51C63DC0F2E83EA92602A861B88002686EDFBB67160F1CB076ECE453C6D9E79E386A30BA052C400238AE733401D420AA64';
wwv_flow_imp.g_varchar2_table(9) := '1DA0A08905E6D46973ACB0C5A525E3ECF0F1E306FBFA779FDB0409E0008F76B99900AA1951007059073800A6AA29204D66A31C3351B200118CAE0C78C83C2C59649C2A7026EF0311D98AB29562AF543667EEA56AC9014400D857B02C7465C043800F1F7B';
wwv_flow_imp.g_varchar2_table(10) := '924363235B9189C8606573C61F0C501B77DE7383A400021E0280668B870E99235FFD5AA551F7A1C7BF601E7BE6592FA32D7D000020703E6DAB2B2BC6D9F43D774D2672E76573E11EA0E223E7A9585200FDB778E783B08073FCF9B3E6C8379FDED1161F7D';
wwv_flow_imp.g_varchar2_table(11) := '94EAE6A1A35F348FFDE0052FA32D9DEC3F7890C38C7D78F1A2B9FCD69F36ED2F6FFEDAC23453B12860092C0EE6C127BF343397133FFAB131C6149F27DDA14A32961440B7EFDEB5C2028E3DE9E0E5E32B7FB3A394651FE0F9E7FB57D6EF6F64442E3EBCFC';
wwv_flow_imp.g_varchar2_table(12) := '1E8719DB69097CF8CB2766EAA7509014407D08FAF1D5BF570E3B9911170B90566FDE9C9B85E8EC93F72E71C8C204508D30BAA567BAEAEABF6FD822B75472F1E0E1231CCCAD1BEBF7EC45C62F02A822B86CA2C92865D5DC9274EDCF6FD9DB9F7CF00F73ED';
wwv_flow_imp.g_varchar2_table(13) := 'DD77ECF9E4A6D916142F394225808AC0FAFE635F44765ABD7EDDBCFDDAABE6D29BCBB62BDEB1D993392F6CA2E7DC4AAE5800D50C196FD3CBAAF2C122C00012C6878665D967B26DAA1BE6491FDCB900724ACC397EFE3BCFD93BF3DE597113600009232B51';
wwv_flow_imp.g_varchar2_table(14) := '5666EE1D5BD9BDC0B2DE9A0BA00AE963650BDEF233141F2272CCC504508D48BA8DF4BC65AC46179B5572DAFFE0940042850AABB38C55746158BEC83EB1325AD5785DDD1740359426E82159C82D5F35864AAE8A00AA19B2902C44F661187E1FC731271340';
wwv_flow_imp.g_varchar2_table(15) := '35A3E99B855CF661F9AA395452D50450837035CD42C043F661F9DBADD9A781FBA5550550A92CE58593590838CA6B6D95020F57EE4F4238CFCD0450C3887EE5E59FDA16C0B1D3DB7A07184B57AED9072104102A3434F7C75FF33E9D061E00A3DB9CE1C13F';
wwv_flow_imp.g_varchar2_table(16) := '01840A0DAD6A29DB84E799671BF69C5E7501E41933963236C7C042C671DD5CBE70DE9EE6BE7459278B17015488E0FBCFBD2B731001127F3B341478D04D00A182A7B194B9FD10106164A5DCF73D56AE8D1701B42184EF611222E06169F3ED2BC576022842';
wwv_flow_imp.g_varchar2_table(17) := 'D480E8D4EB3F37438307E904102AC8BC151040DED2A9210A08205490792B2080BCA55343141040A820F356A03940DE43A9618E0A08A01CA3DAA14F02A843B1731C2A4980DE7EED55FB55E2AAE3A58DAF1A7FF0FBDF990B2FBDB0EB2D45C092048847A8D4';
wwv_flow_imp.g_varchar2_table(18) := '3582C2578E438D7E9CD51DBB693DD77F4AC724013AFEFC5953C78E7CE3A48DC5E2670EDAC7F1F2D5636F3BF994ED8B171EE15267FCA675E83B354B12A03E44E63BEF3C3881B17984CBB53FFE81D3C15B8700A5AFB5209A8DA1009AD564C71241B45D1E01';
wwv_flow_imp.g_varchar2_table(19) := 'B45D8F5A5782684B2601B4A545A33341B42E97005AD7C1EB5510192380BCD0D96A34748804D0160BDE6743862805806602CBE374670A7B2E0885C87DAEF4C0DEBD3D7BD26CF8A4005ADAB7CF7AC7EFB810BCD2369EDFCC03C1F9CE56DBC673A0F9950993';
wwv_flow_imp.g_varchar2_table(20) := '741F3656CEB1F840F2E22FCE6D3E5F9AB6295952003DB0F753E6910D886C80DE7DC70A3FEF9CE737130CBEECC777B6BA30C6624C6CDEBCA6CBDD3CF16D69DFA7699A8C250510AA22F089030F5B90103C077B7CFF7E83E11B3EA664C901E4C445EC5C8CCC';
wwv_flow_imp.g_varchar2_table(21) := '8A39DF523A260B504A22E73C57019473743BF02D6B803AD06FF04308A0C123102680000AD36FF0AD05D0E0110813400085E937F8D6DE00ED198DD6FF77C5839770D8027803346CD9F2F23E241908A0321654565B0101545B2A552C53C01BA083AFFFF2FD';
wwv_flow_imp.g_varchar2_table(22) := 'B20E55969E0221B1F406089946C65C30FA495B8191F949880341008D47465FCF0C513F83B64100AD2903258F40680C83003A746E594B58E20885C6300820B4D33E08159C25760CDCFFE06D3040F7234C8289C8D25420182052A0B2509AC15F3AB7FC4AE8';
wwv_flow_imp.g_varchar2_table(23) := 'CC83016202CA42A89098455A39A20044164A4CBEC14F3746F641C42800D1918944B4ED4B2FED2A103156D100B244479C58BB0A0EB8F7224636569124880610F36162DA50A34463EBA401B1214631078B0A1013D3861A1576A7B5119BE800B1A15E1B99D3';
wwv_flow_imp.g_varchar2_table(24) := 'BB53C2E1CE8A98109BD80A440788093251264CCAE45AD69F02C4805810933666D10A404C94097FF68DE5D3666482FE5C80BE649E0A14DA130362E1D94365B3D6007223DB4D5BE188BBD6B123050ACDADF62D0FD73A40CC1F4796DE581E99C229AE65ED28';
wwv_flow_imp.g_varchar2_table(25) := '3032E602CB155AA3793BA36CEFB51380DC903885731624C1E464093AD2D881D3F672C558D3D629406E700B52F18B3C60E2BF1801E594A977041834433B34EC031C37D35E0072837364833709D4C29E3D479D8D1716BE3D74735AB8A30306CDD00E0DFBB4';
wwv_flow_imp.g_varchar2_table(26) := 'DE019A769E6F08387BE467BFFAEDD0CD69E18ED37AF57DBDEB00EA5B108DDF4C0101D44C2FD59E5240004D09A2CB660A08A0667AE5533B92270228929043ED46000D35F291FC164091841C6A370268A8918FE4B7008A24E450BB1140438D7C24BF055024';
wwv_flow_imp.g_varchar2_table(27) := '2187D3CD764F05D0763D74D5500101D4503055DFAEC0FF010000FFFF13E27BFB0000000649444154030069097A8A2720132A0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7551084414812988850)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700000BF7494441547801EC9D518B5E4719C787908081646D174B841A2C44AC5B8BF1A2B45045D35BF1C6C60BA9E08728162F056F0BFD10BD08DEA47E04DBA28596DE54';
wwv_flow_imp.g_varchar2_table(2) := '8AB1624089852E2D6949025BC842BBFFED3E67674FDEB7EF39EF3B67CE33333F719C3973E63CF3CCEF79FEF3CE7B76D79CDAFDEDAFBFA0C0A0D51C3815F80F041A2680001A0E3E4B0F010190054D1340004D879FC5372C00820F018E40E440E304F80468';
wwv_flow_imp.g_varchar2_table(3) := '3C015A5F3E02683D031A5F3F02683C015A5F3E026831035873470001742868B4480001B41875D6DC1140001D0A1A2D1240002D469D35770410408782460B04FA6B44007D225C3745000134156E16DB278000FA44B86E8A0002682ADC2CB64F0001F48970';
wwv_flow_imp.g_varchar2_table(4) := 'DD14818604D0545C59EC40020860202886D5490001D41957563590000218088A617512400075C695550D24800006822A7A18CE2F25800096A2E1460B0410400B51668D4B092080A568B8D1020104D0429459E352020860291A6ED44060D51A10C02A42DC';
wwv_flow_imp.g_varchar2_table(5) := 'AF9A0002A83ABC2C6E150104B08A10F7AB268000AA0E2F8B5B450001AC22C4FDAA09542C80AAE3C6E212114000894062A64C0208A0CCB8E175220208201148CC94490001941937BC4E4400012402E9CA0CCE0C26800006A362608D0410408D51654D8309';
wwv_flow_imp.g_varchar2_table(6) := '2080C1A8FC0CBC777F3FECEE7D1E6EDEB97B58DEBBFD6950B16BDD53F1E3B15F4F1080DFD89CF04C49AF043F4CF4BB77C3477B7BE1DEFEFE61B18176AD7B2A1A2B21E8591B437D92000238C9C3DD959257897FF320E995E0631D9410F4AC6CC8D6D8E74B';
wwv_flow_imp.g_varchar2_table(7) := '1B3FD65F04309658C6F1DABD95BCFDC4DFDADE0E3B3FF969579E79FE6A50B1BEEF7CFFF1A031B1ABB2215BB219F7B7DE46004E334089AADD3B764F897D98E8579E0B5B172E74C5C658DFA34F3E19760EC668AC9EB1FBAA6553B6D5A68480001C66818E2B';
wwv_flow_imp.g_varchar2_table(8) := '4A54734DBBB9767725B6F50DADF54C5F08B2AD3986DAA8791C0270165DEDCE3AAE985BDAC1B59B6B77B7BE756A0941B6EC59CDA1B9ECBAD51A01388ABC1252BBB3B9A48455E2DAF5A6B56CC9A6D9D15C9AD3AE5BAC2B1240D9E1D31B1A25A4AD4289AA84';
wwv_flow_imp.g_varchar2_table(9) := 'B5EB54B56CCAB6D9D39C9ADBAE5BABAB128002A9B3ADDE7F9756F486C6924F09AA44B5EBD4B56CEB7B85D9D5DC4378896D6D9F18D50840C1512075B6B5C0965A2B41A7F6FDD19D27464F21B6FAC4A849045508400151704647D4E103DAFD73B8A52FD5EB';
wwv_flow_imp.g_varchar2_table(10) := 'CE251168C3C9E1E7D473142F0025BF0262A02E3EF57478F6C597362A664BF59557AF85A98BE6B13266F7BFB3BB1B6EBCFED7F0F66BD70F8BDA1FBEFFBE995A59F7E75AB5CEC77EF1CBCEA6361C1D39BB8E421BC50BE0DEFDFB1D7A25FFC59FFDBCBB2EA1';
wwv_flow_imp.g_varchar2_table(11) := 'F1DF3F5FEBDC8CCFE55DE7928692FDC6DFFF16EEDCBE1DC2D118B5FFFFEF0FC21811C4737EFA8FF78E2C2DAE1EFBCD0B2116C1EEDEDEE28105F5962F80FDFD0E7769C9DF397ED4D8FAD62347ADAFAF94E04AF665A324020964D9FDB83FFE2EF0BFBF5C8F';
wwv_flow_imp.g_varchar2_table(12) := '6F2D6C4B0476439F02D62EB52E5E00A58237BF3FFBE05FD60CE71F592D0025BF12DC1ED2A79E1DF9D4B67E09444724BBA65E4C00012CE692ADF7B39BFF1935D79D4F3EEEC62BE1E34F3DB5D567033EBCF14F6B522F218000968099A35B6F6656CDAB9DDD';
wwv_flow_imp.g_varchar2_table(13) := 'C628E1AD6D75DC178FB5FBFD3A9E73AC18FBB64ABC460025460D9F3B029B3610C0A604133E3FE4CC1EBFB5B9F5E61B0FCC1EF7C5631F1878D43164CEA3A155560860E6B03E74E97BA33C88DFDADC7AF79D1027BCDAEA338343DF2AD9F8B1BED87325D708';
wwv_flow_imp.g_varchar2_table(14) := 'A0B0E8E9CC1EEFEC4AF8B75E7939A8A86DCBD14F79FB3FE8B27B717DF7E3E32FD50F3DFE83F856136D04307398E3A41BFAD6467F1FA0045FE6BA043224F9973DDF523F029839DADF7CE2876B79A004970894EC66406DFDE59804627DABEAF8B5EABABEAC';
wwv_flow_imp.g_varchar2_table(15) := '9AC3F3FD8205E019EB70DF1EFED1E56EB05E5B8EF9522A1128D9F5278F2A6AEB88D4191CD0D09C362CF6C5FA6AAF11808308CFF5E5533F55B6E5CFE583CD3F578D00E6221FCDFBDD5F5DEDAE867E0FE81E48D488BF8B243259841904E0204CF1D1233E92';
wwv_flow_imp.g_varchar2_table(16) := '4CED5AFC3B45F12FB94D3DAF27FB08C04934E223487C3499CABD788EF8579CA79ACFAB5D04E02432F13128DE9917BA97A033C71C09DC9CDC0402981CF1B009740C8A3F05C6BC0D1A36C3F1A878F7576FABC71FAD1D01888293127F119DF2CB70FCEEBFE5';
wwv_flow_imp.g_varchar2_table(17) := 'E38FC28E0044C1498977627D199EE25340BBBF6CDB92E339ADAFA51A01388B76BC234FF129109FFDE3B99C61C8E60E02C8867AD844F18EAC9D5A3BF6B027578FEADB8AE75AFDB48F11A9BD4000A98926B017EFCCF18EBDA9E9D8563CC7A6764B7E1E0138';
wwv_flow_imp.g_varchar2_table(18) := '8C9E76E6F88D507FE75EC7E5BE0DCDB18E9DDA9E41004E23DAFFB9C0265F88F52CBBFFE2402380C55C66EFEDFF5C60932FC4F1B33AFAB0FB1F8717011CB370D78A3F05D6FD42ACA38F9EB5C5B5F83BFFB6F64575410258E47EDD7DFA14D08E6DABD43146';
wwv_flow_imp.g_varchar2_table(19) := 'C719BB5E556BAC9EB171B2259B764DCDBF11E63E07745C39F18578C4FFD9557CF4D142654B35E598009F00C72CDCB6D6390AF58F3E977FFF07B7EB9BD331043027FD8173EBD8A2E38B0DD7B146096ED7FD5AF734C6FAF5AC6CD835F531010470CCC2754B';
wwv_flow_imp.g_varchar2_table(20) := 'C797F828A404D719BFEFB4FA74CFFA95FC7AD6AEA94F1240002779F8BC3AF2EAC77FFCD351EBABAA7FC657AFFECD00D556487E23B1B846008BB9B8ED8DCFF27ABD19FF3B00715B0B88C7EA9AF2200104F02013D73D3ACBEB58634E9A0894FC6A5BBFC668';
wwv_flow_imp.g_varchar2_table(21) := 'AC5D532F268000167371DDAB638D12DC9C54E2ABD8B5EE698C5D532F27800096B3717D4709AE44EF3BA93EDDEBF773BD98000258CCA5885E25BA125ECEEA0D91CEFCEAD3752D65EA752080A9094F6C5F097FE5D56B416F8838F38F878D00C633E3898A08';
wwv_flow_imp.g_varchar2_table(22) := '20808A82C952C6134000E399F1444504104045C16429E3093816C0F8C5F00404C6124000638931BE2A0208A0AA70B298B10410C058628CAF8A0002A82A9C2C662C01043096588EF1CC918D0002C8869A893C1240001EA3824FD90820806CA899C8230104';
wwv_flow_imp.g_varchar2_table(23) := 'E0312AF8948D40550278EB9597438A12D37FFD772F04CA4906319FD4EDDCF6AA12406E78CC573E0104507E0C59C10604AA12C0B32FBE14529498E733CF5F0D39CBD6F6763C7DB8F8D4D349D694828BD938E160E1175509A0F0581CBABF73E5B9108BE0D6';
wwv_flow_imp.g_varchar2_table(24) := 'BBEF845B6FBE71788FFF494F0001A467BAB14544B031C2C1061C0960B0CF4D0C440479C28C00F2705E6B1644B016B6510F218051B8F20F4604D3324700D3F24D621D1124C1B8D008025888C55F272298262608601AAEE3AC0E1C8D0806821A310C018C80';
wwv_flow_imp.g_varchar2_table(25) := 'E5612822481B0504909667166B88201D6604908E65564B88200D6E049086E32C5610C1E6D811C0E60C67B550BA08668577303902388050FA7F11C1FA114400EBB373F52422582F1CC50BE0DCE9D3DDCA5BFFB5E11C228819C7ECBB2014D6285E0017CE9E';
wwv_flow_imp.g_varchar2_table(26) := 'ED90F3BBF321EC4CF8F7044A7E3136E0E7CE9CB166B175F1023877E6748877220568D33F8C8FA3F9F66BD7436925FE2753B596144CC45476644FE5DB071BCF85B3DF50B3E8726A3EEFD3CD7C69EB7C5040D259C4D2D711D0865343F26B8D5508400B5140';
wwv_flow_imp.g_varchar2_table(27) := '24020547D794F404C4F6D2F9F3411B4E7AEBF358AC4600C22711283897B71F0E94F40CC456474EB1AEA55425805A82C23AF2114000F9583393430208608EA030A71B0208C04D2870640E0208600EEACCE986000270130A1C9983000298833A73BA218000';
wwv_flow_imp.g_varchar2_table(28) := 'DC84A20D47BCAD1201788B08FE64258000B2E266326F041080B788E04F560208202B6E26F3460001788B08FE642590510059D7C56410184400010CC2C4A05A0920805A23CBBA06114000833031A8560208A0D6C8B2AE410410C0204C1B0EE271B7041080';
wwv_flow_imp.g_varchar2_table(29) := 'DBD0E0580E0208200765E6704B0001B80D0D8EE52080007250660EB7041080DBD0D4E198F7552000EF11C2BF4909208049F162DC3B0104E03D42F83729010430295E8C7B278000BC4708FF262530A10026F51BE3104842000124C1889152092080522387';
wwv_flow_imp.g_varchar2_table(30) := 'DF49082080241831522A0104506AE4F03B090104900463CF0897C5104000C5840A47A7208000A6A08ACD62082080624285A3531040005350C5663104104031A12AC3D1D2BC4400A5450C7F93124000497162AC340208A0B488E16F52020820294E8C9546';
wwv_flow_imp.g_varchar2_table(31) := '0001941631FC4D4A20A10092FA85310864218000B2606612AF041080D7C8E057160208200B6626F14A0001788D0C7E652180005260C646B1041040B1A1C3F1140410400A8AD828960002283674389E8200024841111BC5124000C586CE87E3A57BF12500';
wwv_flow_imp.g_varchar2_table(32) := '0000FFFF4E8243B00000000649444154030007654E2AD0E8F1410000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7551084745847988850)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC9C4DAF254519C77B7C4924918B4EC47182440C461C21E2C268A24666B6C68D300B04E287301A970C6E49F810067433B2326E79899248D860';
wwv_flow_imp.g_varchar2_table(2) := '06102281F09271840C7021C18491B1FE7D6F9D5BB7E973FB749FEAAAA7BA7E93A9DBEF55CFF37BEAF957559F73EFA71AFE410002D5124000AA0D3D8E43A06910007A01042A268000541C7C5CAF9B80BC4700448102814A09200095061EB7212002088028';
wwv_flow_imp.g_varchar2_table(3) := '502050290104A0D2C0E376DD04BCF7088027C11602151240002A0C3A2E43C01340003C09B610A89000025061D071B96E02A1F7084048837D0854460001A82CE0B80B8190000210D2601F02951140002A0B38EED64DA0EB3D02D025C231042A2280005414';
wwv_flow_imp.g_varchar2_table(4) := '6C5C8540970002D025C231042A22800054146C5CAD9B409FF708401F15CE41A0120208402581C64D08F4114000FAA8700E02951040002A09346ED64D609DF708C03A329C8740050410803541BE78DFD9D37DE5D27D67CF51EC32E88B99CEAD0973F5A7AB';
wwv_flow_imp.g_varchar2_table(5) := '1500750A1525F37FEE3DFB982F97EE3D7B55E553579BC7FA4A73B5B9BFA19865D017339D534C7D59C57A5FCCD50F9A4AFF5523000AF22AF02EC9D5295494CC579BE6B42F95F683AADC5EC57A5FC8D50F240EEA1F1A10549604E4285F162B004A7805B20D';
wwv_flow_imp.g_varchar2_table(6) := 'EA7EC2AF027F1411AE554B40FD4303824A2808EA4B4B85B2380150B094F4527505B20DEA52A3875FB31268FB8E9B25A82F491034A0CCDA6086CA1721003EE9152405AB0D5C069834B970024E0CD4C724042A4BF0B66801F0894FD22FA12B16E4831302CD';
wwv_flow_imp.g_varchar2_table(7) := '2E25022A962D1FB2AD480120F187C2CAF52404022148D2DE0C8D142700525C46FC197A02554E27E084C02F0DA65792E7C96204C08FFA9A7AE54145AB1018202021B8EFECB981BB4C5D2E420018F54DF5198C398A8044C07DECAC3E7BD46D29AE6DD28679';
wwv_flow_imp.g_varchar2_table(8) := '0168413AA89B38C33D103043C0F5D9B6EF9A31A8DF10D302D0027420FB4DE72C048C13707DB7EDC386CD342B002D3807D0303B4C83C03001D787DBBE3C7C67963B4C0A400BCC81CB42844621109B80EBCB6D9F8E5DEF11F56D7AC99C00B4A01CB04D1DE0';
wwv_flow_imp.g_varchar2_table(9) := '3E081441C0F5E9B66F1B33D69400B4801C28638C3007027108B8BEDDF6F138B545A9C59400F0197F9498528965024E04F49D162B269A11006BCA682540D8B13C029F762230A75763EA3621006DF21B82320620F742602C01FDB66ADBE7C73E38C3FD2604';
wwv_flow_imp.g_varchar2_table(10) := '80A9FF0C91A54ADB04DC80676129905D00AC28A1EDDE82754B24606129905500DAE4774AB8C4E0E2130486086829107B1630D466F77A5601E81AC331046A23907B16904D0018FD6BEBEAF8DB4720F72C209B00F4C1E01C046A24907316904F0058FBD7D8';
wwv_flow_imp.g_varchar2_table(11) := 'D7F1B9878066013DA7479F9AF240160168A7FF53ACE519082C9440AE9781590480CFFD17DA8B716B32815CCB80E402904BE926478607219080809601397223B900B8064F27E0491310288EC036B931D559D7E6D447A73D77EC6A73C7B427790A02CB2690';
wwv_flow_imp.g_varchar2_table(12) := '2337920B80A63ACB0E23DE41601A811CB991540078FB3FAD63F0543D0452BF07482A00F584114F21308DC0944F03A6B5B4F7545201C8B1C6D973939F1080401F81A40290638DD3E734E720609540EA1C492600A9D73656038C5D1018229032579209806B';
wwv_flow_imp.g_varchar2_table(13) := '88CFFF8722CF75088C24B0EDED2E2FB7AD82E721008198045C52261B2C5D5B314D5F5F172F00D7B3E10A0442022973259900840EB20F0108D820904C0052BFDDB481172B20301F81183527138018C65207046A209072B044006AE851F808813504920840';
wwv_flow_imp.g_varchar2_table(14) := 'CACF35D7F8C9690814452055CE241180A2C8632C040A2010CB4404201649EA814081041080028366CDE40F3EBAD2A85CFAF0BFEDD69A7DD8B39E0002B09E0D57D61050B2BFBCFB7EF3ECE577DAF2F2FBEF372AFFFEF0C376BB3AEFEE4114D64034721A01';
wwv_flow_imp.g_varchar2_table(15) := '301208EB668449AF64FFE0CA954193758F17050981CAE043DC304820E60D4904C03592ECBBCD31E150D71E018DF64349BF73FC78A3B2F7C4277F4A0854343B40083EC9A77B2655CEB876BA4D730C813D027ED4D748BE7766EFA7125DE5D48F7EDCFCE0CE';
wwv_flow_imp.g_varchar2_table(16) := 'BBDA72EAF499466575ECAE7DF59BB7F48A82840011D86399FB2702903B0246DB578276477D9FF44A74959D1327D65AAF6B37DC76DB4A142406E1CD88404823DF3E02908FBDD99695FC4AD0D04025F050D287F777F725069A1D4844FC35B5A125813F663B';
wwv_flow_imp.g_varchar2_table(17) := '4C20F61D08406CA285D7D797FC9AEA2B8163B8261191988475E91D4378CC7E3A0208403AD6E65BD29A5FA3B23754A3753B6A1F31D5F7F78ED94A4C4211D03B0609CF983AB8370E0104200EC745D472C97D8E1F3A72C3A96F878751F7BB2220E19100456D';
wwv_flow_imp.g_varchar2_table(18) := '84CA0609200083888EBE419D56A397A6B1A5178DC4DE5B8DD07A91E78FE7D84A0434CBF075EBA5E3260CC55BC53F57CB760E3F11802DA8AA13AAD3B6A3D7952B8D12A8E4E25128F9959CFE78CE6D7796B1093FF156D10B44C5604EFB965E37023031C2EA';
wwv_flow_imp.g_varchar2_table(19) := '78EA84131F37FD58AAE41704CD32C25980CE8D298A816231E619EE3D2080001CB0D8784F1D4E1D2F7CE0C6EF7DBFD9B6EC9C3CB9AAF20B377FA3B9E9A73F4B52568DBA1D8DFE6E33EAFFEEA54BCD9B172EACCAA887DDCDDD59C026BEBBC756FF150B2DC5';
wwv_flow_imp.g_varchar2_table(20) := '5627D8D9980002B031AA831B3FF8E8A3D58192F687BFFA4D73E34FEED8BAAC2A753B5FB8E55BCD4D77DF337BB9EEDBB7BAD60EFE8F19FD95F82F3CFE58F3C2DFFEDABCF1D28BABF2F747FFD48AC141AD47EFF5CD02867C3FFDFB3F34120A5F73F705A63F';
wwv_flow_imp.g_varchar2_table(21) := 'BF94ED5C7E200013C86A9DEA1FBBEE861BFD6E91DBF79E7F6E92DD1AF195F8BB972FF73E2F419038F45EEC39D99D05F4DCF289535FFBF95DAB73614C5627D9192480000C223A7C4377AAA991FFF01DE51E6D3AFDD7C8AF040F3DD54C484BA0F09CC44142';
wwv_flow_imp.g_varchar2_table(22) := '119EDB64FFDD97FFB5C96DCD17BF73FBA1FBBAB1397491835E0208402F967A4EBEFBE23F473BFBFE5B6F1D7AE6D63BCF36B7FDE2BE7609D42E87DCFB107F83844282E18FD76DB50C08AFBDF38F67C343F667228000CC04B6946AC3D1F6DAEBAFDFC86C25';
wwv_flow_imp.g_varchar2_table(23) := 'B5BF51A3FE75377DDD1FB65BCD8A7682179AED497E4C2630E78308C09C742BA85BC93EE46677C6B0EEFE6D3E0E5C5727E78F2680001CCD87AB0304DE7BF595813B36BFAC7706FEEEA92F27FDF36C372380006CC689BB0202E148BDFBDA6BC195BD5D89C2';
wwv_flow_imp.g_varchar2_table(24) := 'EEC58B7B07EEE7A64B0B77EBEA7FF7E3C9D50576A2124000A2E22CAFB2F0B3F48DA7EA5F3A7857F0FA334F37AF3FF9C4CA7125FF738F9E5F1D6BA7FB824FE7289B1198FB2E04606EC205D5BFFBF6E1B7FBEB4CD79785C2598044E0A9871E6C549EEB24FF';
wwv_flow_imp.g_varchar2_table(25) := '988F16C3F6BA1FF185D7D88F47000188C7B2C89AF48DC32986EB8B3BA108F4D5A1E49758F45DEB9EDB74F6D17D8EE3ED082000DBF12BFEE970AD1DBE841B724CD3FABEBFEEA3E7240CDBFC1521FD0E84EAA1CC4F0001989FB1E916BA53ED4DBEB4133AA4';
wwv_flow_imp.g_varchar2_table(26) := '115E7F35484549DF6E4F9F692410E17D43FBE1770B86EEADE57A0A3F118014948DB711BE087CF385E7275B3B36E97D435DD1D12F02F96B6CE7258000CCCBB788DAC35FAA19B30C88E51CEBFF5824C7D783008C67B6F827BA23F2DC0E879F3EB0FE9F9BF6';
wwv_flow_imp.g_varchar2_table(27) := 'E1FA1180C33CAA3CD27B8058CB80B100F5DB82E1AC83E9FF1EC1543F118054A48DB7D35D06A49E05080FA3BF28A42D08405ADE665BD32C20342ED5BA9CB7FF21F5F4FB08407AE6665B0C47E01489A9E97F0883E97F4823CD3E0290867311AD845F0A92C1';
wwv_flow_imp.g_varchar2_table(28) := '732F03429109C5476DD75C52FA8E00A4A46DBC2D2D03C29781FA9B7F7399CCE83F17D971F52200E3782DFEEEF065A09CED26AACEC5288CFE31286E5F0702B03DC345D5D09D0584891ACBD1AEA8B0F68F45767C3D08C078668B7FA23B0B18F3E7BD87E028';
wwv_flow_imp.g_varchar2_table(29) := 'F9435161ED7F9858EA23042035F102DAD32C204C4C7D5167AE17828CFE793B04029097BFD9D6BB89B9CD2F09792719FD3D093B5B04C04E2CCC5972FBAF7FBBB249B30025F0EAC4849DEED4BF2B3213AAE4912D0920005B025CF2E35A0A841F0B2A81A72E';
wwv_flow_imp.g_varchar2_table(30) := '05BAE2D1FDCEC192396EEA5B8EFB10801CD40B6AB3FB4270CA5240C92FF1F06EEBFD82C4C51FB3CD470001C8C7BE889695A84A586FEC94A54098FCAA87A9BF28D82808808D3898B642093B7529D0FD08311413D34E57621C025049A0B77573CA5240537F';
wwv_flow_imp.g_varchar2_table(31) := 'CD187CDB4A7E89893F667B4020D71E02908B7C61EDF62D05BAA37BE892923F9CFA6B0641F287846CEC230036E25084154A6025B23756A3BB12DD1FFBAD3E2908935FE7BF7BFFEFB4A118238000180B88757394C8A10828D1BB22D0FD2D424DFDADFB55AB';
wwv_flow_imp.g_varchar2_table(32) := '7D0840AD91DFC2EFEEFB008980467D55D95D1628F93573D0354A3F819C6711809CF40B6D5BEF03C26F09CA0D8DFA4A7E2D0B74AC42F28B82ED8200D88E8F59EB24024AF0D040923FA451C63E0250469C4C5AA9A97D570464A8CEE99AF629B6092000B6E3';
wwv_flow_imp.g_varchar2_table(33) := '63DE3A25BA96034A7ABD1CD456E7CC1B6EC4C0DC662000B923B080F6DBE5C0DDF734FA8480E42F2BA0084059F1C25A084425800044C5496510288B00025056BCB07641042CB882005888023640201301042013789A858005020880852860030432114000';
wwv_flow_imp.g_varchar2_table(34) := '3281A7D9BA0958F11E01B01209EC80400602084006E83409012B0410002B91C00E086420800064804E937513B0E43D0260291AD80281C4041080C4C0690E029608200096A2812D10484C0001480C9CE6EA2660CD7B0460CB883CF5D0834DACB27BF1E2CA';
wwv_flow_imp.g_varchar2_table(35) := '9A57FFF2E7E6F15FDE431960B002C6CE240208C0246C3C048165104000961147BC80C0240208C0246C070FDD7AE7D92656D939797255F157BF794B73EA473F4E5E768E1F5FD9A01DD914CBBF39EA918DA5148B7622005B46E5BA9BBEDEC42A5D53764E9C';
wwv_flow_imp.g_varchar2_table(36) := '68529753A7CF34A108E8BDC4EE6BAF45F331162B5F4F9719C7E3082000E37855717757045E7FE6E9E6F5279FA8C2F7DA9C44006A8BF886FE22021B822AFC3604A0F000CE693E22108FAED59A1000AB913162172260241033998100CC047649D522024B8A';
wwv_flow_imp.g_varchar2_table(37) := 'E6615F1080C33C385A4300115803A6F0D30840E1014C693E22308DB6E5A71000CBD131681B226030285B9884006C01AFD6471181E5441E01584E2C937A820824C53D5B6308C06C68975F3122301C63EB772000D62364DC3E44C0788006CC430006007179';
wwv_flow_imp.g_varchar2_table(38) := '98002230CCC8EA1D0880D5C8146617225058C0F6CD4500F641B0D99E406E11F8FC673FB3BD13116B28A12A04606494BA9DECBD575F1959C3B26F4F2902FC8AF2F67D090198C0F0F39F3918699E7BF47C83081C86984204C45C7FA7C0B7FC956BAEF1BB6C';
wwv_flow_imp.g_varchar2_table(39) := '4710400046C0F2B79EE8743689C0853F3EDCFED10C8D4A538BFEFA8E6F63F7EDB79A372F5C28B6EC7CE97AEF4ABB55B24EE5D27D4EACC5BCAD78FFC7896B3EB7BFC7660C0104600CADFD7BB50CE88E384ADEB693EBAFE74C2CFBD5B79BDDCB979B375E7A';
wwv_flow_imp.g_varchar2_table(40) := 'B1E8D23A12FCD8968F7F5EAC836A9B6E2CC26BB9F64B6917019818298D3874BC89F0223DA6A5D8CDD75EDB281691AAACAE1A04608B90ABE3DD7EFC8B8D3AA1C480724D3B1AA7E020E637EF5CDB6836D6F06F3201046032BA8307D509250694CFB5A3710A';
wwv_flow_imp.g_varchar2_table(41) := '0E627E1001F6A6124000A692E33908AC2150D26904A0A468612B04221340002203A53A089444000128295AD80A81C8041080C840A9AE6E02A5798F00941631EC8540440208404498540581D2082000A5450C7B211091000210112655D54DA044EF9308C0';
wwv_flow_imp.g_varchar2_table(42) := 'C74DF378C33F0840606302A9722689006CEC3537420002490920004971D318046C1140006C82D774AB000004B149444154C5036B0A2550AAD90840A991C36E08442080004480481510289540120138F9F0793E0528B58760771602A972268900642148A3';
wwv_flow_imp.g_varchar2_table(43) := '104844A0E4669209C031BE0B50723FC1F685124826000BE5875B10884E20E5608900440F1F1542A01C02C904E0EAB1E68972B0602904362330C75D2973259900A4FA6EF31C01A14E082C95403201582A40FC82406C022907CB640290EA73CDD8C1A03E08';
wwv_flow_imp.g_varchar2_table(44) := 'A42690325792098020A67CBBA9F628109893C01C75A7CE91A402300730EA84C09208A47C01286E4905E07FC79A07D428050210B04120A900A45CDBD8C08B15101847E0C4C3E7CF8D7B62BBBB930A804C4DBDC6519B1408C42630477D397223B900A45EE3';
wwv_flow_imp.g_varchar2_table(45) := 'CC1128EA84C01C0472E446720148F919E71C41A24E08CC4520476E241700BD07C831D5992B68D40B815804941BB1EADAB49EE40220C3F834401428A51298C5EE4C9F906511801C4A374BD0A814029108A47EFBEFCDCE22006A9C6580285020E008641AFD';
wwv_flow_imp.g_varchar2_table(46) := '5DCB4D3601601920FC1408E425904D00B40C60169037F8B43E9E40F427DCE89F6BFA2F5FB209801A6716200A1408E4239055009805E40B3C2D1B209079F41781AC02200398058802A5460239A7FE9E777601D02CA0714AE80D620B01AB04A2DA65A4CF67';
wwv_flow_imp.g_varchar2_table(47) := '1700419512F242502428551070C9AF3E6FC157130220102C0544815203012BC92FD6660480A580C241593C0137FA5BF2D18C00084AAB8CC600C92E0A04A210707DBBEDE3512A8B53892901904B2D20074AFB14082C8680EBD36DDF36E6903901109F1694';
wwv_flow_imp.g_varchar2_table(48) := '03A67D0A048A27E0FA72DBA70D3A625200C4A905E6C0699F02816209B83EDCF665A30E981500F16AC13980DAA740201781C9EDBABEDBF6E1C915CCFFA0690190FB2D400752FB14081443C0F5D9B6EF1A37D8BC00889F409E78E4FC31BE31281A14CB048E';
wwv_flow_imp.g_varchar2_table(49) := '35CDE31F1F6BCEA8CF5AB6D3DB56840078635BA84E59FD315B089822E0FAE6971F397FA6FD4E8B29C3D61B539400C80D8900B30191A0A420B0491BA58DFAA14FC50980375E42D02E099CEAFA736C219092804FFCD246FD9051B102202724022A08816850';
wwv_flow_imp.g_varchar2_table(50) := '52115842E27B56450B80774222D0165E147A246C2313F049AFE567C9237E17CB22042074CA0B81DEC46A66A0C085D7D987C0A604DABEE39698EA4B4B4AFAD0FFC50980774E6F6225060A9C545B62A0D206D5DFC416020101F50D1525BCFA4CDB771E3E7F';
wwv_flow_imp.g_varchar2_table(51) := '4E7D29B86D51BB8B15806E9424062A6D50DD5241419620A828E82ADD67385E1E01C5D917C55EFD40C527BCFAC79213BE1BD16A04A0EBB8822C415051D055D4097C51A7E82BEA3494E681C64D8D2D96BE98E99C8FABE2EC8B62AF7EA0D2ED1FB51C572B00';
wwv_flow_imp.g_varchar2_table(52) := '430156A7E82BEA3494F3E7AC32E88B99CE0DC5BB7BBD966304A09648E327047A0820003D503805815A082000B5441A3F21D0430001E881C2A9BA09D4E43D025053B4F115021D02084007088710A88900025053B4F115021D0208400708877513A8CD7B04';
wwv_flow_imp.g_varchar2_table(53) := 'A0B688E32F040202084000835D08D4460001A82DE2F80B8180000210C060B76E02357A8F00D418757C86C03E0104601F041B08D4480001A831EAF80C817D0208C03E08367513A8D57B04A0D6C8E337041C0104C041E03F046A258000D41A79FC86802380';
wwv_flow_imp.g_varchar2_table(54) := '003808FCAF9B40CDDE230035471FDFAB27800054DF050050330104A0E6E8E37BF5041080EABB40DD006AF7FEFF000000FFFF8E92506D00000006494441540300A0F259B59D3B74CB0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7551085052925988850)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000001A8494441547801EC94E14AC25014C70F4373454E5DAB91430A6B50E00304416151509FFB10F55A416F103D41117DAA57C848A9AC143F8C28D4020B85E21C59E8';
wwv_flow_imp.g_varchar2_table(2) := '669ECD0D04D9E07F77CED9B9F7FC76EE7605E370EF67981260C85700107460343AF0D96C01CA687CB9FEA73C77000B7FCF2641D9DA86B99D5D78536608C629090BD09015784FEBA4A78808B595D52E89D90DD03219A81B06547239B25FC361CA71D2111E';
wwv_flow_imp.g_varchar2_table(3) := '209E80D4DA3A29A6A5607EFFA04BB57C9E5EB6527C84FA479D6C4999A61C31BB497EBF8105E837199F09B28C3790A21268E905B2CD1839CCE003C01495C06D9054956C416EC7C86106CF00B825B8F7661DB43166FADCDD330016082DEA7F1F21DA18732A';
wwv_flow_imp.g_varchar2_table(4) := '5F00F08D1BB1386071B49D16C73C5F0070212C8C42DB8D7C037053B4339705A855CA50BEBE22A1FD7C7A024E552DB4CF88CE82569B05C0C3A7F32052C50858D52A9720B9B46C5334215BEBD97C16C036A34740D375285D5EF478C28758006C3BBF0CC0A0';
wwv_flow_imp.g_varchar2_table(5) := '102CC044B50AC5E32352F3F6065ECECFFE55EBE19EF2CCFCB1C21DCBCE02A8E3220CAAC970C83B00BB82C704B6031ED767A70700410746BF03DC6FF00B0000FFFF2F636440000000064944415403001031F82153DEC8BD0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7551084129623988849)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECDD5FAB6DD77518F04D882106FBCA160DAA519CAAB8C4912CA23E841892D0CAAF212FB5F390BAA51F2224E4B1D057833F44084E1F62F7A5F4';
wwv_flow_imp.g_varchar2_table(2) := 'D57F4804317E4991AC3AD4C4B1221CE12047D706051C48CEB8BA5BF7DC73F75E73AEBDD79F39E7F819AF7BCED96BAE39C7F88DB3CF1A6BED7D8E7EE6ADFFF23BFF6C63E07BC0F780EF01DF03BE07727D0FFCCCC1FF081020408000816402878306205DC9';
wwv_flow_imp.g_varchar2_table(3) := '254C80000102043400BE070810204080403A8148D81D8050B011204080008164021A806405972E010204086417782F7F0DC07B0EFE254080000102A9043400A9CA2D5902040810C82E70CC5F037094F09100010204082412D000242AB6540910204020BB';
wwv_flow_imp.g_varchar2_table(4) := 'C0A3FC35008F2C7C468000010204D2086800D2945AA204081020905DE076FE1A80DB1A3E27408000010249043400490A2D4D02040810C82EF078FE1A80C73D7C458000010204520868005294599204081020905DE06EFE1A80BB22BE2640800001020904';
wwv_flow_imp.g_varchar2_table(5) := '3400098A2C4502040810C82EF064FE1A80274D3C4280000102048617D0000C5F62091220408040768153F96B004EA9788C00010204080C2EA00118BCC0D22340800081EC02A7F3D7009C76F1280102040810185A4003307479254780000102D905CEE5AF';
wwv_flow_imp.g_varchar2_table(6) := '013827E371020408102030B0800660E0E24A8D00010204B20B9CCF5F0370DEC61E020408102030AC800660D8D24A8C00010204B20B4CE5AF0198D2B18F00010204080C2AA00118B4B0D22240800081EC02D3F96B00A67DEC254080000102430A6800862C';
wwv_flow_imp.g_varchar2_table(7) := 'ABA40810204020BB40297F0D4049C87E020408102030A0800660C0A24A8900010204B20B94F3D700948D8C204080000102C3096800862BA9840810204020BB404DFE1A801A25630810204080C060021A80C10A2A1D02040810C82E5097BF06A0CEC92802';
wwv_flow_imp.g_varchar2_table(8) := '040810203094800660A8724A8600010204B20BD4E6AF01A895328E00010204080C24A00118A898522140800081EC02F5F96B00EAAD8C244080000102C30868008629A5440810204020BBC09CFC350073B48C254080000102830868000629A43408102040';
wwv_flow_imp.g_varchar2_table(9) := '20BBC0BCFC3500F3BC8C264080000102430868008628A3240810204020BBC0DCFC350073C58C274080000102030868000628A2140810204020BBC0FCFC3500F3CD1C418000010204BA17D000745F4209102040804076814BF2D7005CA2E6180204081020';
wwv_flow_imp.g_varchar2_table(10) := 'D0B98006A0F3020A9F00010204B20B5C96BF06E0323747112040800081AE0534005D974FF004081020905DE0D2FC350097CA398E0001020408742CA001E8B878422740800081EC0297E7AF01B8DCCE910408102040A05B010D40B7A51338010204086417';
wwv_flow_imp.g_varchar2_table(11) := 'B8267F0DC0357A8E2540800001029D0A68003A2D9CB00910204020BBC075F96B00AEF373340102040810E8524003D065D9044D80000102D905AECD5F0370ADA0E309102040804087021A800E8B266402040810C82E707DFE1A80EB0DCD408000010204BA';
wwv_flow_imp.g_varchar2_table(12) := '13D000745732011320408040768125F2D7002CA1680E0204081020D0998006A0B382099700010204B20B2C93BF06601947B3102040800081AE0434005D954BB004081020905D60A9FC35004B499A8700010204087424A001E8A858422540800081EC02CB';
wwv_flow_imp.g_varchar2_table(13) := 'E5AF0158CED24C0408102040A01B010D4037A5122801020408641758327F0DC0929AE62240800001029D0868003A2994300910204020BBC0B2F96B0096F5341B0102040810E8424003D04599044980000102D90596CE5F03B0B4A8F90810204080400702';
wwv_flow_imp.g_varchar2_table(14) := '1A800E8A244402040810C82EB07CFE1A80E54DCD4880000102049A17D000345F22011220408040768135F2D700ACA16A4E0204081020D0B88006A0F102098F00010204B20BAC93BF06601D57B3122040800081A60534004D97477004081020905D60ADFC';
wwv_flow_imp.g_varchar2_table(15) := '35006BC99A970001020408342CA00168B838422340800081EC02EBE5AF0158CFD6CC0408102040A059010D40B3A5111801020408641758337F0DC09ABAE62640800001028D0A68001A2D8CB00810204020BBC0BAF96B00D6F5353B010204081068524003';
wwv_flow_imp.g_varchar2_table(16) := 'D06459044580000102D905D6CE5F03B0B6B0F909102040804083021A80068B222402040810C82EB07EFE1A80F58DAD4080000102049A13D00034571201112040804076812DF2D7006CA16C0D0204081020D0988006A0B182088700010204B20B6C93BF06';
wwv_flow_imp.g_varchar2_table(17) := '601B67AB102040800081A60434004D95433004081020905D60ABFC35005B495B8700010204083424A00168A818422140800081EC02DBE5AF01D8CEDA4A0408102040A019010D4033A51008010204086417D8327F0DC096DAD62240800001028D0868001A';
wwv_flow_imp.g_varchar2_table(18) := '2984300810204020BBC0B6F96B00B6F5B61A010204081068424003D04419044180000102D905B6CE5F03B0B5B8F508102040804003021A80068A200402040810C82EB07DFE1A80EDCDAD4880000102047617D000EC5E0201102040804076813DF2D700EC';
wwv_flow_imp.g_varchar2_table(19) := 'A16E4D0204081020B0B3800660E702589E00010204B20BEC93BF06601F77AB1220408000815D053400BBF25B9C00010204B20BEC95BF06602F79EB12203029F0939FFED321B6B7DEFDC7C377EFFFF8B1ED2FDFFED1E1F676777F1C13DBE4027612482EA0';
wwv_flow_imp.g_varchar2_table(20) := '0148FE0D207D02AD08C4C9FE78228F93FB777F7C73D2BFD9FEEEDD770F3FF9A79B66E0D67637E6BBFBE398D8629ED862DE680862BB7BACAF09EC2BB0DFEA1A80FDECAD4C20BDC0F1A4FFE0247D73B23F9EC897868979A321882DD68A4620B6A5D7311F81';
wwv_flow_imp.g_varchar2_table(21) := '9E0434003D554BAC0406103875D2DF3AAD680462D30C6C2D6FBDBB027B7EAD01D853DFDA0412091C4FFC716B3FAEC85B493D1A81D8E28E406CADC4250E026B0B6800D616363F81E402AD9EF8EF96259A80D8A20988EDEE7E5F13585E60DF193500FBFA5B';
wwv_flow_imp.g_varchar2_table(22) := '9DC0B002BD9CF8EF16209A80D8A20988EDEE7E5F1318454003304A25E541A021813871B676AB7F2E4F3401B1452E738F359E408DC0DE6334007B57C0FA040612385EF5C7897389B4EE3DFDF4E1177EE9930FB6E77FE3370FB17DFAB39F3B9CDA625F6CC7';
wwv_flow_imp.g_varchar2_table(23) := 'F171EC1231442EF16B8491DB12F39983402B021A80562A210E029D0BC495F2B557FD71D28E93786C71927FFEE5CF1C9E7DF1C507DBBD679E39C4768E29F6C5761C1FC73E98E3A671383605E78E2D3D1E6F5A8CDC22C7D258FB09D409EC3F4A03B07F0D44';
wwv_flow_imp.g_varchar2_table(24) := '40A07B81B8428E2BE54B12399EF41F9CAC6F4EF871128FED92B94E1D13731D9B8258E39A6620728C5C4FADE33102BD0968007AAB987809342410B7C5E3841857C873C33A9EF8E34A3D4ED2738FBF74FCDD6660EE3C916BE43CF738E309DC1668E1730D40';
wwv_flow_imp.g_varchar2_table(25) := '0B551003810E051E9CFC1FFEF5BE39E1EF75E23F15633403C7BB02A7F69F7B2C9A80F8234261706E8CC709B42EA00168BD42E223D0A0409CF8E235F139A1B574E2BF1BF7A58D4018785FC05D4D5F9705DA18A10168A30EA220D08D409CF0E2C43727E078';
wwv_flow_imp.g_varchar2_table(26) := '53DFD6B7FAE7C4771C1B8D40BC47E0F875CDC7785F40344435638D21D0928006A0A56A888540E30271A28B135E6D9871D51FB7D8B77C8DBF36B673E3A2098898E73402D11085CDB9393D4EE0B6402B9F6B005AA984380874201027BADA30E3041A57FDB5';
wwv_flow_imp.g_varchar2_table(27) := 'E35B1B178D40E4501B57D868026AB58C6B414003D04215C440A0038139EF7C8F5BFE7102ED20ADC9102387C86572D0AD9D6FBDFBEEADAF7C4AE094403B8F6900DAA9854808342B1027FF78E77B4D8071C2ECE9967F29A7C825722A8D8BFD611456F1B98D';
wwv_flow_imp.g_varchar2_table(28) := '40EB021A80D62B243E023B0BC49BFEE2C4560A235EEF8F13659C304B637BDB1F39C5FB0222C752EC611566A571F6E71468296B0D404BD5100B81C604E235EDDA37FDC5EBFD71A26C2C8545C379F6F917AAE60BB3B0AB1A6C10819D0434003BC15B96400F';
wwv_flow_imp.g_varchar2_table(29) := '02B5AF69C7957F0FF95C1B633438B5B9D6DA5D1B93E37B12682B560D405BF5100D816604E23676DCCE2E051427C4383196C68DB23F728D9C4BF9845D1896C6D94F602F010DC05EF2D625D0B040DCBE8EDBD8A510E3D7E4E284581A37DAFEC839722FE515';
wwv_flow_imp.g_varchar2_table(30) := '8661591A677F0E81D6B2D400B4569186E3891F64F10EE7E3167F0BDDF6A3C38806F13BEDA56FC53801C6AFC995C68DBA3F72AF79536058AEF93D727C3EC6DD86D846F596D7F2021A80E54D879B317EA8C40FB0F84116B7358FDB70894A6896409C00671D';
wwv_flow_imp.g_varchar2_table(31) := '30E0E078E3E3DE691D9F8F71B721B678AEC67376EFB8AC7F57A0BDAF3500EDD5A49988E28748FC30891F2ACD0425902604E2EABF89401A08A2E6FD005B8719CFD978EEC67378EBB5ADD78F8006A09F5A6D1A69DC568C1F229B2E6AB12E04E2E4EFEAFF51';
wwv_flow_imp.g_varchar2_table(32) := 'A9E2FD00352F053C3A62BBCFE2391CCFE5ED56B4D23981161FD700B458951D633ABECE1FB715770CC3D20D0B38F93F599CDABF0FF0E491EB3F12CFE5B81B10CFEDF557B3424F021A809EAAB541ACC7D7F93758CA121D0AC4D57F8761AF1E72CB77018EC9';
wwv_flow_imp.g_varchar2_table(33) := 'FBBB0447893D3EB6B9A606A0CDBAEC12955B85BBB077B5A8ABFFF3E56AF92E40441D77023CC743C27614D0001C25927F8C370BC50F88E40CD29F1070F53F8173B3AB87BB00F11C8FE7FA4DB8FEBFA140AB4B69005AADCCC671C59B856A96BCF7B18F1D3E';
wwv_flow_imp.g_varchar2_table(34) := 'FEABBF76F8D4677FE7F0EBBFF707CD6FA59C5EFEA32F1D6C5F3A3CF75BBF5DA23AEC7DF57FFFADB70EAF7FEDABEF6F7FF1952F1F623B3EF6E6ABAF1E622B26B2E2809ABB002FFDFE1F2EFA3D17F3D5D4EF9876ED73FD38DEC771053400E3D6B63AB3DA2B';
wwv_flow_imp.g_varchar2_table(35) := '8238F1BFF89FFFEBE1E3FFE13F1E9E7AEEDF56CF6F60FF027B5EFDC749FDC189FECFFFEC70FFEDB7DFDF8EAAC7C7FEF6AFBE73882DC6C631C7FD5B7EACB90BF037FFEBCB8B86F4D15F79E9F0DCEF7EFE415351DB08D43EE7170D34ED64ED26AE0168B736';
wwv_flow_imp.g_varchar2_table(36) := '9B455673451027FF38F16F1694853615F8DEFFF9DF9BAE57B3589CC4E3641E27F59AF1B7C7C431716CCC71FBF12D3EAFB90BB0561CD108D4340135CFF9B562346F3B021A80766AB14B243557024EFEBB94A6A945B7BEFD1FB7F5E3247E2D42CC11735D3B';
wwv_flow_imp.g_varchar2_table(37) := 'CF9CE3E32EC0D4F87FF8EEFF3FFCE8FFFEE5D490ABF6D536017E2DF02AE6EA835B1EA80168B93A8DC4E6CABF9142AC14C6F7FEE7972667DEF2F6FFF175FEB8AD3F19D48C9D3157DC0D88B9671C76D5D0BDFF305034011FF9C4BF9BCCC1AF054EF2A4D8A9';
wwv_flow_imp.g_varchar2_table(38) := '014851E6F349FEE4A73F3DBFF3664F5CFDDF7CF07F029B08BCFEF075FE35167BF3F56FAF31EDC9394B2F032CFD3E8053417CE493BF7CEA618F6D2AD0F6621A80B6EBB37B74F77EF117778F4100EB0A945EFFFFF0CFFFFCBA013C9C7DED5BF5712760ED35';
wwv_flow_imp.g_varchar2_table(39) := '1EA652FC102F0314075D39E0A9173E75E50C0E1F5D4003307A850BF9C5EF054F0DF16EFF299DFEF7D5BC165D7A4D7B098578B35E9CA097986B6A8E5823D69A1AB3C4BE1AB31AFB6B6289DF0E983ABEF4DC9F3AD6BE3A81D64769005AAF90F808EC28B0D5';
wwv_flow_imp.g_varchar2_table(40) := '6BD9F166BD9A34EF9DF83B14F13729E6BC5455BB564D3C5363B6B29B8AC13E0253021A80291DFB080C2EF0CEB75F9BCCF0DEBF5AFFF67FED15799CE45F3CF17728E22E55BC5135FE30558C994CE8E1CEDA351F0EBFE843C9AE647FD1A20E6A48A0FD5034';
wwv_flow_imp.g_varchar2_table(41) := '00EDD74884048616A8B9228F137B9CE44B103126C696C6D5AC599AC37E02BD0B68007AAFA0F809AC28B0F61B006BAEC4E3841E27F6DA34636C1C531ABFF6AF0596ECFEE13BFFAF14A2FD1D0BF410BA06A0872A8991C04A023D9C84E2843E37FD38E6DEC7';
wwv_flow_imp.g_varchar2_table(42) := '3E3679D896BF163819889D047612D000EC046F59023D08D4BC9BFD9A3CEEFFFD0F270FAFB9600DC4DA0000100049444154923F37C153CF7EFCDCAE4D1E5FDB6E93242C72A1401F876900FAA8932809AC22B0C5EFA35F13F8357F87E29A63AF89D9B1047A';
wwv_flow_imp.g_varchar2_table(43) := '11D000F4522971121850207E2F7F2AAD7887FFD4FEA97DA5634B6B4FCDBDC4BED69BAF2572CC3A472F796B007AA994380910204080C082021A8005314D4580C03C81D21FCB79E77B7F3D6FC25BA34BC796D6BE35954F09CC10E867A806A09F5A8994C0E2';
wwv_flow_imp.g_varchar2_table(44) := '02A5FF62DCDABF2A574AE8FEF7BF5F1A7276FF35C79E9D74C68E925DC97EC6528612B848400370119B830810D842E09D37DFB8789937BEF5CDC9634B7FA96FF2603B099C11E8E9610D404FD5122B81C1049E7DFE85C98CEEFFE0078737BEF1F5C931A776';
wwv_flow_imp.g_varchar2_table(45) := '5E72CCA9793C466064010DC0C8D5951B81C6056A7E573EAEE4E79CD0636C1C534AFDD9175F2C0D5975FF473EF9CBABCE6FF23D04FA5A5303D057BD444B605181D249E8C73F9CFE433D4B04F30BBFF4C9E23471428F137B69608C89B1A571356B96E628ED';
wwv_flow_imp.g_varchar2_table(46) := 'DFC2AE1483FD04A6043400533AF611185CE0A9173E359961E92FF54D1E5CB9B3F64A3C4EECAF7CF10B0F5E12B8FD0EFFF83C4EFCAFFEC91F1F624CCDB2B56BD6CC650C81A3406F1F3500BD554CBC0406149873451E27F9D7BEF2A787576E9A81D85EBBF9';
wwv_flow_imp.g_varchar2_table(47) := '3C1E8BF70BD4D0CC59AB66BE73634ACD53A9F93A37AFC7092C25A001584AD23C043A14F8E8AFBC3419F5567F2D2FAEC8B7F8BDFC5823D69A4C7AA19D25BB92FD426198663381FE16D200F4573311135854A0F4FBE8A5DF675F2A98E75FFECC214ED04BCD';
wwv_flow_imp.g_varchar2_table(48) := '776A9E58E3D4E31E239051400390B1EA7226D0A840E9D7022F0D3B1A8BE77FE3372F3D7CF671A5A6A9D474CD5ED001BB0BF4188006A0C7AA8999C082022DFC26C0319DF8B5C04F7FF6738BDE097870F28FBB0BCF3C735C66F58FA5DF002899AF1EA00508';
wwv_flow_imp.g_varchar2_table(49) := 'DC0868006E10FC9F406681D29BD14A6F665BC32E6ED52FF166BD9823E65A23C6A939F7309B8AC7BEB505FA9C5F03D067DD444D603381D29BD9D60A24DEAC177703E2243E778D38268E8D39E61EBBC4F892D973BFFBF92596310781AB04340057F1399840';
wwv_flow_imp.g_varchar2_table(50) := 'FF02F16EF4D26BD2A5D7B4D7548893789CCCE3A41E5BDCD28FEDB8667C7EDCE275FE181BC71CF76FFDF1CD575F9D5CB2643D79B09D4D0AF41A9406A0D7CA899BC086026FBEFEED0D573BBD549CD4638B5BFAB1C5893EB6F8FCB8C57B084E1FDDCEA35EFF';
wwv_flow_imp.g_varchar2_table(51) := '6FA716D923D10064FF0E903F811B817FF39F3E77F3AFFF2F21E0F5FF25147B9AA3DF583500FDD64EE4041613889701A6268BD7B4F77C19602AB6D6F685D5544C5EFF9FD2B16F4B010DC096DAD622D0B080D7A6AF2F8ED7FFAF37EC6D869EE3D500F45C3D';
wwv_flow_imp.g_varchar2_table(52) := 'B1135850A0F4DA740BEF035830DD55A62ADDFE2F19AF129449099C11D0009C81F130816C02C5BF07F0F6DB072F034C7F57946EFF978CA767B7B73D81BE23D200F45D3FD113584C20DE07E06580CB396B6EFF87F1E52B3892C0B2021A80653DCD46A06B81';
wwv_flow_imp.g_varchar2_table(53) := 'D26F037819E07C79DDFE3F6F33EA9EDEF3D200F45E41F113D850206E717B19E03478D89CDEF3DEA3DEFDFF9E837FDB11D000B4530B9110D85D206E51975E067017E0C932D5DCFE7FF2288FF42DD07FF41A80FE6B2803028B0A945E06285DE92E1A4C2793';
wwv_flow_imp.g_varchar2_table(54) := 'FDED5F7D673252EFFE9FE4B17327010DC04EF09625D0AA40DC0528C5E665804742A5ABFF18E9F67F288CB58D908D0660842ACA81C0C2025E06580EF4B9DFFAEDE526331381050534000B629A8AC02802352F03B80B7078F077114AB7FF47F99E90C76D81';
wwv_flow_imp.g_varchar2_table(55) := '313ED7008C514759105854205E067017A04CFAE31FFEB038C8EDFF2291013B0968007682B72C81D6054A6F5CF366C0C3A174F5EFF67FEBDFE597C537CA511A80512A290F020B0BD45CB9D6BC016EE1B09A99AE26F71AC3661212483A010D40BA924B9840';
wwv_flow_imp.g_varchar2_table(56) := 'BD40E96580D21570FD4AFD8D2CE5EEEABFBF9AD6453CCE280DC038B5940981C5054A6F068C056BAE8463DC485B4DCEFEC33F23557CCC5C340063D65556041611A8793360E96FE02F1248639394AEFEE3CE49D83516B670161018690A0DC048D5940B8115';
wwv_flow_imp.g_varchar2_table(57) := '044A7701E2CD80997E25B0E6EABFF406CA15CA644A02B3053400B3C91C402097405CC9C615ED54D699FEFB00A5ABFF70F2E6BF5018711B2B270DC058F5940D8155046AEE02D45C19AF12DC8693D6E4E8CD7F1B16C45257096800AEE27330811C02357701';
wwv_flow_imp.g_varchar2_table(58) := '6AAE8C7BD7AAC9D1D57FEF553E1FFF687B3400A355543E04561228DD0588656BAE90635C8F5B4D6EAEFE7BAC6CDE983500796B2F7302B304E22E40E9809A2BE4D21CADEEAFC9CDD57FABD55B22AEF1E6D0008C57531911584DA0E60AB7E64A79B500579A';
wwv_flow_imp.g_varchar2_table(59) := 'B826A71A9B95C2332D818B04340017B13988404E819A2BDCB8521EEDD70223A752C56B6C4A73D8DFAEC08891690046ACAA9C08AC28F0D2EFFF6171F6917E2DD0D57FB1DC06742AA001E8B470C226B09740BC17A0F4770146F9E34071F277F5BFD7775A4B';
wwv_flow_imp.g_varchar2_table(60) := 'EB8E198B0660CCBACA8AC0AA0255BF11F0FAB7578D618BC96BFECCB1D7FEB7A88435D610D000ACA16A4E02830B64B80B1057FF712763AA947127C46BFF534263EC1B350B0DC0A89595178195056AEE02BCFEE77FB67214EB4D5F73EBDFDFFC5FCFDFCCEB';
wwv_flow_imp.g_varchar2_table(61) := '0B6800D637B6028121056AEE0244E271251D1F7BDA6A628E5BFFAEFE7BAAEAA5B18E7B9C0660DCDACA8CC0EA02357701E24ABAA75F0B8C937FC45CC27BEA854F9586D84FA069010D40D3E5111C81B605AAEF0274F486C0DA37FE45EE6D5747744B088C3C';
wwv_flow_imp.g_varchar2_table(62) := '870660E4EACA8DC00602FFFEBFFF8FE22AF166BAB8B22E0EDC7940C418B196C270EBBF24647F0F021A801EAA2446028D0BC4EBE1A510E3B67AEB2F05448CA53C6A722DCD617F2F0263C7A90118BBBEB223B089405C11C7AFC495166BF92F04C6D57F29FE';
wwv_flow_imp.g_varchar2_table(63) := 'C831722D8DB39F400F021A801EAA2446021D08D4BC21306EAFB77817204EFE3557FF7EEDAF836FC405431C7D2A0DC0E815961F818D04E24D7171855C5AAEC5BF0D5073F28F5BFFAEFE4BD5B5BF27010D404FD5122B81C6056ADE101829BCFEB5AFC68726';
wwv_flow_imp.g_varchar2_table(64) := 'B6B8FAAF09C4C9BF4669A431E3E7A20118BFC63224B0A940CD7F2DB0959702E2E45F7BF5BF29A2C5086C20A001D800D912043209CC792960EFF703D49EFC5DFD67FA0E7E2FD70CFF6A003254598E043616A879436084B4E76F05C4D57FC450DA9CFC4B42';
wwv_flow_imp.g_varchar2_table(65) := 'F6F72AA001E8B572E226D0B040DC058837CD95428C97026A4FC4A5B9E6EC8F356BAFFEE7CC6BEC280239F2D000E4A8B32C096C2E1057CE35BF151027E22D5F0A88B562CD1248C41E3994C6D94FA057010D40AF951337810E045A7C29A0F66587DAD83B28';
wwv_flow_imp.g_varchar2_table(66) := '8310670A6419AE01C852697912D841A0B59702E2D67FBCEC50A288972F22F6D238FB09F42CA001E8B97A6227D08140DC468FDBE9A550E3B67C9CA04BE32EDD1F73C71AA5E3E3E41F3197C6D93FAA409EBC3400796A2D5302BB09D4DE4E8F1374BC46BF74';
wwv_flow_imp.g_varchar2_table(67) := 'A03167CC5D33AF937F8D92312308680046A8A21C08342E10B7D36BFE4050A451FB1A7D8CADDD6AE78CABFFDA398D1B532053561A804CD5962B811D05A209A87929205EA38FDBF54B851A73C59CA5F9E2E4EFEABFA464FF48021A8091AA2917028D0BC47F';
wwv_flow_imp.g_varchar2_table(68) := '2BA0A60988DBF571E2BE369D9823E6AA99C7C9BF4669F431B9F2D300E4AAB76C09EC2EB0D5FB01E6BCEE5FFBF2C4EE780220B0A0800660414C5311205016889702E2767B79E4E170CD7F3AB8F6D8882562AA89C798B105B265A701C85671F9126840206E';
wwv_flow_imp.g_varchar2_table(69) := 'B7C789B72694D7BFF6D59A618F8DA93D266288581E3BD817049208680092145A9A045A1388136FCDFB01E20D7CF15A7E6DFC31368E298D8FB52386D238FBB308E4CB530390AFE63226D08CC09CF703C489BD14788CA97DD35FEDDAA535ED27D0AB8006A0';
wwv_flow_imp.g_varchar2_table(70) := 'D7CA899BC00002F1DA7BED1BF0E2C41E27F87369C7BE18736EFFEDC7E3D67FAC7DFB319FE716C898BD062063D5E54CA021813811C709B926A438C1C789FEEED8782CF6DD7DFCD4D7B1965BFFA7643C964D400390ADE2F225D0A0409C90E3C45C135A9CE8';
wwv_flow_imp.g_varchar2_table(71) := 'E357FC8E63E3F378ECF8F5D4C75823D69A1A635F46819C396B0072D65DD6049A13881373BC31AF26B0F815BF38F1C7169FD71CE3E45FA3644C26010D40A66ACB9540E302B57F2930D288137F6CF179698BC6221A8CD238FB730A64CD5A0390B5F2F226D0';
wwv_flow_imp.g_varchar2_table(72) := 'A8C09C26A0268538F9C79C35638D219049400390A9DA7225D089409CB0E3C47D6DB83147CC75ED3C8E1F59206F6E1A80BCB5973981A60596F83DFD25E6681A497004AE10D0005C81E7500204D613885F0F7CF98FBE7488ABF8B9ABC431F1F705628EB9C7';
wwv_flow_imp.g_varchar2_table(73) := '1A9F4B2073B61A80CCD5973B810E04E2167E9CD06B438DB1718C937FAD987159053400592B2F6F021D09C4093D7E8DAF14F2F1E45F1A673F81F70472FFAB01C85D7FD913E846207E8D6FAA09887DD1287493904009EC2CA001D8B900962740A05E209A80';
wwv_flow_imp.g_varchar2_table(74) := '785F409CECE3A8B8E28F2D5EEF8F7DF1988D40AD40F6711A80ECDF01F227D0A1409CECA311882BFED8BCDEDF611185BCBB800660F712088000010204B617B0A206C0F70001020408104828A0014858742913204020BB80FC0F070D80EF02020408102090';
wwv_flow_imp.g_varchar2_table(75) := '50400390B0E852264080406E01D987800620146C0408102040209980062059C1A54B800081EC02F27F4F4003F09E837F0910204080402A010D40AA724B96000102D905E47F14D0001C257C24408000010289043400898A2D55020408641790FF23010DC0';
wwv_flow_imp.g_varchar2_table(76) := '230B9F11204080008134021A8034A59628010204B20BC8FFB68006E0B686CF09102040804012010D4092424B93000102D905E4FFB88006E0710F5F11204080008114021A8014659624010204B20BC8FFAE8006E0AE88AF09102040804002010D4082224B';
wwv_flow_imp.g_varchar2_table(77) := '91000102D905E4FFA48006E049138F102040800081E1053400C3975882040810C82E20FF53021A80532A1E234080000102830B6800062FB0F4081020905D40FEA7053400A75D3C4A80000102048616D0000C5D5EC911204020BB80FCCF096800CEC9789C';
wwv_flow_imp.g_varchar2_table(78) := '00010204080C2CA00118B8B852234080407601F99F17D0009CB7B18700010204080C2BA00118B6B412234080407601F94F096800A674EC234080000102830A6800062DACB4081020905D40FED3021A80691F7B0910204080C090021A8021CB2A29020408';
wwv_flow_imp.g_varchar2_table(79) := '6417907F4940035012B29F00010204080C28A00118B0A852224080407601F9970534006523230810204080C070021A80E14A2A210204086417907F8D8006A046C91802040810203098800660B0824A87000102D905E45F27A001A8734A3BEA952F7EE1D0';
wwv_flow_imp.g_varchar2_table(80) := 'F3562ADCD7FEDBE70F3606A37E0F94BEFFEDCF2DA001C85D7FD9132040603001E9D40A68006AA58C23408000010203096800062AA654081020905D40FEF5021A807A2B230910204080C030021A80614A2911020408641790FF1C010DC01C2D6309102040';
wwv_flow_imp.g_varchar2_table(81) := '80C020021A80410A290D020408641790FF3C010DC03CAF74A37FFDF7FEE0D0F3562AD8A73FFBB983AD6C70EFE9A74B94EFEFFFF8AFFE5AD7DF333D7FBFDF8DFDFDA2F884C009010DC009140F1120F0B8C0F32F7FE650DB04BCF1AD6F1EDEF8C6D71F9FC0';
wwv_flow_imp.g_varchar2_table(82) := '57045617B0C05C010DC05C31E3092415D004242DBCB48715D0000C5B5A8911585E4013B0BCA919971130CB7C010DC07C334710482DA009485D7EC90F24A00118A8985221B0958026602B69EBD4091875898006E01235C7102070D004F82620D0B78006A0';
wwv_flow_imp.g_varchar2_table(83) := 'EFFA899EC0AE029A805DF92DFE50C087CB04340097B9398A008187029A8087103E10E84C4003D059C1844BA045B0083B7400000D4E49444154014D408B55C912933C2F15D0005C2AE73802041E13D0043CC6E10B02CD0B68009A2F910009F423A009E8A7';
wwv_flow_imp.g_varchar2_table(84) := '56A3442A8FCB05340097DB3992008113029A8013281E22D0A08006A0C1A2088940EF029A80DE2BD84BFCE2BC464003708D9E630910382BA009384B630781260434004D94411004C614D0048C59D756B212C775021A80EBFC1C4D80404140135000B29BC0';
wwv_flow_imp.g_varchar2_table(85) := '4E021A809DE02D4B209380262053B5B7CAD53AD70A6800AE15743C010255029A802A2683086C26A001D88CDA42040868027C0F2C25609EEB053400D71B9A81008119029A801958861258514003B022AEA90910382DA00938EDE2D15A01E39610D0002CA1';
wwv_flow_imp.g_varchar2_table(86) := '680E0204660B680266933980C0A2021A8045394D4680C01C014DC01C2D638F023E2E23A00158C6D12C04085C28A009B810CE6104AE14D0005C09E8700204AE17D0045C6F986706992E25A001584AD23C04085C25A009B88ACFC104660B68006693398000';
wwv_flow_imp.g_varchar2_table(87) := '81B50434016BC98E33AF4C9613D0002C67692602041610D0042C80680A0215021A800A24430810D8564013B0AD773FAB897449010DC0929AE622406031014DC062942622705240037092C5830408B420A00968A10AEDC4209265053400CB7A9A8D008185';
wwv_flow_imp.g_varchar2_table(88) := '0534010B839A8EC043010DC043081F081068574013D06E6DB68BCC4A4B0B68009616351F0102AB0868025661356962010D40E2E24B9D406F029A80DE2AB65CBC665A5E4003B0BCA919091058514013B022AEA95309680052955BB204C610D0048C51C7FA';
wwv_flow_imp.g_varchar2_table(89) := '2C8C5C434003B086AA390910585D4013B03AB1050617D0000C5E60E911185940133072751FE5E6B375043400EBB89A9500818D0434011B415B6638010DC070259D97D0877EF667270F78E77B7F3DB9DF4E022D0868029EAC42E9B95B7AEE3F39E35E8F58';
wwv_flow_imp.g_varchar2_table(90) := '772D010DC05AB283CC7BFFFBDF1F2413698C2EA00978BCC29EBB8F7BF8EA49010DC093261EB925F0CE9B6FDCFACAA704DA16D0043CAACF1BDFFAE6A32F4E7CF6A10F7CE0C4A3ED3D24A2F5043400EBD97631F3331FFCE0649CF77FF083C31BDFF8FAE418';
wwv_flow_imp.g_varchar2_table(91) := '3B09B424F0FCCB9F39DC7BFAE9AA90E22439E2F7F788395515D4A059021A80595CE30DFED007A6DF0310198FFA433272B38D2990B90988937F3C674B957DE6833F571AD2C07E21AC29A0015853B793B9FF75E12E40A4113F50E2074B7C6E23D08340C626';
wwv_flow_imp.g_varchar2_table(92) := '209EA3F15C2DD5A7E6395F9AC3FEFE053400FDD7F0EA0C6AAF04E207CB2B5FFCC28397044AEF30BE3A281310584020431310CFC538F1BFFA277F7C88E7680D5BED73BE66AE35C7987B5D010DC0BABEDDCC3EE78A207EC8BCF6953F3DBC72D30CB4BE950A';
wwv_flow_imp.g_varchar2_table(93) := 'F0175FF9F2C136B6C1FDB7DF2E7D1BBCBF3FBEB75BFF9EBE1BDF6B37CFC5883BDEAFF37E22139FCC79AE4F4C63D700021A80018AB8440A7145E0F78297903407817605E2391ECFF57623BC1D99CFD716D000AC2DDCD1FC9FB8F7E143FC80E82864A11220';
wwv_flow_imp.g_varchar2_table(94) := '3043209EE333861B3AB8800660F002CF4DEF998A3704CE9DD3780204F61588C6FE131FFEF0BE41CC5CDDF0F5053400EB1B77B542FC5AE04B4F7FD49D80AEAA265802E7051E9CFCE3EE5EC5AFFC9E9FC59E11053400235675819CE256A1370B2D00690A02';
wwv_flow_imp.g_varchar2_table(95) := '3B0AC473389ECB3B8670E1D20EDB424003B08572A76B3CF3C19F3BC4DD80F821D2690AC2269052209EB3F1DC8DE7704A004957096800AA98720F8A1F22F1C3247EA8C416B71463CBAD227B026D08C473F1B8C5EBFCF15C8DE76C1BD15D1685A3B611D000';
wwv_flow_imp.g_varchar2_table(96) := '6CE33CC42AF14325B6B8A5185BFCA0B17DF4C15D120E1CF6FA1E88E7E2718BF7F00CF1C346129B0868003661B60801020408D40918B5958006602B69EB102040800081860434000D154328040810C82E20FFED043400DB595B8900010204083423A00168';
wwv_flow_imp.g_varchar2_table(97) := 'A61402214080407601F96F29A001D852DB5A0408102040A011010D4023851006010204B20BC87F5B010DC0B6DE562340800001024D0868009A288320081020905D40FE5B0B6800B616B71E010204081068404003D040118440800081EC02F2DF5E4003B0';
wwv_flow_imp.g_varchar2_table(98) := 'BDB9150910204080C0EE021A80DD4B2000020408641790FF1E021A803DD4AD4980000102047616D000EC5C00CB13204020BB80FCF711D000ECE36E550204081020B0AB800660577E8B13204020BB80FCF712D000EC256F5D0204081020B0A3800660477C';
wwv_flow_imp.g_varchar2_table(99) := '4B13204020BB80FCF713D000EC676F650204081020B09B800660377A0B13204020BB80FCF714D000ECA96F6D0204081020B0938006602778CB12204020BB80FCF715D000ECEB6F750204081020B08B80066017768B12204020BB80FCF716D000EC5D01EB';
wwv_flow_imp.g_varchar2_table(100) := '1320408000811D0434003BA05B92000102D905E4BFBF800660FF1A888000010204086C2EA001D89CDC82040810C82E20FF160434002D54410C04081020406063010DC0C6E096234080407601F9B721A00168A30EA22040800001029B0A680036E5B61801';
wwv_flow_imp.g_varchar2_table(101) := '0204B20BC8BF15010D402B9510070102040810D8504003B021B6A5081020905D40FEED086800DAA985480810204080C066021A80CDA82D44800081EC02F26F494003D05235C44280000102043612D0006C046D190204086417907F5B021A80B6EA211A02';
wwv_flow_imp.g_varchar2_table(102) := '04081020B08980066013668B10204020BB80FC5B13D000B45611F11020408000810D0434001B205B82000102D905E4DF9E8006A0BD9A88880001020408AC2EA001589DD802040810C82E20FF160534002D56454C04081020406065010DC0CAC0A6274080';
wwv_flow_imp.g_varchar2_table(103) := '407601F9B729A00168B32EA2224080000102AB0A680056E53539010204B20BC8BF55010D40AB951117010204081058514003B022AEA9091020905D40FEED0A6800DAAD8DC80810204080C06A021A80D5684D4C800081EC02F26F594003D07275C4468000';
wwv_flow_imp.g_varchar2_table(104) := '0102045612D000AC046B5A0204086417907FDB021A80B6EB233A0204081020B08A80066015569312204020BB80FC5B17D000B45E21F1112040800081150434002BA09A92000102D905E4DFBE8006A0FD1A899000010204082C2EA001589CD484040810C8';
wwv_flow_imp.g_varchar2_table(105) := '2E20FF1E0434003D54498C04081020406061010DC0C2A0A6234080407601F9F721A001E8A34EA22440800001028B0A680016E53419010204B20BC8BF17010D402F951227010204081058504003B020A6A9081020905D40FEFD086800FAA9954809102040';
wwv_flow_imp.g_varchar2_table(106) := '80C062021A80C5284D44800081EC02F2EF494003D053B5C44A80000102041612D0002C04691A0204086417907F5F021A80BEEA255A0204081020B08880066011469310204020BB80FC7B13D000F45631F1122040800081050434000B209A82000102D905';
wwv_flow_imp.g_varchar2_table(107) := 'E4DF9F8006A0BF9A899800010204085C2DA001B89AD004040810C82E20FF1E0534003D564DCC0408102040E04A010DC095800E274080407601F9F729A001E8B36EA226408000010257096800AEE27330010204B20BC8BF57010D40AF9513370102040810';
wwv_flow_imp.g_varchar2_table(108) := 'B842400370059E43091020905D40FEFD0A6800FAAD9DC80910204080C0C5021A808BE91C48800081EC02F2EF594003D073F5C44E80000102042E14D0005C08E7300204086417907FDF021A80BEEB277A020408102070918006E022360711204020BB80FC';
wwv_flow_imp.g_varchar2_table(109) := '7B17D000F45E41F11320408000810B04340017A03984000102D905E4DFBF8006A0FF1ACA800001020408CC16D000CC267300010204B20BC87F04010DC00855940301020408109829A00198096638010204B20BC87F0C010DC01875940501020408109825';
wwv_flow_imp.g_varchar2_table(110) := 'A00198C56530010204B20BC87F14010DC02895940701020408109821A00198816528010204B20BC87F1C010DC038B594090102040810A816D00054531948800081EC02F21F494003305235E54280000102042A05340095508611204020BB80FCC712D000';
wwv_flow_imp.g_varchar2_table(111) := '8C554FD91020408000812A010D40159341040810C82E20FFD1043400A355543E0408102040A042400350816408010204B20BC87F3C010DC0783595110102040810280A68008A440610204020BB80FC4714D0008C585539112040800081828006A0006437';
wwv_flow_imp.g_varchar2_table(112) := '010204B20BC87F4C010DC09875951501020408109814D0004CF2D849800081EC02F21F554003306A65E54580000102042604340013387611204020BB80FCC715D0008C5B5B99112040800081B3021A80B3347610204020BB80FC4716D0008C5C5DB91120';
wwv_flow_imp.g_varchar2_table(113) := '4080008133021A8033301E264080407601F98F2DA00118BBBEB22340800001022705340027593C48800081EC02F21F5D4003307A85E54780000102044E0868004EA07888000102D905E43FBE800660FC1ACB9000010204083C21A0017882C403040810C8';
wwv_flow_imp.g_varchar2_table(114) := '2E20FF0C021A800C5596230102040810B823A001B803E24B0204086417907F0E010D408E3ACB9200010204083C26A001788CC317040810C82E20FF2C021A802C9596270102040810B825A001B885E1530204086417907F1E010D409E5ACB940001020408';
wwv_flow_imp.g_varchar2_table(115) := 'BC2FA001789FC227040810C82E20FF4C021A804CD5962B01020408107828A0017808E103010204B20BC83F9780062057BD654B80000102041E0868001E30F887000102D905E49F4D400390ADE2F225408000010237021A801B04FF274080407601F9E713';
wwv_flow_imp.g_varchar2_table(116) := 'D000E4ABB98C0910204080C04103E09B80000102E905006414D00064ACBA9C0910204020BD800620FDB700000204B20BC83FA780062067DD654D80000102C9053400C9BF01A44F80407601F96715D00064ADBCBC0910204020B580062075F9254F804076';
wwv_flow_imp.g_varchar2_table(117) := '01F9E715D000E4ADBDCC0910204020B180062071F1A54E80407601F96716D00064AEBEDC0910204020AD8006206DE9254E80407601F9E716F817000000FFFF0D8344680000000649444154030074E7851E4269CBED0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7551085368700988851)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7551087276313988853)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Administrator',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:3yhrn6vMomFS9lJSiUELavVJBvfPg1Nm_2g2zEGMqLs'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/contribution_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7551087492433988853)
,p_name=>'Contribution Rights'
,p_static_id=>'contribution-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Administrator,Contributor',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not a Contributor'
,p_version_scn=>'SH256:ciFz4rcxddalYIUr3Jinzh7tWbPXCTrEEDvj0GvJb6Y'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_admin
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7748077585958389083)
,p_name=>'ES_ADMIN'
,p_static_id=>'es-admin'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT 1',
    'FROM USUARIOS_APP',
    'WHERE UPPER(usuario) = UPPER(:APP_USER)',
    '  AND rol = ''ADMIN''')))).to_clob
,p_error_message=>unistr('No tienes autorizaci\00F3n para ingresar')
,p_version_scn=>'SH256:wd7D6SLpaHd5n0dtis_zy9QRJrgPOtQmLCfBEPWxVJc'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261025170213Z')
,p_updated_on=>wwv_flow_imp.dz('20261025170213Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_conductor
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7749709131249015224)
,p_name=>'ES_CONDUCTOR'
,p_static_id=>'es-conductor'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT 1',
    'FROM USUARIOS_APP',
    'WHERE UPPER(usuario) = UPPER(:APP_USER)',
    '  AND rol IN (''CONDUCTOR'', ''ADMIN'')')))).to_clob
,p_error_message=>'Permitido solo para conductores'
,p_version_scn=>'SH256:AalASGFbacWoLm04aaDBhyNVPm2w0axyBCSW3AOyM9M'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261025170347Z')
,p_updated_on=>wwv_flow_imp.dz('20261025170347Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_pasajero
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7749973634776019977)
,p_name=>'ES_PASAJERO'
,p_static_id=>'es-pasajero'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT 1',
    'FROM USUARIOS_APP',
    'WHERE UPPER(usuario) = UPPER(:APP_USER)',
    '  AND rol IN (''PASAJERO'', ''ADMIN'')')))).to_clob
,p_error_message=>unistr('Acceso \00FAnicamente para pasajeros')
,p_version_scn=>'SH256:4D0wfKYKfkE1vw4XhmoL6fhKXYTiUUTr1vKOOHzNTmw'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261025170435Z')
,p_updated_on=>wwv_flow_imp.dz('20261025170435Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/reader_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7551087314688988853)
,p_name=>'Reader Rights'
,p_static_id=>'reader-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if nvl(apex_app_setting.get_value(',
    '    p_name => ''ACCESS_CONTROL_SCOPE''),''x'') = ''ALL_USERS'' then',
    '    -- allow user not in the ACL to access the application',
    '    return true;',
    'else',
    '    -- require user to have at least one role',
    '    return apex_acl.has_user_any_roles (',
    '        p_application_id => :APP_ID, ',
    '        p_user_name      => :APP_USER);',
    'end if;')))).to_clob
,p_error_message=>'You are not authorized to view this application, either because you have not been granted access, or your account has been locked. Please contact the application administrator.'
,p_version_scn=>'SH256:rraFlo6EMInHtSUuxfoZXPob0ulO3Y_yKNkQ5x_t8NI'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/app_access_control/administrator
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(7551086800813988852)
,p_static_id=>'ADMINISTRATOR'
,p_name=>'Administrator'
,p_description=>'Role assigned to application administrators.'
,p_version_scn=>'SH256:dheqzA6FvJpxO1XvRjEkdmp8Sopp4a5_9FwX9SJ6d2A'
);
end;
/
prompt --application/shared_components/security/app_access_control/contributor
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(7551087054000988853)
,p_static_id=>'CONTRIBUTOR'
,p_name=>'Contributor'
,p_description=>'Role assigned to application contributors.'
,p_version_scn=>'SH256:E1I9yvnWl7TTVCZZdLycGZM5J4upKtPrWG-og_uLylc'
);
end;
/
prompt --application/shared_components/security/app_access_control/reader
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(7551087181553988853)
,p_static_id=>'READER'
,p_name=>'Reader'
,p_description=>'Role assigned to application readers.'
,p_version_scn=>'SH256:vmP-ozbK0YK2PWJBw-FIve6SxhPxsqFi7yI6JPE-efc'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
wwv_flow_imp_shared.create_app_setting(
 p_id=>wwv_flow_imp.id(7551088210985988856)
,p_name=>'ACCESS_CONTROL_SCOPE'
,p_value=>'ACL_ONLY'
,p_is_required=>'N'
,p_valid_values=>'ACL_ONLY, ALL_USERS'
,p_on_upgrade_keep_value=>true
,p_required_patch=>wwv_flow_imp.id(7551085505577988851)
,p_comments=>'The default access level given to authenticated users who are not in the access control list'
,p_version_scn=>'SH256:wtFSXAJO6ZfBIDZaLT-NWeHYfr8jXR6d7K_DuhjTxbQ'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/access_roles
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7551113052339989204)
,p_lov_name=>'ACCESS_ROLES'
,p_static_id=>'access-roles'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select role_name d, role_id r',
'from APEX_APPL_ACL_ROLES where application_id = :APP_ID ',
'order by 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:hw1yHwou0QVtzlsCnrLSXndSn95AkdZHJv9ZCO7rHeg'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7551096628209988898)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(7551096628209988898)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(7551097316559988900)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(7551096932241988899)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/email_username_format
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7551120266761989212)
,p_lov_name=>'EMAIL_USERNAME_FORMAT'
,p_static_id=>'email-username-format'
,p_lov_query=>'.'||wwv_flow_imp.id(7551120266761989212)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:og77UyB456nZ1KlCr4DAkFaNaKZm9jBHGC16mBmSJsk'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(7551120586733989213)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Email Addresses'
,p_lov_return_value=>'EMAIL'
,p_static_id=>'email'
);
end;
/
prompt --application/shared_components/user_interface/lovs/estudiantes_nombre
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7556364187592150750)
,p_lov_name=>'ESTUDIANTES.NOMBRE'
,p_static_id=>'estudiantes-nombre'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ESTUDIANTES'
,p_return_column_name=>'DOCUMENTO_IDENTIDAD'
,p_display_column_name=>'NOMBRE'
,p_default_sort_column_name=>'NOMBRE'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:ZWkZJI8sdELeYhhwJUea9252951Y3AxepSvmQIITfN4'
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/lovs/paradas_ubicacion
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7619006128299281639)
,p_lov_name=>'PARADAS.UBICACION'
,p_static_id=>'paradas-ubicacion'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'PARADAS'
,p_return_column_name=>'ID_PARADA'
,p_display_column_name=>'UBICACION'
,p_default_sort_column_name=>'UBICACION'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:89A5cTvKUA9FiBoDX1hhSbRln1Vo8x0K0yhg2XZqN-8'
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035451Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/lovs/ubicaciones_localidad
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7565371380039222549)
,p_lov_name=>'UBICACIONES.LOCALIDAD'
,p_static_id=>'ubicaciones-localidad'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'UBICACIONES'
,p_return_column_name=>'UBICACION'
,p_display_column_name=>'LOCALIDAD'
,p_default_sort_column_name=>'LOCALIDAD'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:9TNFsIihBAPNGk4vop0sb6FtmVuZaa-atIc7s9YPb_s'
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221140Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/lovs/vehiculos_documento_identidad
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7558013304196257955)
,p_lov_name=>'VEHICULOS.DOCUMENTO_IDENTIDAD'
,p_static_id=>'vehiculos-documento-identidad'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'VEHICULOS'
,p_return_column_name=>'PLACA'
,p_display_column_name=>'DOCUMENTO_IDENTIDAD'
,p_default_sort_column_name=>'DOCUMENTO_IDENTIDAD'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:RqrYTW8z61Rij0jYA7swKmOrKgY-_GopLfc6nAb2ZfY'
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/lovs/viajes_placa
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7565370640162222548)
,p_lov_name=>'VIAJES.PLACA'
,p_static_id=>'viajes-placa'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'VIAJES'
,p_return_column_name=>'ID_VIAJE'
,p_display_column_name=>'PLACA'
,p_default_sort_column_name=>'PLACA'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:GpHcNt8jf4h3cRkdXnOxNbCkh2h5GVRP7hxYy5V-f9o'
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221140Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(7551088521587988856)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(7551081715599988841)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261130013450Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7551133269289989232)
,p_short_name=>'Administration'
,p_static_id=>'administration'
,p_link=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10000
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7565369647608222428)
,p_short_name=>'Agregar Parada'
,p_static_id=>'agregar-parada'
,p_link=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>5
,p_created_on=>wwv_flow_imp.dz('20261024221139Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221139Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7616716595613647193)
,p_short_name=>'Buscar viajes'
,p_static_id=>'buscar-viajes'
,p_link=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>8
,p_created_on=>wwv_flow_imp.dz('20261025035154Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035154Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18631751544163054121)
,p_short_name=>'Calificar pasajero'
,p_static_id=>'calificar-pasajero'
,p_link=>'f?p=&APP_ID.:104:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>104
,p_created_on=>wwv_flow_imp.dz('20261130012748Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012748Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7621507002666673701)
,p_short_name=>'Cancelar solicitud'
,p_static_id=>'cancelar-solicitud'
,p_link=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>14
,p_created_on=>wwv_flow_imp.dz('20261025050012Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050012Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18623962852721485450)
,p_short_name=>unistr('Crear rese\00F1a')
,p_static_id=>unistr('crear-rese\00F1a')
,p_link=>'f?p=&APP_ID.:101:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>101
,p_created_on=>wwv_flow_imp.dz('20261130004357Z')
,p_updated_on=>wwv_flow_imp.dz('20261130004357Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7627623168801834876)
,p_short_name=>'Demanda por localidad'
,p_static_id=>'demanda-por-localidad'
,p_link=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>20
,p_created_on=>wwv_flow_imp.dz('20261025052704Z')
,p_updated_on=>wwv_flow_imp.dz('20261025052704Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7617584692529768556)
,p_short_name=>'Gestion de solicitudes'
,p_static_id=>'gestion-de-solicitudes'
,p_link=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>12
,p_created_on=>wwv_flow_imp.dz('20261025041207Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041207Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7622241973284886951)
,p_short_name=>'Gestionar viaje'
,p_static_id=>'gestionar-viaje'
,p_link=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>13
,p_created_on=>wwv_flow_imp.dz('20261025043151Z')
,p_updated_on=>wwv_flow_imp.dz('20261025043151Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7625339612538107484)
,p_short_name=>'Historial de viajes'
,p_static_id=>'historial-de-viajes'
,p_link=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>15
,p_created_on=>wwv_flow_imp.dz('20261025050837Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050837Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7551081953490988841)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7632401729293016814)
,p_short_name=>'Ingresos por localidad'
,p_static_id=>'ingresos-por-localidad'
,p_link=>'f?p=&APP_ID.:21:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>21
,p_created_on=>wwv_flow_imp.dz('20261025055723Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055723Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18490242795250935653)
,p_short_name=>unistr('Inicio Rese\00F1as')
,p_static_id=>unistr('inicio-rese\00F1as')
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20261129173859Z')
,p_updated_on=>wwv_flow_imp.dz('20261129173859Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18627332658983851436)
,p_short_name=>unistr('Mis Rese\00F1as')
,p_static_id=>unistr('mis-rese\00F1as')
,p_link=>'f?p=&APP_ID.:102:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>102
,p_created_on=>wwv_flow_imp.dz('20261130005401Z')
,p_updated_on=>wwv_flow_imp.dz('20261130005401Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7625438925596115711)
,p_short_name=>'Modificar datos pasajero'
,p_static_id=>'modificar-datos-pasajero'
,p_link=>'f?p=&APP_ID.:17:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>17
,p_created_on=>wwv_flow_imp.dz('20261025050959Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050959Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18628360799281602533)
,p_short_name=>'Perfil del conductor'
,p_static_id=>'perfil-del-conductor'
,p_link=>'f?p=&APP_ID.:103:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>103
,p_created_on=>wwv_flow_imp.dz('20261130010328Z')
,p_updated_on=>wwv_flow_imp.dz('20261130010328Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7558012196170257813)
,p_short_name=>'Publicar Viaje'
,p_static_id=>'publicar-viaje'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261024211340Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211340Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7553456070607672504)
,p_short_name=>'Registrar Conductor'
,p_static_id=>'registrar-conductor'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261024204000Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7556362976111150606)
,p_short_name=>unistr('Registrar Veh\00EDculo')
,p_static_id=>unistr('registrar-veh\00EDculo')
,p_link=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>3
,p_created_on=>wwv_flow_imp.dz('20261024205548Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205548Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18633448666110096403)
,p_short_name=>unistr('Rese\00F1as recibidas')
,p_static_id=>unistr('rese\00F1as-recibidas')
,p_link=>'f?p=&APP_ID.:105:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>105
,p_created_on=>wwv_flow_imp.dz('20261130013450Z')
,p_updated_on=>wwv_flow_imp.dz('20261130013450Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18622453393296426197)
,p_short_name=>'RFA1 Tablero conductor'
,p_static_id=>'rfa1-tablero-conductor'
,p_link=>'f?p=&APP_ID.:16:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>16
,p_created_on=>wwv_flow_imp.dz('20261130003404Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003404Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18622888434731451629)
,p_short_name=>'RFA2 Tablero pasajero'
,p_static_id=>'rfa2-tablero-pasajero'
,p_link=>'f?p=&APP_ID.:19:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>19
,p_created_on=>wwv_flow_imp.dz('20261130003819Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003819Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18619432439290307044)
,p_short_name=>'RFC1 Top conductores'
,p_static_id=>'rfc1-top-conductores'
,p_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>7
,p_created_on=>wwv_flow_imp.dz('20261130001413Z')
,p_updated_on=>wwv_flow_imp.dz('20261130001413Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18620237894481658340)
,p_short_name=>unistr('RFC2 Evoluci\00F3n conductor')
,p_static_id=>unistr('rfc2-evoluci\00F3n-conductor')
,p_link=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>9
,p_created_on=>wwv_flow_imp.dz('20261130002150Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002150Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18621507736081387420)
,p_short_name=>'RFC3 Comparativo universidad'
,p_static_id=>'rfc3-comparativo-universidad'
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
,p_created_on=>wwv_flow_imp.dz('20261130002737Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002737Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7625641412787140847)
,p_short_name=>'Seleccionar Pasajero'
,p_static_id=>'seleccionar-pasajero'
,p_link=>'f?p=&APP_ID.:18:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>18
,p_created_on=>wwv_flow_imp.dz('20261025051410Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051410Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7619004660514281492)
,p_short_name=>'Solicitar cupo'
,p_static_id=>'solicitar-cupo'
,p_link=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>11
,p_created_on=>wwv_flow_imp.dz('20261025035450Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035450Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7719000342247086432)
,p_short_name=>'Tablero del conductor'
,p_static_id=>'tablero-del-conductor'
,p_link=>'f?p=&APP_ID.:23:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>23
,p_created_on=>wwv_flow_imp.dz('20261025142859Z')
,p_updated_on=>wwv_flow_imp.dz('20261025142859Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7735029850097039484)
,p_short_name=>'Tablero del pasajero'
,p_static_id=>'tablero-del-pasajero'
,p_link=>'f?p=&APP_ID.:24:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>24
,p_created_on=>wwv_flow_imp.dz('20261025160357Z')
,p_updated_on=>wwv_flow_imp.dz('20261025160357Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7715649938042371674)
,p_short_name=>'Viajes por conductor y mes'
,p_static_id=>'viajes-por-conductor-y-mes'
,p_link=>'f?p=&APP_ID.:22:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>22
,p_created_on=>wwv_flow_imp.dz('20261025141238Z')
,p_updated_on=>wwv_flow_imp.dz('20261025141238Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(7551082660942988842)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>4194319937007846
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:_ZA2OCAT0oe8zXeYXS4pqku9eJXOHXBko77-CJUyv6E'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(7551081088060988839)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(7551085505577988851)
,p_build_option_name=>'Feature: Access Control'
,p_static_id=>'feature-access-control'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:oflPhSoxb6RLGIrI0NPG8HuaDVyLNnJobFXxm8ThcXA'
,p_feature_identifier=>'APPLICATION_ACCESS_CONTROL'
,p_build_option_comment=>'Incorporate role based user authentication within your application and manage username mappings to application roles.'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(7551081354200988840)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261024202850Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Wheels Alpes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551096065399988897)
,p_plug_name=>'Wheels Alpes'
,p_static_id=>'wheels-alpes'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Registrar Conductor'
,p_alias=>'REGISTRAR-CONDUCTOR'
,p_step_title=>'Registrar Conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749709131249015224)
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261024204000Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261026024204Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7553455464748672476)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261024204000Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7553458990896672628)
,p_plug_name=>'Registrar Conductor'
,p_static_id=>'registrar-conductor'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ESTUDIANTES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7553464105338672634)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7553465497976672635)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P2_DOCUMENTO_IDENTIDAD'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7553464657677672634)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P2_DOCUMENTO_IDENTIDAD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7553465014645672635)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P2_DOCUMENTO_IDENTIDAD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7553465846628672635)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7553460056394672630)
,p_name=>'P2_APELLIDOS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_item_source_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_prompt=>'Apellidos'
,p_source=>'APELLIDOS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>40
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7553461690875672632)
,p_name=>'P2_CELULAR'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_item_source_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_prompt=>'Celular'
,p_source=>'CELULAR'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7553461269615672631)
,p_name=>'P2_CORREO_INSTITUCIONAL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_item_source_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_prompt=>'Correo Institucional'
,p_source=>'CORREO_INSTITUCIONAL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>30
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7553459241040672629)
,p_name=>'P2_DOCUMENTO_IDENTIDAD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_item_source_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_prompt=>'Documento de identidad'
,p_source=>'DOCUMENTO_IDENTIDAD'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261026024204Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7553459653742672629)
,p_name=>'P2_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_item_source_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7553460803140672631)
,p_name=>'P2_PROGRAMA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_item_source_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_prompt=>'Programa'
,p_source=>'PROGRAMA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>40
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7553460462019672631)
,p_name=>'P2_UNIVERSIDAD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_item_source_plug_id=>wwv_flow_imp.id(7553458990896672628)
,p_prompt=>'Universidad'
,p_source=>'UNIVERSIDAD'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>25
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7553466293038672636)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(7553458990896672628)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Registrar Conductor'
,p_static_id=>'initialize-form-registrar-conductor'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>7553466293038672636
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7553466634179672636)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(7553458990896672628)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Registrar Conductor'
,p_static_id=>'process-form-registrar-conductor'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7553466634179672636
,p_created_on=>wwv_flow_imp.dz('20261024204001Z')
,p_updated_on=>wwv_flow_imp.dz('20261024204001Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>unistr('Registrar Veh\00EDculo')
,p_alias=>unistr('REGISTRAR-VEH\00CDCULO')
,p_step_title=>unistr('Registrar Veh\00EDculo')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749709131249015224)
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261024205547Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261026023959Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7556362382974150575)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261024205548Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205548Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7556363341061150749)
,p_plug_name=>unistr('Registrar Veh\00EDculo')
,p_static_id=>unistr('registrar-veh\00EDculo')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'VEHICULOS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7556368829992150754)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7556370124718150756)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P3_PLACA'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7556369355206150755)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P3_PLACA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7556369747441150755)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P3_PLACA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7556370507330150756)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7556365516749150752)
,p_name=>'P3_ANIO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_item_source_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_prompt=>'Anio'
,p_source=>'ANIO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7556366347465150753)
,p_name=>'P3_CAPACIDAD_CUPOS'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_item_source_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_prompt=>'Capacidad Cupos'
,p_source=>'CAPACIDAD_CUPOS'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7556365902576150752)
,p_name=>'P3_COLOR'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_item_source_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_prompt=>'Color'
,p_source=>'COLOR'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>30
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7556364055711150750)
,p_name=>'P3_DOCUMENTO_IDENTIDAD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_item_source_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_prompt=>'Propietario'
,p_source=>'DOCUMENTO_IDENTIDAD'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CONCAT(CONCAT(e.nombre, '' ''), e.apellidos) AS mostrar,',
'       e.documento_identidad AS valor',
'FROM ESTUDIANTES e',
'JOIN USUARIOS_APP u',
'  ON u.documento_identidad = e.documento_identidad',
'WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
'  AND u.rol = ''CONDUCTOR'''))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261026023959Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7556364787231150751)
,p_name=>'P3_MARCA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_item_source_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_prompt=>'Marca'
,p_source=>'MARCA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>30
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7556365165533150752)
,p_name=>'P3_MODELO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_item_source_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_prompt=>'Modelo'
,p_source=>'MODELO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7556363650321150749)
,p_name=>'P3_PLACA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_item_source_plug_id=>wwv_flow_imp.id(7556363341061150749)
,p_prompt=>'Placa'
,p_source=>'PLACA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>10
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205715Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7556370981665150757)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(7556363341061150749)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>unistr('Initialize form Registrar Veh\00EDculo')
,p_static_id=>unistr('initialize-form-registrar-veh\00EDculo')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>7556370981665150757
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7556371343838150757)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(7556363341061150749)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>unistr('Process form Registrar Veh\00EDculo')
,p_static_id=>unistr('process-form-registrar-veh\00EDculo')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7556371343838150757
,p_created_on=>wwv_flow_imp.dz('20261024205549Z')
,p_updated_on=>wwv_flow_imp.dz('20261024205549Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Publicar Viaje'
,p_alias=>'PUBLICAR-VIAJE'
,p_step_title=>'Publicar Viaje'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749709131249015224)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261024211340Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025205206Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7558011540132257783)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261024211340Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211340Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7558012513883257954)
,p_plug_name=>'Publicar Viaje'
,p_static_id=>'publicar-viaje'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'VIAJES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7558020831938257962)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7558022159453257964)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P4_ID_VIAJE'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7558021329096257963)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P4_ID_VIAJE'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7558021721373257963)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P4_ID_VIAJE'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7558022514151257964)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558016336641257959)
,p_name=>'P4_CUPOS_DISPONIBLES'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_source=>'CUPOS_DISPONIBLES'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024212056Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558014715427257958)
,p_name=>'P4_CUPOS_OFRECIDOS'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_prompt=>'Cupos Ofrecidos'
,p_source=>'CUPOS_OFRECIDOS'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558017115833257960)
,p_name=>'P4_DISTANCIA_RECORRIDA_KM'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_source=>'DISTANCIA_RECORRIDA_KM'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024212057Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558016758345257959)
,p_name=>'P4_DURACION_RECORRIDO_MIN'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_source=>'DURACION_RECORRIDO_MIN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024212056Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558015591084257958)
,p_name=>'P4_ESTADO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_default=>'Programado'
,p_source=>'ESTADO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024212056Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558015984912257959)
,p_name=>'P4_FECHA_HORA_SALIDA'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_prompt=>'Fecha Hora Salida'
,p_format_mask=>'MM/DD/YYYY HH24:MI'
,p_source=>'FECHA_HORA_SALIDA'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_and_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_on', 'FOCUS',
  'show_time', 'Y',
  'use_defaults', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024215305Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558012891834257955)
,p_name=>'P4_ID_VIAJE'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT SEQ_VIAJES.NEXTVAL',
'FROM DUAL'))
,p_item_default_type=>'SQL_QUERY'
,p_source=>'ID_VIAJE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024212056Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558013235277257955)
,p_name=>'P4_PLACA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_prompt=>unistr('Veh\00EDculo')
,p_source=>'PLACA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CONCAT(CONCAT(ve.placa, '' - ''), CONCAT(ve.marca, CONCAT('' '', ve.modelo))) AS vehiculo, ve.placa',
'FROM VEHICULOS ve',
'WHERE ve.documento_identidad = (SELECT u.documento_identidad FROM USUARIOS_APP u WHERE UPPER(u.usuario) = UPPER(:APP_USER))',
'ORDER BY ve.placa'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261025205206Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558013956339257956)
,p_name=>'P4_PUNTO_ORIGEN'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_prompt=>'Punto Origen'
,p_source=>'PUNTO_ORIGEN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>25
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558014357968257957)
,p_name=>'P4_RUTA_GENERAL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_prompt=>'Ruta General'
,p_source=>'RUTA_GENERAL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7558015117091257958)
,p_name=>'P4_TARIFA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_item_source_plug_id=>wwv_flow_imp.id(7558012513883257954)
,p_prompt=>'Tarifa'
,p_source=>'TARIFA'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(1884073267247226518)
,p_validation_name=>'Validar fecha que viene'
,p_static_id=>'validar-fecha-que-viene'
,p_validation_sequence=>10
,p_validation=>':P4_FECHA_HORA_SALIDA > SYSDATE'
,p_validation2=>'PLSQL'
,p_validation_type=>'EXPRESSION'
,p_error_message=>'La fecha y la hora debem ser futuras.'
,p_when_button_pressed=>wwv_flow_imp.id(7558022159453257964)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261024213527Z')
,p_updated_on=>wwv_flow_imp.dz('20261024213527Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1884073334803226519)
,p_process_sequence=>1
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear Viaje'
,p_static_id=>'id-del-viaje-asignar'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'INSERT INTO VIAJES (',
'    id_viaje,',
'    placa,',
'    punto_origen,',
'    ruta_general,',
'    cupos_ofrecidos,',
'    tarifa,',
'    estado,',
'    fecha_hora_salida,',
'    cupos_disponibles,',
'    duracion_recorrido_min,',
'    distancia_recorrida_km',
')',
'VALUES (',
'    SEQ_VIAJES.NEXTVAL,',
'    :P4_PLACA,',
'    :P4_PUNTO_ORIGEN,',
'    :P4_RUTA_GENERAL,',
'    :P4_CUPOS_OFRECIDOS,',
'    :P4_TARIFA,',
'    ''Programado'',',
'TO_DATE(:P4_FECHA_HORA_SALIDA, ''MM/DD/YYYY HH24:MI''),',
'    ',
'    :P4_CUPOS_OFRECIDOS,',
'    NULL,',
'    NULL',
');'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Viaje creado correctamente'
,p_internal_uid=>1884073334803226519
,p_created_on=>wwv_flow_imp.dz('20261024214232Z')
,p_updated_on=>wwv_flow_imp.dz('20261024225338Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7558022947451257965)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(7558012513883257954)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Publicar Viaje'
,p_static_id=>'initialize-form-publicar-viaje'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>7558022947451257965
,p_created_on=>wwv_flow_imp.dz('20261024211341Z')
,p_updated_on=>wwv_flow_imp.dz('20261024211341Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00005
begin
wwv_flow_imp_page.create_page(
 p_id=>5
,p_name=>'Agregar Parada'
,p_alias=>'AGREGAR-PARADA'
,p_step_title=>'Agregar Parada'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749709131249015224)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261024221139Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025210056Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7565369850314222546)
,p_plug_name=>'Agregar Parada'
,p_static_id=>'agregar-parada'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PARADAS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221140Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7565369056564222399)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261024221139Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221139Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7565372860676222551)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7565369850314222546)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221140Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7565374195716222552)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7565369850314222546)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P5_ID_PARADA'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221140Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7565373311582222552)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7565369850314222546)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P5_ID_PARADA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221140Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7565373765975222552)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7565369850314222546)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P5_ID_PARADA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221140Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7565374585747222553)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221140Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7565370109019222547)
,p_name=>'P5_ID_PARADA'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7565369850314222546)
,p_item_source_plug_id=>wwv_flow_imp.id(7565369850314222546)
,p_source=>'ID_PARADA'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221140Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7565370514156222548)
,p_name=>'P5_ID_VIAJE'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7565369850314222546)
,p_item_source_plug_id=>wwv_flow_imp.id(7565369850314222546)
,p_prompt=>'Viaje'
,p_source=>'ID_VIAJE'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CONCAT(CONCAT(v.id_viaje || '''', '' - ''), CONCAT(v.punto_origen, CONCAT('' - '', TO_CHAR(v.fecha_hora_salida, ''MM/DD/YYYY HH24:MI'')))) AS mostrar, v.id_viaje AS valor',
'FROM VIAJES v INNER JOIN VEHICULOS ve ON ve.placa = v.placa',
'WHERE v.estado = ''Programado'' AND ve.documento_identidad = (SELECT u.documento_identidad FROM USUARIOS_APP u WHERE UPPER(u.usuario) = UPPER(:APP_USER))',
'ORDER BY v.fecha_hora_salida DESC'))
,p_lov_display_null=>'YES'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261025210056Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7565371227143222549)
,p_name=>'P5_UBICACION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7565369850314222546)
,p_item_source_plug_id=>wwv_flow_imp.id(7565369850314222546)
,p_prompt=>'Ubicacion'
,p_source=>'UBICACION'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CONCAT(',
'           CONCAT(ubicacion, '' - ''),',
'           localidad',
'       ) AS mostrar,',
'       ubicacion AS valor',
'FROM ubicaciones',
'ORDER BY localidad, ubicacion'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024222333Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1884073431119226520)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear Parada'
,p_static_id=>'crear-parada'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'INSERT INTO PARADAS (',
'    id_parada,',
'    id_viaje,',
'    ubicacion',
')',
'VALUES (',
'    SEQ_PARADAS.NEXTVAL,',
'    :P5_ID_VIAJE,',
'    :P5_UBICACION',
');'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7565374195716222552)
,p_internal_uid=>1884073431119226520
,p_created_on=>wwv_flow_imp.dz('20261024222423Z')
,p_updated_on=>wwv_flow_imp.dz('20261024222423Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7565374961207222553)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(7565369850314222546)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Agregar Parada'
,p_static_id=>'initialize-form-agregar-parada'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>7565374961207222553
,p_created_on=>wwv_flow_imp.dz('20261024221140Z')
,p_updated_on=>wwv_flow_imp.dz('20261024221140Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>unistr('Inicio Rese\00F1as')
,p_alias=>unistr('INICIO-RESE\00D1AS')
,p_step_title=>unistr('Inicio Rese\00F1as')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com'';',
'',
'function probarConexion() {',
'    fetch(`${API_BASE}/ping-mongo`)',
'        .then(res => res.json())',
'        .then(data => {',
'            document.getElementById(''resultado-conexion'').innerHTML =',
'                `<p>Mongo: <b>${data.mongo}</b> | Base: <b>${data.base}</b></p>',
unistr('                 <p>Colecciones: ${data.colecciones.length ? data.colecciones.join('', '') : ''(ninguna todav\00EDa)''}</p>`;'),
'        })',
'        .catch(() => {',
'            document.getElementById(''resultado-conexion'').innerHTML =',
'                ''<p>No se pudo conectar con la API.</p>'';',
'        });',
'}'))
,p_javascript_code_onload=>'probarConexion();'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261129173859Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129180145Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18490242145401935645)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261129173859Z')
,p_updated_on=>wwv_flow_imp.dz('20261129173859Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7868924501648822112)
,p_plug_name=>'New'
,p_static_id=>'new'
,p_title=>unistr('Estado de la conexi\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'<div id="resultado-conexion">Cargando...</div>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129175044Z')
,p_updated_on=>wwv_flow_imp.dz('20261129175044Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00007
begin
wwv_flow_imp_page.create_page(
 p_id=>7
,p_name=>'RFC1 Top conductores'
,p_alias=>'RFC1-TOP-CONDUCTORES'
,p_step_title=>'RFC1 Top conductores'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com''; // URL de la API en Render',
'',
'function consultar() {',
'  const desde = document.getElementById(''desde'').value;',
'  const hasta = document.getElementById(''hasta'').value;',
'  const zona = document.getElementById(''zona'').value;',
'  fetch(`${API_BASE}/consultas/top-conductores?desde=${desde}&hasta=${hasta}&zona=${zona}`)',
'    .then(res => res.json())',
'    .then(data => {',
'      const container = document.getElementById(''resultado'');',
'      if (data.length === 0) {',
'        container.innerHTML = ''<p>No hay datos para los filtros seleccionados.</p>'';',
'        return;',
'      }',
'      container.innerHTML = `',
'        <table style="width:100%; border-collapse:collapse;">',
'          <tr style="background:#f0f0f0;">',
'            <th style="padding:8px; text-align:left;">#</th>',
'            <th style="padding:8px; text-align:left;">Conductor</th>',
'            <th style="padding:8px; text-align:left;">Zona</th>',
unistr('            <th style="padding:8px; text-align:left;">Calificaci\00F3n promedio</th>'),
unistr('            <th style="padding:8px; text-align:left;">Total rese\00F1as</th>'),
'            <th style="padding:8px; text-align:left;">Viajes completados</th>',
'          </tr>',
'          ${data.map((c, i) => `',
'            <tr style="border-bottom:1px solid #ddd;">',
'              <td style="padding:8px;">${i + 1}</td>',
'              <td style="padding:8px;">${c.nombre}</td>',
'              <td style="padding:8px;">${c.zona_tarifaria}</td>',
unistr('              <td style="padding:8px;">\2605 ${c.promedio}</td>'),
'              <td style="padding:8px;">${c.total_resenas}</td>',
'              <td style="padding:8px;">${c.viajes_completados}</td>',
'            </tr>`).join('''')}',
'        </table>`;',
'    })',
'    .catch(() => {',
'      document.getElementById(''resultado'').innerHTML = ''<p style="color:red;">Error cargando la consulta.</p>'';',
'    });',
'}'))
,p_javascript_code_onload=>'consultar();'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261130001413Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130001828Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18619431819257307034)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130001413Z')
,p_updated_on=>wwv_flow_imp.dz('20261130001413Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15589545673550263624)
,p_plug_name=>'New'
,p_static_id=>'new'
,p_title=>'RFC1 Top conductores'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<label>Desde</label> <input id="desde" type="date" value="2026-01-01">',
'<label>Hasta</label> <input id="hasta" type="date" value="2026-12-31">',
'<label>Zona tarifaria</label>',
'<select id="zona">',
'  <option value="">Todas</option>',
'  <option>Zona Norte</option>',
'  <option>Zona Centro</option>',
'  <option>Zona Occidente</option>',
'  <option>Zona Sur</option>',
'</select>',
'<button type="button" class="t-Button t-Button--hot" onclick="consultar()">Consultar</button>',
'<div id="resultado" style="margin-top:12px"></div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130001828Z')
,p_updated_on=>wwv_flow_imp.dz('20261130001828Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00008
begin
wwv_flow_imp_page.create_page(
 p_id=>8
,p_name=>'Buscar viajes'
,p_alias=>'BUSCAR-VIAJES'
,p_step_title=>'Buscar viajes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261025035153Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025201651Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7616715945581647163)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025035154Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035154Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7616717168651647449)
,p_plug_name=>'Buscar viajes'
,p_static_id=>'buscar-viajes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    v.id_viaje,',
'    CONCAT(CONCAT(e.nombre, '' ''), e.apellidos) AS conductor,',
'    CONCAT(CONCAT(ve.marca, '' ''), ve.modelo) AS vehiculo,',
'    v.punto_origen,',
'    p.ubicacion AS punto_recogida,',
'    u.localidad,',
'    TO_CHAR(v.fecha_hora_salida, ''MM/DD/YYYY HH24:MI'') AS fecha_salida,',
'    v.cupos_disponibles,',
'    v.tarifa,',
'    v.ruta_general',
'FROM viajes v',
'JOIN vehiculos ve',
'    ON ve.placa = v.placa',
'JOIN estudiantes e',
'    ON e.documento_identidad = ve.documento_identidad',
'JOIN paradas p',
'    ON p.id_viaje = v.id_viaje',
'JOIN ubicaciones u',
'    ON u.ubicacion = p.ubicacion',
'WHERE v.estado = ''Programado''',
'  AND v.cupos_disponibles > 0',
'  AND v.fecha_hora_salida > SYSDATE',
'ORDER BY v.fecha_hora_salida;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025201651Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(7616717238375647449)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>7616717238375647449
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050902Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7616718845978647455)
,p_db_column_name=>'CONDUCTOR'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Conductor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035156Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7616721284463647463)
,p_db_column_name=>'CUPOS_DISPONIBLES'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Cupos Disponibles'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035156Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7616720892424647462)
,p_db_column_name=>'FECHA_SALIDA'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Fecha Salida'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035156Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7616718420107647453)
,p_db_column_name=>'ID_VIAJE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id Viaje'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035156Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7616720493241647460)
,p_db_column_name=>'LOCALIDAD'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Localidad'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035156Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7616719620558647457)
,p_db_column_name=>'PUNTO_ORIGEN'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Punto Origen'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035156Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7616720037062647459)
,p_db_column_name=>'PUNTO_RECOGIDA'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Punto Recogida'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035156Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7616722379646647467)
,p_db_column_name=>'RUTA_GENERAL'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Ruta General'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035156Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7616721616230647464)
,p_db_column_name=>'TARIFA'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Tarifa'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035156Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7616719215340647456)
,p_db_column_name=>'VEHICULO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Vehiculo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025035156Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035156Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(7625418803515110045)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_VIAJE:CONDUCTOR:VEHICULO:PUNTO_ORIGEN:PUNTO_RECOGIDA:LOCALIDAD:FECHA_SALIDA:CUPOS_DISPONIBLES:TARIFA:RUTA_GENERAL'
,p_created_on=>wwv_flow_imp.dz('20261025050902Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050902Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00009
begin
wwv_flow_imp_page.create_page(
 p_id=>9
,p_name=>unistr('RFC2 Evoluci\00F3n conductor')
,p_alias=>unistr('RFC2-EVOLUCI\00D3N-CONDUCTOR')
,p_step_title=>unistr('RFC2 Evoluci\00F3n conductor')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com''; // URL de la API en Render',
'',
'const MESES = [''Ene'', ''Feb'', ''Mar'', ''Abr'', ''May'', ''Jun'', ''Jul'', ''Ago'', ''Sep'', ''Oct'', ''Nov'', ''Dic''];',
'',
'function consultar() {',
'  const conductor = document.getElementById(''conductor'').value;',
'  const anio = document.getElementById(''anio'').value;',
'  fetch(`${API_BASE}/consultas/evolucion/${conductor}?anio=${anio}`)',
'    .then(res => res.json())',
'    .then(data => {',
'      const container = document.getElementById(''resultado'');',
'      const tendencia = document.getElementById(''tendencia'');',
'      if (data.length === 0) {',
'        tendencia.textContent = '''';',
unistr('        container.innerHTML = ''<p>Este conductor no tiene rese\00F1as en ese a\00F1o.</p>'';'),
'        return;',
'      }',
unistr('      // Tendencia: compara el primer y el \00FAltimo mes con datos'),
'      const diferencia = data[data.length - 1].promedio - data[0].promedio;',
unistr('      if (diferencia > 0) tendencia.textContent = `Tendencia positiva \D83D\DCC8 (+${diferencia.toFixed(2)})`;'),
unistr('      else if (diferencia < 0) tendencia.textContent = `Tendencia negativa \D83D\DCC9 (${diferencia.toFixed(2)})`;'),
'      else tendencia.textContent = ''Tendencia estable'';',
unistr('      // Una barra por mes (el ancho depende del promedio, m\00E1ximo 5)'),
'      container.innerHTML = data.map(m => `',
'        <div style="display:flex; align-items:center; margin-bottom:6px;">',
'          <span style="width:50px;">${MESES[m.mes - 1]}</span>',
'          <div style="background:#0572ce; height:20px; width:${m.promedio * 14}%;"></div>',
unistr('          <span style="margin-left:8px;">\2605 ${m.promedio} (${m.total_resenas} rese\00F1as)</span>'),
'        </div>`).join('''');',
'    })',
'    .catch(() => {',
'      document.getElementById(''resultado'').innerHTML = ''<p style="color:red;">Error cargando la consulta.</p>'';',
'    });',
'}'))
,p_javascript_code_onload=>'consultar();'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261130002149Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130002239Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18620231733616658296)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130002150Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002150Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15589545724321263625)
,p_plug_name=>'New'
,p_static_id=>'new'
,p_title=>unistr('RFC2 Evoluci\00F3n conductor')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<label>Id del conductor</label> <input id="conductor" type="number" value="7">',
unistr('<label>A\00F1o</label> <input id="anio" type="number" value="2025">'),
'<button type="button" class="t-Button t-Button--hot" onclick="consultar()">Consultar</button>',
'<div id="tendencia" style="margin-top:12px; font-weight:bold;"></div>',
'<div id="resultado" style="margin-top:12px"></div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130002239Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002239Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'RFC3 Comparativo universidad'
,p_alias=>'RFC3-COMPARATIVO-UNIVERSIDAD'
,p_step_title=>'RFC3 Comparativo universidad'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com''; // URL de la API en Render',
'',
'function consultar() {',
'  const universidad = document.getElementById(''universidad'').value;',
'  fetch(`${API_BASE}/consultas/universidad?universidad=${universidad}`)',
'    .then(res => res.json())',
'    .then(data => {',
'      const container = document.getElementById(''resultado'');',
'      if (data.length === 0) {',
'        container.innerHTML = ''<p>Esta universidad no tiene conductores activos.</p>'';',
'        return;',
'      }',
'      container.innerHTML = `',
'        <table style="width:100%; border-collapse:collapse;">',
'          <tr style="background:#f0f0f0;">',
'            <th style="padding:8px; text-align:left;">Conductor</th>',
'            <th style="padding:8px; text-align:left;">Zona</th>',
unistr('            <th style="padding:8px; text-align:left;">Calificaci\00F3n promedio</th>'),
unistr('            <th style="padding:8px; text-align:left;">Total rese\00F1as</th>'),
'            <th style="padding:8px; text-align:left;">% con respuesta</th>',
'            <th style="padding:8px; text-align:left;">Promedio de la zona</th>',
'            <th style="padding:8px; text-align:left;">Frente al promedio zonal</th>',
'          </tr>',
'          ${data.map(c => `',
'            <tr style="border-bottom:1px solid #ddd; ${c.debajo_promedio_zonal ? ''background:#fdecea;'' : ''''}">',
'              <td style="padding:8px;">${c.nombre}</td>',
'              <td style="padding:8px;">${c.zona_tarifaria}</td>',
unistr('              <td style="padding:8px;">\2605 ${c.promedio}</td>'),
'              <td style="padding:8px;">${c.total_resenas}</td>',
'              <td style="padding:8px;">${c.porcentaje_con_respuesta} %</td>',
unistr('              <td style="padding:8px;">\2605 ${c.promedio_zonal}</td>'),
unistr('              <td style="padding:8px;">${c.debajo_promedio_zonal ? ''\26A0\FE0F Por debajo'' : ''\2705 Igual o por encima''}</td>'),
'            </tr>`).join('''')}',
'        </table>`;',
'    })',
'    .catch(() => {',
'      document.getElementById(''resultado'').innerHTML = ''<p style="color:red;">Error cargando la consulta.</p>'';',
'    });',
'}'))
,p_javascript_code_onload=>'consultar();'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261130002737Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130003027Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18621507122213387412)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130002737Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002737Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15589545893567263626)
,p_plug_name=>'New'
,p_static_id=>'new'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<label>Universidad</label>',
'<select id="universidad">',
'  <option>Universidad de los Andes</option>',
'  <option>Pontificia Universidad Javeriana</option>',
'  <option>Universidad del Rosario</option>',
'  <option>Universidad Nacional</option>',
'</select>',
'<button type="button" class="t-Button t-Button--hot" onclick="consultar()">Consultar</button>',
'<div id="resultado" style="margin-top:12px"></div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130002817Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002818Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Solicitar cupo'
,p_alias=>'SOLICITAR-CUPO'
,p_step_title=>'Solicitar cupo'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749973634776019977)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025035450Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025215236Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7619004056933281464)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025035450Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035450Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7619004996642281632)
,p_plug_name=>'Solicitar cupo'
,p_static_id=>'solicitar-cupo'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'SOLICITUDES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035451Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7619009039251281642)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035451Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7619010336466281644)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P11_ID_SOLICITUD'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035451Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7619009548852281643)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P11_ID_SOLICITUD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035451Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7619009950581281643)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P11_ID_SOLICITUD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035451Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7619010745461281644)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035451Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7619005685064281634)
,p_name=>'P11_DOCUMENTO_IDENTIDAD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_item_source_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT u.documento_identidad',
'FROM usuarios_app u',
'WHERE UPPER(u.usuario) = UPPER(:APP_USER)'))
,p_item_default_type=>'SQL_QUERY'
,p_source=>'DOCUMENTO_IDENTIDAD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025214112Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7619007108531281641)
,p_name=>'P11_ESTADO_SOLICITUD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_item_source_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_source=>'ESTADO_SOLICITUD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041026Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7619006787206281640)
,p_name=>'P11_FECHA_HORA_SOLICITUD'
,p_source_data_type=>'DATE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_item_source_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_source=>'FECHA_HORA_SOLICITUD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041026Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7619006085534281639)
,p_name=>'P11_ID_PARADA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_item_source_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_prompt=>'Id Parada'
,p_source=>'ID_PARADA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CONCAT(',
'           CONCAT(',
'               CONCAT(TO_CHAR(v.id_viaje), '' - ''),',
'               p.ubicacion',
'           ),',
'           CONCAT(',
'               '' - '',',
'               TO_CHAR(v.fecha_hora_salida, ''MM/DD/YYYY HH24:MI'')',
'           )',
'       ) AS mostrar,',
'       p.id_parada AS valor',
'FROM paradas p',
'JOIN viajes v',
'  ON v.id_viaje = p.id_viaje',
'WHERE v.estado = ''Programado''',
'  AND v.cupos_disponibles > 0',
'  AND v.fecha_hora_salida >= SYSDATE + (2/24)',
'  AND NOT EXISTS (',
'      SELECT 1',
'      FROM solicitudes s',
'      WHERE s.id_parada = p.id_parada',
'        AND s.documento_identidad = (',
'            SELECT u.documento_identidad',
'            FROM usuarios_app u',
'            WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
'        )',
'        AND s.estado_solicitud IN (''Pendiente'', ''Aceptada'')',
'  )',
'ORDER BY v.fecha_hora_salida'))
,p_lov_display_null=>'YES'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025214112Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7619005203405281633)
,p_name=>'P11_ID_SOLICITUD'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_item_source_plug_id=>wwv_flow_imp.id(7619004996642281632)
,p_source=>'ID_SOLICITUD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035451Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1884073538854226521)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear Solicitud'
,p_static_id=>'crear-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'INSERT INTO SOLICITUDES (',
'    id_solicitud,',
'    documento_identidad,',
'    id_parada,',
'    fecha_hora_solicitud,',
'    estado_solicitud',
')',
'VALUES (',
'    SEQ_SOLICITUDES.NEXTVAL,',
'    (',
'        SELECT u.documento_identidad',
'        FROM USUARIOS_APP u',
'        WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
'    ),',
'    :P11_ID_PARADA,',
'    SYSDATE,',
'    ''Pendiente''',
');'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7619010336466281644)
,p_process_success_message=>'Solicitud creada correctamente'
,p_internal_uid=>1884073538854226521
,p_created_on=>wwv_flow_imp.dz('20261025041026Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215236Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7619011131881281645)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(7619004996642281632)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Solicitar cupo'
,p_static_id=>'initialize-form-solicitar-cupo'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>7619011131881281645
,p_created_on=>wwv_flow_imp.dz('20261025035451Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035451Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00012
begin
wwv_flow_imp_page.create_page(
 p_id=>12
,p_name=>'Gestion de solicitudes'
,p_alias=>'GESTION-DE-SOLICITUDES'
,p_step_title=>'Gestion de solicitudes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749709131249015224)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025041207Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025211342Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7617584004667768529)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025041207Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041207Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1884073862776226524)
,p_plug_name=>'Solicitudes pendientes'
,p_static_id=>'solicitudes-pendientes'
,p_title=>'Solicitudes pendientes'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025041717Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041718Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1884074050917226526)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(1884073862776226524)
,p_button_name=>'Aceptar'
,p_static_id=>'aceptar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Aceptar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025042113Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042144Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1884074184062226527)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(1884073862776226524)
,p_button_name=>'Rechazar'
,p_static_id=>'rechazar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Rechazar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025042144Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042144Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1884073986790226525)
,p_name=>'P12_ID_SOLICITUD'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1884073862776226524)
,p_prompt=>'Solicitud pendiente'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT s.id_solicitud || '' - '' || e.nombre || '' '' || e.apellidos || '' - '' || p.ubicacion AS solicitud,',
'       s.id_solicitud',
'FROM SOLICITUDES s',
'INNER JOIN ESTUDIANTES e ON e.documento_identidad = s.documento_identidad',
'INNER JOIN PARADAS p ON p.id_parada = s.id_parada',
'INNER JOIN VIAJES v ON v.id_viaje = p.id_viaje',
'INNER JOIN VEHICULOS ve ON ve.placa = v.placa',
'WHERE s.estado_solicitud = ''Pendiente''',
'  AND ve.documento_identidad = (SELECT u.documento_identidad',
'                                FROM USUARIOS_APP u',
'                                WHERE UPPER(u.usuario) = UPPER(:APP_USER))',
'ORDER BY s.fecha_hora_solicitud'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025042043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025203909Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1884074291223226528)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Aceptar solicitud'
,p_static_id=>'aceptar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE solicitudes s',
'SET estado_solicitud = ''Aceptada''',
'WHERE s.id_solicitud = :P12_ID_SOLICITUD',
'  AND s.estado_solicitud = ''Pendiente''',
'  AND EXISTS (',
'      SELECT 1',
'      FROM paradas p',
'      JOIN viajes v',
'        ON v.id_viaje = p.id_viaje',
'      JOIN vehiculos ve',
'        ON ve.placa = v.placa',
'      WHERE p.id_parada = s.id_parada',
'        AND v.cupos_disponibles > 0',
'        AND ve.documento_identidad = (',
'            SELECT u.documento_identidad',
'            FROM usuarios_app u',
'            WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
'        )',
'  );',
'',
'UPDATE viajes v',
'SET cupos_disponibles = v.cupos_disponibles - 1',
'WHERE v.id_viaje = (',
'    SELECT p.id_viaje',
'    FROM paradas p',
'    JOIN solicitudes s',
'      ON s.id_parada = p.id_parada',
'    WHERE s.id_solicitud = :P12_ID_SOLICITUD',
'      AND s.estado_solicitud = ''Aceptada''',
')',
'  AND v.cupos_disponibles > 0',
'  AND EXISTS (',
'      SELECT 1',
'      FROM vehiculos ve',
'      WHERE ve.placa = v.placa',
'        AND ve.documento_identidad = (',
'            SELECT u.documento_identidad',
'            FROM usuarios_app u',
'            WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
'        )',
'  );'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1884074050917226526)
,p_process_success_message=>'Solicitud aprobada'
,p_internal_uid=>1884074291223226528
,p_created_on=>wwv_flow_imp.dz('20261025042635Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211342Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1884074314561226529)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Rechazar'
,p_static_id=>'rechazar'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE solicitudes s',
'SET estado_solicitud = ''Rechazada''',
'WHERE s.id_solicitud = :P12_ID_SOLICITUD',
'  AND s.estado_solicitud = ''Pendiente''',
'  AND EXISTS (',
'      SELECT 1',
'      FROM paradas p',
'      JOIN viajes v',
'        ON v.id_viaje = p.id_viaje',
'      JOIN vehiculos ve',
'        ON ve.placa = v.placa',
'      WHERE p.id_parada = s.id_parada',
'        AND ve.documento_identidad = (',
'            SELECT u.documento_identidad',
'            FROM usuarios_app u',
'            WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
'        )',
'  );'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1884074184062226527)
,p_process_success_message=>'Solicitud rechazada '
,p_internal_uid=>1884074314561226529
,p_created_on=>wwv_flow_imp.dz('20261025042716Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211342Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00013
begin
wwv_flow_imp_page.create_page(
 p_id=>13
,p_name=>'Gestionar viaje'
,p_alias=>'GESTIONAR-VIAJE'
,p_step_title=>'Gestionar viaje'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749709131249015224)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025043151Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025201150Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7622241211782886923)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025043151Z')
,p_updated_on=>wwv_flow_imp.dz('20261025043151Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1884074419608226530)
,p_plug_name=>'Cambiar estado viaje'
,p_static_id=>'cambiar-estado-viaje'
,p_title=>'Cambiar estado viaje'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025043643Z')
,p_updated_on=>wwv_flow_imp.dz('20261025043643Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1884074858783226534)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(1884074419608226530)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancelar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025044349Z')
,p_updated_on=>wwv_flow_imp.dz('20261025044349Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1884074711138226533)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(1884074419608226530)
,p_button_name=>'COMPLETAR'
,p_static_id=>'completar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Completar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025044349Z')
,p_updated_on=>wwv_flow_imp.dz('20261025044349Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1884074655683226532)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(1884074419608226530)
,p_button_name=>'INICIAR'
,p_static_id=>'iniciar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Iniciar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025044349Z')
,p_updated_on=>wwv_flow_imp.dz('20261025044349Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1884074573307226531)
,p_name=>'P13_ID_VIAJE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1884074419608226530)
,p_prompt=>'Viajes'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT v.id_viaje || '' - '' ||',
'       v.punto_origen || '' - '' ||',
'       v.estado || '' - '' ||',
'       TO_CHAR(v.fecha_hora_salida, ''MM/DD/YYYY HH24:MI'') AS viaje,',
'       v.id_viaje',
'FROM viajes v',
'JOIN vehiculos ve',
'  ON ve.placa = v.placa',
'WHERE v.estado IN (''Programado'', ''En_curso'')',
'  AND ve.documento_identidad = (',
'      SELECT u.documento_identidad',
'      FROM usuarios_app u',
'      WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
'  )',
'ORDER BY v.fecha_hora_salida;'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025043643Z')
,p_updated_on=>wwv_flow_imp.dz('20261025201150Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(1884075203908226538)
,p_validation_name=>unistr('Anticipaci\00F3n cancelar')
,p_static_id=>unistr('anticipaci\00F3n-cancelar')
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'FROM viajes',
'WHERE id_viaje = :P13_ID_VIAJE',
'AND estado IN (''Programado'', ''En_curso'')',
'AND fecha_hora_salida >= SYSDATE + (2 / 24)'))
,p_validation_type=>'EXISTS'
,p_error_message=>unistr('El viaje solo se puede cancelar m\00EDnimo dos horas antes')
,p_when_button_pressed=>wwv_flow_imp.id(1884074858783226534)
,p_associated_item=>wwv_flow_imp.id(1884074573307226531)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261025044659Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045700Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7628146083919278849)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cancelar solicitudes de viaje'
,p_static_id=>'cancelar-solicitudes-de-viaje'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE solicitudes',
'SET estado_solicitud = ''Cancelada''',
'WHERE id_parada IN (',
'    SELECT p.id_parada',
'    FROM paradas p',
'    JOIN viajes v',
'      ON v.id_viaje = p.id_viaje',
'    WHERE v.id_viaje = :P13_ID_VIAJE',
'      AND v.estado IN (''Programado'', ''En_curso'')',
'      AND v.fecha_hora_salida >= SYSDATE + (2/24)',
')',
'AND estado_solicitud IN (''Pendiente'', ''Aceptada'');'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1884074858783226534)
,p_internal_uid=>7628146083919278849
,p_created_on=>wwv_flow_imp.dz('20261025194528Z')
,p_updated_on=>wwv_flow_imp.dz('20261025194528Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1884075355533226539)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cancelar viaje'
,p_static_id=>'cancelar-viaje'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE viajes',
'SET estado = ''Cancelado''',
'WHERE id_viaje = :P13_ID_VIAJE',
'  AND estado IN (''Programado'', ''En_curso'')',
'  AND fecha_hora_salida >= SYSDATE + (2/24);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1884074858783226534)
,p_process_success_message=>'Viaje cancelado correctamente'
,p_internal_uid=>1884075355533226539
,p_created_on=>wwv_flow_imp.dz('20261025044850Z')
,p_updated_on=>wwv_flow_imp.dz('20261025194528Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1884075065030226536)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Completar viaje'
,p_static_id=>'completar-viaje'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE viajes',
'SET estado = ''Completado''',
'WHERE id_viaje = :P13_ID_VIAJE',
'AND estado = ''En_curso'';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1884074711138226533)
,p_process_success_message=>'Viaje completado correctamente'
,p_internal_uid=>1884075065030226536
,p_created_on=>wwv_flow_imp.dz('20261025044659Z')
,p_updated_on=>wwv_flow_imp.dz('20261025044659Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1884074922495226535)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'INICIAR VIAJE'
,p_static_id=>'iniciar-viaje'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE viajes',
'SET estado = ''En_curso''',
'WHERE id_viaje = :P13_ID_VIAJE',
'AND estado = ''Programado'';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1884074655683226532)
,p_process_success_message=>'Viaje iniciado correctamente'
,p_internal_uid=>1884074922495226535
,p_created_on=>wwv_flow_imp.dz('20261025044349Z')
,p_updated_on=>wwv_flow_imp.dz('20261025044349Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00014
begin
wwv_flow_imp_page.create_page(
 p_id=>14
,p_name=>'Cancelar solicitud'
,p_alias=>'CANCELAR-SOLICITUD'
,p_step_title=>'Cancelar solicitud'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749973634776019977)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025050011Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025215852Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7621506563340673640)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025050012Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050012Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1884075407037226540)
,p_plug_name=>'Cancelar solicitud aceptada'
,p_static_id=>'cancelar-solicitud-aceptada'
,p_title=>'Cancelar solicitud aceptada'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025050352Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050352Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1884075670707226542)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(1884075407037226540)
,p_button_name=>'Cancela_solicitud'
,p_static_id=>'cancela-solicitud'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancela Solicitud'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025050352Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050352Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1884075546659226541)
,p_name=>'P14_ID_SOLICITUD'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1884075407037226540)
,p_prompt=>'Solicitud'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CONCAT(',
'           CONCAT(',
'               CONCAT(TO_CHAR(s.id_solicitud), '' - ''),',
'               CONCAT(e.nombre, '' - '')',
'           ),',
'           CONCAT(',
'               v.punto_origen,',
'               CONCAT(',
'                   '' - '',',
'                   TO_CHAR(v.fecha_hora_salida, ''MM/DD/YYYY HH24:MI'')',
'               )',
'           )',
'       ) AS mostrar,',
'       s.id_solicitud AS valor',
'FROM solicitudes s',
'JOIN estudiantes e',
'  ON e.documento_identidad = s.documento_identidad',
'JOIN paradas p',
'  ON p.id_parada = s.id_parada',
'JOIN viajes v',
'  ON v.id_viaje = p.id_viaje',
'WHERE s.estado_solicitud = ''Aceptada''',
'  AND s.documento_identidad = (',
'      SELECT u.documento_identidad',
'      FROM usuarios_app u',
'      WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
'  )',
'  AND v.fecha_hora_salida >= SYSDATE + (2/24)',
'ORDER BY v.fecha_hora_salida;'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025050352Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215655Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1884075707977226543)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cancelar solicitud aceptada'
,p_static_id=>'cancelar-solicitud-aceptada'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE viajes v',
'SET v.cupos_disponibles = v.cupos_disponibles + 1',
'WHERE v.id_viaje = (',
'    SELECT p.id_viaje',
'    FROM paradas p',
'    JOIN solicitudes s',
'      ON s.id_parada = p.id_parada',
'    WHERE s.id_solicitud = :P14_ID_SOLICITUD',
'      AND s.estado_solicitud = ''Aceptada''',
'      AND s.documento_identidad = (',
'          SELECT u.documento_identidad',
'          FROM usuarios_app u',
'          WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
'      )',
')',
'AND v.cupos_disponibles < v.cupos_ofrecidos',
'AND v.fecha_hora_salida >= SYSDATE + (2/24);',
'',
'UPDATE solicitudes s',
'SET s.estado_solicitud = ''Cancelada''',
'WHERE s.id_solicitud = :P14_ID_SOLICITUD',
'  AND s.estado_solicitud = ''Aceptada''',
'  AND s.documento_identidad = (',
'      SELECT u.documento_identidad',
'      FROM usuarios_app u',
'      WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
'  )',
'  AND EXISTS (',
'      SELECT 1',
'      FROM paradas p',
'      JOIN viajes v',
'        ON v.id_viaje = p.id_viaje',
'      WHERE p.id_parada = s.id_parada',
'        AND v.fecha_hora_salida >= SYSDATE + (2/24)',
'  );'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1884075670707226542)
,p_process_success_message=>'Solicitud cancelada correctamente y se devuelve cupo al viaje'
,p_internal_uid=>1884075707977226543
,p_created_on=>wwv_flow_imp.dz('20261025050516Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215852Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00015
begin
wwv_flow_imp_page.create_page(
 p_id=>15
,p_name=>'Historial de viajes'
,p_alias=>'HISTORIAL-DE-VIAJES'
,p_step_title=>'Historial de viajes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749973634776019977)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261025050836Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261026023426Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7625339168876107455)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025050837Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050837Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7625350019369107756)
,p_plug_name=>'Historial de viajes'
,p_static_id=>'historial-de-viajes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    v.id_viaje,',
'    CONCAT(CONCAT(e.nombre, '' ''), e.apellidos) AS conductor,',
'    v.placa,',
'    v.punto_origen,',
'    v.ruta_general,',
'    TO_CHAR(v.fecha_hora_salida, ''MM/DD/YYYY HH24:MI'') AS fecha_salida,',
'    v.estado,',
'    v.cupos_ofrecidos,',
'    v.cupos_disponibles,',
'    s.estado_solicitud',
'FROM solicitudes s',
'JOIN paradas p',
'  ON p.id_parada = s.id_parada',
'JOIN viajes v',
'  ON v.id_viaje = p.id_viaje',
'JOIN vehiculos ve',
'  ON ve.placa = v.placa',
'JOIN estudiantes e',
'  ON e.documento_identidad = ve.documento_identidad',
'WHERE s.documento_identidad = (',
'    SELECT u.documento_identidad',
'    FROM usuarios_app u',
'    WHERE UPPER(u.usuario) = UPPER(:APP_USER)',
')',
'  AND s.estado_solicitud = ''Aceptada''',
'  AND v.estado = ''Completado''',
'ORDER BY v.fecha_hora_salida DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261026023426Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(7625350167443107756)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>7625350167443107756
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261026023426Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625351787327107762)
,p_db_column_name=>'CONDUCTOR'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Conductor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050839Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625354913496107771)
,p_db_column_name=>'CUPOS_DISPONIBLES'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Cupos Disponibles'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050839Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625354570461107770)
,p_db_column_name=>'CUPOS_OFRECIDOS'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Cupos Ofrecidos'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050839Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625354118610107768)
,p_db_column_name=>'ESTADO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050839Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7868923435850822101)
,p_db_column_name=>'ESTADO_SOLICITUD'
,p_display_order=>20
,p_column_identifier=>'L'
,p_column_label=>'Estado Solicitud'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261026023426Z')
,p_updated_on=>wwv_flow_imp.dz('20261026023426Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625353321359107766)
,p_db_column_name=>'FECHA_SALIDA'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Fecha Salida'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050839Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625351397090107760)
,p_db_column_name=>'ID_VIAJE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id Viaje'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050839Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625352119379107763)
,p_db_column_name=>'PLACA'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Placa'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050839Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625352575393107764)
,p_db_column_name=>'PUNTO_ORIGEN'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Punto Origen'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050839Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625352958349107765)
,p_db_column_name=>'RUTA_GENERAL'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Ruta General'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025050839Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050839Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(7625404646317108849)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_VIAJE:CONDUCTOR:PLACA:PUNTO_ORIGEN:RUTA_GENERAL:FECHA_SALIDA:ESTADO:CUPOS_OFRECIDOS:CUPOS_DISPONIBLES'
,p_created_on=>wwv_flow_imp.dz('20261025050850Z')
,p_updated_on=>wwv_flow_imp.dz('20261026023426Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00016
begin
wwv_flow_imp_page.create_page(
 p_id=>16
,p_name=>'RFA1 Tablero conductor'
,p_alias=>'RFA1-TABLERO-CONDUCTOR'
,p_step_title=>'RFA1 Tablero conductor'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com''; // URL de la API en Render',
'',
'function tarjeta(titulo, valor) {',
'  return `<div style="flex:1; min-width:160px; border:1px solid #ddd; border-radius:8px; padding:12px; text-align:center;">',
'            <div style="color:#888;">${titulo}</div>',
'            <div style="font-size:2em; font-weight:bold;">${valor}</div>',
'          </div>`;',
'}',
'',
'function consultar() {',
'  const conductor = document.getElementById(''conductor'').value;',
'  const desde = document.getElementById(''desde'').value;',
'  const hasta = document.getElementById(''hasta'').value;',
'  fetch(`${API_BASE}/analitica/conductor/${conductor}?desde=${desde}&hasta=${hasta}`)',
'    .then(res => res.json())',
'    .then(d => {',
'      document.getElementById(''indicadores'').innerHTML =',
unistr('        tarjeta(''Calificaci\00F3n promedio'', `\2605 ${d.calificacion_promedio}`) +'),
unistr('        tarjeta(''Total rese\00F1as recibidas'', d.total_resenas) +'),
'        tarjeta(''% respondidas'', `${d.porcentaje_respondidas} %`) +',
unistr('        tarjeta(''Rese\00F1as eliminadas'', d.resenas_eliminadas);'),
'      const evolucion = document.getElementById(''evolucion'');',
'      if (d.evolucion.length === 0) {',
unistr('        evolucion.innerHTML = ''<p>Sin rese\00F1as en este rango de fechas.</p>'';'),
'        return;',
'      }',
'      evolucion.innerHTML = d.evolucion.map(m => `',
'        <div style="display:flex; align-items:center; margin-bottom:6px;">',
'          <span style="width:80px;">${m.mes}</span>',
'          <div style="background:#0572ce; height:20px; width:${m.promedio * 14}%;"></div>',
unistr('          <span style="margin-left:8px;">\2605 ${m.promedio}</span>'),
'        </div>`).join('''');',
'    })',
'    .catch(() => {',
'      document.getElementById(''indicadores'').innerHTML = ''<p style="color:red;">Error cargando el tablero.</p>'';',
'    });',
'}'))
,p_javascript_code_onload=>'consultar();'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261130003404Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130003503Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18622452789317426183)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130003404Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003404Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15589545955390263627)
,p_plug_name=>'New'
,p_static_id=>'new'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<label>Id del conductor</label> <input id="conductor" type="number" value="5">',
'<label>Desde</label> <input id="desde" type="date" value="2025-01-01">',
'<label>Hasta</label> <input id="hasta" type="date" value="2026-12-31">',
'<button type="button" class="t-Button t-Button--hot" onclick="consultar()">Actualizar</button>',
'<div id="indicadores" style="display:flex; gap:12px; flex-wrap:wrap; margin:12px 0;"></div>',
unistr('<h3>Evoluci\00F3n de la calificaci\00F3n promedio</h3>'),
'<div id="evolucion"></div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130003442Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003442Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00017
begin
wwv_flow_imp_page.create_page(
 p_id=>17
,p_name=>'Modificar datos pasajero'
,p_alias=>'MODIFICAR-DATOS-PASAJERO'
,p_step_title=>'Modificar datos pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749973634776019977)
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261025050959Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025221546Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7625438357022115680)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025050959Z')
,p_updated_on=>wwv_flow_imp.dz('20261025050959Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7625439110872115849)
,p_plug_name=>'Modificar datos pasajero'
,p_static_id=>'modificar-datos-pasajero'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ESTUDIANTES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7625444399055115855)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7625445676737115856)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P17_DOCUMENTO_IDENTIDAD'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7625444839218115855)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P17_DOCUMENTO_IDENTIDAD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7625445280237115856)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P17_DOCUMENTO_IDENTIDAD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7625446036757115856)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7625440264777115851)
,p_name=>'P17_APELLIDOS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_item_source_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_prompt=>'Apellidos'
,p_source=>'APELLIDOS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>40
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7625441867768115853)
,p_name=>'P17_CELULAR'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_item_source_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_prompt=>'Celular'
,p_source=>'CELULAR'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7625441438294115852)
,p_name=>'P17_CORREO_INSTITUCIONAL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_item_source_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_prompt=>'Correo Institucional'
,p_source=>'CORREO_INSTITUCIONAL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>30
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7625439483284115849)
,p_name=>'P17_DOCUMENTO_IDENTIDAD'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_item_source_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_source=>'DOCUMENTO_IDENTIDAD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7625439835396115850)
,p_name=>'P17_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_item_source_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7625441090635115851)
,p_name=>'P17_PROGRAMA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_item_source_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_prompt=>'Programa'
,p_source=>'PROGRAMA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>40
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7625440693547115851)
,p_name=>'P17_UNIVERSIDAD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_item_source_plug_id=>wwv_flow_imp.id(7625439110872115849)
,p_prompt=>'Universidad'
,p_source=>'UNIVERSIDAD'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>25
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7628146165769278850)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar pasajero autenticado'
,p_static_id=>'cargar-pasajero-autenticado'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT u.documento_identidad',
'INTO :P17_DOCUMENTO_IDENTIDAD',
'FROM usuarios_app u',
'WHERE UPPER(u.usuario) = UPPER(:APP_USER);'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>7628146165769278850
,p_created_on=>wwv_flow_imp.dz('20261025221546Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221546Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7625446477305115857)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(7625439110872115849)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Modificar datos pasajero'
,p_static_id=>'initialize-form-modificar-datos-pasajero'
,p_internal_uid=>7625446477305115857
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221546Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7625446827724115858)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(7625439110872115849)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Modificar datos pasajero'
,p_static_id=>'process-form-modificar-datos-pasajero'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7625446827724115858
,p_created_on=>wwv_flow_imp.dz('20261025051000Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051000Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00018
begin
wwv_flow_imp_page.create_page(
 p_id=>18
,p_name=>'Seleccionar Pasajero'
,p_alias=>'SELECCIONAR-PASAJERO'
,p_step_title=>'Seleccionar Pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7748077585958389083)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261025051410Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261026002224Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7625640589184140814)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025051410Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051410Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7625644028238141125)
,p_plug_name=>'Seleccionar Pasajero'
,p_static_id=>'seleccionar-pasajero'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    documento_identidad,',
'    CONCAT(CONCAT(nombre, '' ''), apellidos) AS nombre_completo,',
'    universidad,',
'    programa,',
'    correo_institucional,',
'    celular',
'FROM estudiantes;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261025051413Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051613Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(7625644175214141125)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>7625644175214141125
,p_created_on=>wwv_flow_imp.dz('20261025051413Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051613Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625647318463141136)
,p_db_column_name=>'CELULAR'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Celular'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025051413Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051413Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625646934445141135)
,p_db_column_name=>'CORREO_INSTITUCIONAL'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Correo Institucional'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025051413Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051413Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625645378012141129)
,p_db_column_name=>'DOCUMENTO_IDENTIDAD'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Documento Identidad'
,p_column_link=>'f?p=&APP_ID.:17:&SESSION.::&DEBUG.::P17_DOCUMENTO_IDENTIDAD:#DOCUMENTO_IDENTIDAD#'
,p_column_linktext=>'#DOCUMENTO_IDENTIDAD#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025051413Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051610Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625645736396141131)
,p_db_column_name=>'NOMBRE_COMPLETO'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Nombre Completo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025051413Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051413Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625646574164141134)
,p_db_column_name=>'PROGRAMA'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Programa'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025051413Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051413Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7625646182297141132)
,p_db_column_name=>'UNIVERSIDAD'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Universidad'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025051413Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051413Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(7626775672713769795)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'DOCUMENTO_IDENTIDAD:NOMBRE_COMPLETO:UNIVERSIDAD:PROGRAMA:CORREO_INSTITUCIONAL:CELULAR'
,p_created_on=>wwv_flow_imp.dz('20261025051613Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051613Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00019
begin
wwv_flow_imp_page.create_page(
 p_id=>19
,p_name=>'RFA2 Tablero pasajero'
,p_alias=>'RFA2-TABLERO-PASAJERO'
,p_step_title=>'RFA2 Tablero pasajero'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com''; // URL de la API en Render',
'',
'function tarjeta(titulo, valor) {',
'  return `<div style="flex:1; min-width:160px; border:1px solid #ddd; border-radius:8px; padding:12px; text-align:center;">',
'            <div style="color:#888;">${titulo}</div>',
'            <div style="font-size:2em; font-weight:bold;">${valor}</div>',
'          </div>`;',
'}',
'',
'function consultar() {',
'  const pasajero = document.getElementById(''pasajero'').value;',
'  const desde = document.getElementById(''desde'').value;',
'  const hasta = document.getElementById(''hasta'').value;',
'  fetch(`${API_BASE}/analitica/pasajero/${pasajero}?desde=${desde}&hasta=${hasta}`)',
'    .then(res => res.json())',
'    .then(d => {',
'      document.getElementById(''indicadores'').innerHTML =',
unistr('        tarjeta(''Rese\00F1as escritas'', d.total_resenas_escritas) +'),
unistr('        tarjeta(''Promedio que ha otorgado'', `\2605 ${d.promedio_otorgado}`) +'),
unistr('        tarjeta(''Rese\00F1as con respuesta'', d.resenas_con_respuesta) +'),
unistr('        tarjeta(''Promedio recibido de conductores'', `\2605 ${d.promedio_recibido}`);'),
'    })',
'    .catch(() => {',
'      document.getElementById(''indicadores'').innerHTML = ''<p style="color:red;">Error cargando el tablero.</p>'';',
'    });',
'}'))
,p_javascript_code_onload=>'consultar();'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261130003819Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130003919Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18622885861291451616)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130003819Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003819Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15589546061212263628)
,p_plug_name=>'New'
,p_static_id=>'new'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<label>Id del pasajero</label> <input id="pasajero" type="number" value="120">',
'<label>Desde</label> <input id="desde" type="date" value="2025-01-01">',
'<label>Hasta</label> <input id="hasta" type="date" value="2026-12-31">',
'<button type="button" class="t-Button t-Button--hot" onclick="consultar()">Actualizar</button>',
'<div id="indicadores" style="display:flex; gap:12px; flex-wrap:wrap; margin:12px 0;"></div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130003857Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003857Z')
,p_created_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
,p_updated_by=>'G.ANGARITA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00020
begin
wwv_flow_imp_page.create_page(
 p_id=>20
,p_name=>'Demanda por localidad'
,p_alias=>'DEMANDA-POR-LOCALIDAD'
,p_step_title=>'Demanda por localidad'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7748077585958389083)
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261025052703Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025171912Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7627622620877834844)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025052704Z')
,p_updated_on=>wwv_flow_imp.dz('20261025052704Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1884075807774226544)
,p_plug_name=>'Demandas por localidad'
,p_static_id=>'demandas-por-localidad'
,p_title=>'Solicitudes por localidad'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261025054024Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055550Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(1884075994304226545)
,p_region_id=>wwv_flow_imp.id(1884075807774226544)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261025054024Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055550Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(1884076064711226546)
,p_chart_id=>wwv_flow_imp.id(1884075994304226545)
,p_static_id=>'solicitudes'
,p_seq=>10
,p_name=>'Solicitudes'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT l.localidad,',
'       NVL(d.solicitudes, 0) AS solicitudes',
'FROM (',
'    SELECT DISTINCT localidad',
'    FROM UBICACIONES',
') l',
'LEFT JOIN (',
'    SELECT u.localidad,',
'           COUNT(*) AS solicitudes',
'    FROM SOLICITUDES s',
'    INNER JOIN PARADAS p',
'        ON p.id_parada = s.id_parada',
'    INNER JOIN UBICACIONES u',
'        ON u.ubicacion = p.ubicacion',
'    WHERE TRUNC(s.fecha_hora_solicitud)',
'          BETWEEN TO_DATE(:P20_FECHA_INICIAL, ''MM/DD/YYYY'')',
'              AND TO_DATE(:P20_FECHA_FIN, ''MM/DD/YYYY'')',
'    GROUP BY u.localidad',
') d',
'    ON d.localidad = l.localidad',
'ORDER BY solicitudes DESC'))
,p_ajax_items_to_submit=>'P20_FECHA_INICIAL,P20_FECHA_FINAL'
,p_items_value_column_name=>'SOLICITUDES'
,p_items_label_column_name=>'LOCALIDAD'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261025054024Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055550Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(1884076111048226547)
,p_chart_id=>wwv_flow_imp.id(1884075994304226545)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261025054024Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054024Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(1884076201017226548)
,p_chart_id=>wwv_flow_imp.id(1884075994304226545)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261025054024Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054024Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7628141248068278801)
,p_button_sequence=>40
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025054024Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054024Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1884076473341226550)
,p_name=>'P20_FECHA_FIN'
,p_item_sequence=>30
,p_prompt=>'Fecha Fin'
,p_format_mask=>'MM/DD/YYYY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025054024Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055529Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1884076387570226549)
,p_name=>'P20_FECHA_INICIAL'
,p_item_sequence=>20
,p_prompt=>'Fecha Inicial'
,p_format_mask=>'MM/DD/YYYY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025054024Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055529Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00021
begin
wwv_flow_imp_page.create_page(
 p_id=>21
,p_name=>'Ingresos por localidad'
,p_alias=>'INGRESOS-POR-LOCALIDAD'
,p_step_title=>'Ingresos por localidad'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7748077585958389083)
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261025055723Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025171937Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7632401176452016782)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025055723Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055723Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7628142660241278815)
,p_plug_name=>'Ingresos por localidad'
,p_static_id=>'ingresos-por-localidad'
,p_title=>'Ingresos por localidad'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT l.localidad,',
'       NVL(i.ingresos_estimados, 0) AS ingresos_estimados',
'FROM (',
'    SELECT DISTINCT localidad',
'    FROM UBICACIONES',
') l',
'LEFT JOIN (',
'    SELECT u.localidad,',
'           SUM(v.tarifa) AS ingresos_estimados',
'    FROM SOLICITUDES s',
'    INNER JOIN PARADAS p',
'        ON p.id_parada = s.id_parada',
'    INNER JOIN VIAJES v',
'        ON v.id_viaje = p.id_viaje',
'    INNER JOIN UBICACIONES u',
'        ON u.ubicacion = p.ubicacion',
'    WHERE s.estado_solicitud = ''Aceptada''',
'      AND v.estado = ''Completado''',
'      AND TRUNC(v.fecha_hora_salida)',
'          BETWEEN TO_DATE(:P21_FECHA_INICIAL, ''MM/DD/YYYY'')',
'              AND TO_DATE(:P21_FECHA_FIN, ''MM/DD/YYYY'')',
'    GROUP BY u.localidad',
') i',
'    ON i.localidad = l.localidad',
'ORDER BY ingresos_estimados DESC'))
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_ajax_items_to_submit=>'P21_FECHA_INICIAL,P21_FECHA_FIN'
,p_created_on=>wwv_flow_imp.dz('20261025061447Z')
,p_updated_on=>wwv_flow_imp.dz('20261025140258Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(7628142703893278816)
,p_region_id=>wwv_flow_imp.id(7628142660241278815)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261025061447Z')
,p_updated_on=>wwv_flow_imp.dz('20261025140258Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(7628142851256278817)
,p_chart_id=>wwv_flow_imp.id(7628142703893278816)
,p_static_id=>'ingresos'
,p_seq=>10
,p_name=>'Ingresos'
,p_location=>'REGION_SOURCE'
,p_items_value_column_name=>'INGRESOS_ESTIMADOS'
,p_items_label_column_name=>'LOCALIDAD'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261025061447Z')
,p_updated_on=>wwv_flow_imp.dz('20261025140258Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7628142929372278818)
,p_chart_id=>wwv_flow_imp.id(7628142703893278816)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261025061447Z')
,p_updated_on=>wwv_flow_imp.dz('20261025061447Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7628143082268278819)
,p_chart_id=>wwv_flow_imp.id(7628142703893278816)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261025061447Z')
,p_updated_on=>wwv_flow_imp.dz('20261025061447Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7628143314339278822)
,p_button_sequence=>40
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025061447Z')
,p_updated_on=>wwv_flow_imp.dz('20261025061447Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7628143288574278821)
,p_name=>'P21_FECHA_FIN'
,p_item_sequence=>30
,p_prompt=>'Fecha Fin'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025061447Z')
,p_updated_on=>wwv_flow_imp.dz('20261025061546Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7628143114848278820)
,p_name=>'P21_FECHA_INICIAL'
,p_item_sequence=>20
,p_prompt=>'Fecha Inicial'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025061447Z')
,p_updated_on=>wwv_flow_imp.dz('20261025061546Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00022
begin
wwv_flow_imp_page.create_page(
 p_id=>22
,p_name=>'Viajes por conductor y mes'
,p_alias=>'VIAJES-POR-CONDUCTOR-Y-MES'
,p_step_title=>'Viajes por conductor y mes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7748077585958389083)
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261025141238Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025172004Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7715649296566371641)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025141238Z')
,p_updated_on=>wwv_flow_imp.dz('20261025141238Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7628143474465278823)
,p_plug_name=>'Viajes por conductor y mes '
,p_static_id=>'viajes-por-conductor-y-mes'
,p_title=>'Viajes por conductor y mes '
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261025141922Z')
,p_updated_on=>wwv_flow_imp.dz('20261025141923Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(7628143530404278824)
,p_region_id=>wwv_flow_imp.id(7628143474465278823)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261025141922Z')
,p_updated_on=>wwv_flow_imp.dz('20261025141923Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(7628143684144278825)
,p_chart_id=>wwv_flow_imp.id(7628143530404278824)
,p_static_id=>'viajes-completados'
,p_seq=>10
,p_name=>'Viajes completados'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.documento_identidad,',
'       e.nombre || '' '' || e.apellidos AS conductor,',
'       TO_CHAR(v.fecha_hora_salida, ''YYYY-MM'') AS mes,',
'       COUNT(*) AS viajes_realizados',
'FROM VIAJES v',
'INNER JOIN VEHICULOS ve',
'    ON ve.placa = v.placa',
'INNER JOIN ESTUDIANTES e',
'    ON e.documento_identidad = ve.documento_identidad',
'WHERE v.estado = ''Completado''',
'',
'  AND TRUNC(v.fecha_hora_salida)',
'      BETWEEN TO_DATE(:P22_FECHA_INICIAL, ''MM/DD/YYYY'')',
'          AND TO_DATE(:P22_FECHA_FIN, ''MM/DD/YYYY'')',
'',
'  AND (',
'      :P22_CONDUCTOR IS NULL',
'      OR e.documento_identidad = :P22_CONDUCTOR',
'  )',
'',
'  AND (',
'      :P22_LOCALIDAD IS NULL',
'      OR EXISTS (',
'          SELECT 1',
'          FROM PARADAS p',
'          INNER JOIN UBICACIONES u',
'              ON u.ubicacion = p.ubicacion',
'          WHERE p.id_viaje = v.id_viaje',
'            AND u.localidad = :P22_LOCALIDAD',
'      )',
'  )',
'',
'GROUP BY e.documento_identidad,',
'         e.nombre,',
'         e.apellidos,',
'         TO_CHAR(v.fecha_hora_salida, ''YYYY-MM'')',
'',
'ORDER BY conductor, mes'))
,p_ajax_items_to_submit=>'P22_FECHA_INICIAL,P22_FECHA_FIN,P22_CONDUCTOR,P22_LOCALIDAD'
,p_series_name_column_name=>'CONDUCTOR'
,p_items_value_column_name=>'VIAJES_REALIZADOS'
,p_items_label_column_name=>'MES'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261025141923Z')
,p_updated_on=>wwv_flow_imp.dz('20261025141923Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7628143741441278826)
,p_chart_id=>wwv_flow_imp.id(7628143530404278824)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261025141923Z')
,p_updated_on=>wwv_flow_imp.dz('20261025141923Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7628143882580278827)
,p_chart_id=>wwv_flow_imp.id(7628143530404278824)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261025141923Z')
,p_updated_on=>wwv_flow_imp.dz('20261025141923Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7628144336729278832)
,p_button_sequence=>60
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025141922Z')
,p_updated_on=>wwv_flow_imp.dz('20261025141922Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7628144193648278830)
,p_name=>'P22_CONDUCTOR'
,p_item_sequence=>40
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CONCAT(CONCAT(e.nombre, '' ''), e.apellidos) AS nombre,',
'       e.documento_identidad AS valor',
'FROM ESTUDIANTES e',
'WHERE EXISTS (',
'    SELECT 1',
'    FROM VEHICULOS v',
'    WHERE v.documento_identidad = e.documento_identidad',
')',
'ORDER BY nombre'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'Todos los conductores'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025141922Z')
,p_updated_on=>wwv_flow_imp.dz('20261025142400Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7628144093048278829)
,p_name=>'P22_FECHA_FIN'
,p_item_sequence=>30
,p_prompt=>'Fecha Fin'
,p_format_mask=>'MM/DD/YYYY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025141922Z')
,p_updated_on=>wwv_flow_imp.dz('20261025141922Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7628143957618278828)
,p_name=>'P22_FECHA_INICIAL'
,p_item_sequence=>20
,p_prompt=>'Fecha Inicial'
,p_format_mask=>'MM/DD/YYYY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025141922Z')
,p_updated_on=>wwv_flow_imp.dz('20261025141922Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7628144253390278831)
,p_name=>'P22_LOCALIDAD'
,p_item_sequence=>50
,p_prompt=>'Localidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT localidad AS nombre,',
'       localidad AS valor',
'FROM UBICACIONES',
'ORDER BY localidad'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'Todas las localidades'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025141922Z')
,p_updated_on=>wwv_flow_imp.dz('20261025142400Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00023
begin
wwv_flow_imp_page.create_page(
 p_id=>23
,p_name=>'Tablero del conductor'
,p_alias=>'TABLERO-DEL-CONDUCTOR'
,p_step_title=>'Tablero del conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749709131249015224)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261025142859Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261026004233Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7718999727663086404)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025142859Z')
,p_updated_on=>wwv_flow_imp.dz('20261025142859Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7628144613736278835)
,p_name=>'Indicadores del conductor'
,p_static_id=>'indicadores-del-conductor'
,p_title=>'Indicadores del conductor'
,p_template=>2076152157930740558
,p_display_sequence=>30
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--hideHeader js-addHiddenHeadingRoleDesc'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NVL(SUM(a.pasajeros), 0) AS pasajeros_transportados,',
'       NVL(SUM(v.duracion_recorrido_min), 0) AS tiempo_total_min,',
'       NVL(SUM(v.tarifa * NVL(a.pasajeros, 0)), 0) AS ingresos,',
'       NVL(SUM(v.distancia_recorrida_km), 0) AS distancia_total_km',
'FROM VIAJES v',
'INNER JOIN VEHICULOS ve',
'    ON ve.placa = v.placa',
'LEFT JOIN (',
'    SELECT p.id_viaje,',
'           COUNT(*) AS pasajeros',
'    FROM SOLICITUDES s',
'    INNER JOIN PARADAS p',
'        ON p.id_parada = s.id_parada',
'    WHERE s.estado_solicitud = ''Aceptada''',
'    GROUP BY p.id_viaje',
') a',
'    ON a.id_viaje = v.id_viaje',
'WHERE ve.documento_identidad = :P23_CONDUCTOR',
'  AND v.estado = ''Completado'''))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P23_CONDUCTOR'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025143557Z')
,p_updated_on=>wwv_flow_imp.dz('20261025143557Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7628145132764278840)
,p_query_column_id=>4
,p_column_alias=>'DISTANCIA_TOTAL_KM'
,p_column_display_sequence=>40
,p_column_heading=>'Distancia Total Km'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025143557Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7628145074597278839)
,p_query_column_id=>3
,p_column_alias=>'INGRESOS'
,p_column_display_sequence=>30
,p_column_heading=>'Ingresos'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025143557Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7628144853442278837)
,p_query_column_id=>1
,p_column_alias=>'PASAJEROS_TRANSPORTADOS'
,p_column_display_sequence=>10
,p_column_heading=>'Pasajeros Transportados'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025143557Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7628144929536278838)
,p_query_column_id=>2
,p_column_alias=>'TIEMPO_TOTAL_MIN'
,p_column_display_sequence=>20
,p_column_heading=>'Tiempo Total Min'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025143557Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7628144572596278834)
,p_button_sequence=>20
,p_button_name=>'CONSULTAR'
,p_static_id=>'consultar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Consultar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025143557Z')
,p_updated_on=>wwv_flow_imp.dz('20261025143557Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7628144492503278833)
,p_name=>'P23_CONDUCTOR'
,p_item_sequence=>10
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.nombre || '' '' || e.apellidos || '' - '' || e.documento_identidad AS mostrar,',
'       e.documento_identidad AS valor',
'FROM ESTUDIANTES e',
'JOIN VEHICULOS ve',
'  ON ve.documento_identidad = e.documento_identidad',
'ORDER BY e.nombre, e.apellidos'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025143557Z')
,p_updated_on=>wwv_flow_imp.dz('20261026004233Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00024
begin
wwv_flow_imp_page.create_page(
 p_id=>24
,p_name=>'Tablero del pasajero'
,p_alias=>'TABLERO-DEL-PASAJERO'
,p_step_title=>'Tablero del pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7749973634776019977)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261025160356Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261026004524Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7735029395480039456)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025160357Z')
,p_updated_on=>wwv_flow_imp.dz('20261025160357Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7628145426384278843)
,p_name=>'Indicadores del pasajero'
,p_static_id=>'indicadores-del-pasajero'
,p_title=>'Indicadores del pasajero'
,p_template=>4075786578761660127
,p_display_sequence=>30
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH resumen AS (',
'    SELECT COUNT(*) AS viajes_tomados,',
'           NVL(SUM(v.tarifa), 0) AS gasto_total,',
'           NVL(ROUND(AVG(v.distancia_recorrida_km), 2), 0)',
'               AS promedio_distancia_km,',
'           NVL(ROUND(AVG(v.duracion_recorrido_min), 0), 0)',
'               AS promedio_tiempo_min',
'    FROM SOLICITUDES s',
'    INNER JOIN PARADAS p',
'        ON p.id_parada = s.id_parada',
'    INNER JOIN VIAJES v',
'        ON v.id_viaje = p.id_viaje',
'    WHERE s.documento_identidad = :P24_PASAJERO',
'      AND s.estado_solicitud = ''Aceptada''',
'      AND v.estado = ''Completado''',
'),',
'zona AS (',
'    SELECT u.localidad AS zona_mas_pedida',
'    FROM SOLICITUDES s',
'    INNER JOIN PARADAS p',
'        ON p.id_parada = s.id_parada',
'    INNER JOIN UBICACIONES u',
'        ON u.ubicacion = p.ubicacion',
'    WHERE s.documento_identidad = :P24_PASAJERO',
'    GROUP BY u.localidad',
'    ORDER BY COUNT(*) DESC, u.localidad',
'    FETCH FIRST 1 ROWS ONLY',
')',
'SELECT r.viajes_tomados,',
'       r.gasto_total,',
'       r.promedio_distancia_km,',
'       r.promedio_tiempo_min,',
'       z.zona_mas_pedida',
'FROM resumen r',
'LEFT JOIN zona z',
'    ON 1 = 1'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P24_PASAJERO'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025160714Z')
,p_updated_on=>wwv_flow_imp.dz('20261025160714Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7628145695644278845)
,p_query_column_id=>2
,p_column_alias=>'GASTO_TOTAL'
,p_column_display_sequence=>20
,p_column_heading=>'Gasto Total'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025160714Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7628145711268278846)
,p_query_column_id=>3
,p_column_alias=>'PROMEDIO_DISTANCIA_KM'
,p_column_display_sequence=>30
,p_column_heading=>'Promedio Distancia Km'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025160714Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7628145812730278847)
,p_query_column_id=>4
,p_column_alias=>'PROMEDIO_TIEMPO_MIN'
,p_column_display_sequence=>40
,p_column_heading=>'Promedio Tiempo Min'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025160714Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7628145582309278844)
,p_query_column_id=>1
,p_column_alias=>'VIAJES_TOMADOS'
,p_column_display_sequence=>10
,p_column_heading=>'Viajes Tomados'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025160714Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7628145901545278848)
,p_query_column_id=>5
,p_column_alias=>'ZONA_MAS_PEDIDA'
,p_column_display_sequence=>50
,p_column_heading=>'Zona Mas Pedida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025160714Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7628145318301278842)
,p_button_sequence=>20
,p_button_name=>'CONSULTAR'
,p_static_id=>'consultar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Consultar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025160714Z')
,p_updated_on=>wwv_flow_imp.dz('20261025160714Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7628145249921278841)
,p_name=>'P24_PASAJERO'
,p_item_sequence=>10
,p_prompt=>'Pasajero'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.nombre || '' '' || e.apellidos || '' - '' || e.documento_identidad AS mostrar,',
'       e.documento_identidad AS valor',
'FROM ESTUDIANTES e',
'ORDER BY e.nombre, e.apellidos'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025160714Z')
,p_updated_on=>wwv_flow_imp.dz('20261026004524Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00026
begin
wwv_flow_imp_page.create_page(
 p_id=>26
,p_name=>'Registrar Pasajero'
,p_alias=>'REGISTRAR-PASAJERO'
,p_step_title=>'Registrar Pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7748077585958389083)
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261025191930Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261026002113Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15332832320563502122)
,p_plug_name=>'Registrar Pasajero'
,p_static_id=>'registrar-conductor'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ESTUDIANTES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7779375057801829573)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7779376291207829574)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P26_DOCUMENTO_IDENTIDAD'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7779375464555829574)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P26_DOCUMENTO_IDENTIDAD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7779375851613829574)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P26_DOCUMENTO_IDENTIDAD'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7779382258967829592)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15332836673762502205)
,p_name=>'P26_APELLIDOS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_item_source_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_prompt=>'Apellidos'
,p_source=>'APELLIDOS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>40
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15332838308243502207)
,p_name=>'P26_CELULAR'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_item_source_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_prompt=>'Celular'
,p_source=>'CELULAR'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15332837886983502206)
,p_name=>'P26_CORREO_INSTITUCIONAL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_item_source_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_prompt=>'Correo Institucional'
,p_source=>'CORREO_INSTITUCIONAL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>30
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15332835858408502204)
,p_name=>'P26_DOCUMENTO_IDENTIDAD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_item_source_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_prompt=>'Documento de identidad'
,p_source=>'DOCUMENTO_IDENTIDAD'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15332836271110502204)
,p_name=>'P26_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_item_source_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15332837420508502206)
,p_name=>'P26_PROGRAMA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_item_source_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_prompt=>'Programa'
,p_source=>'PROGRAMA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>40
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15332837079387502206)
,p_name=>'P26_UNIVERSIDAD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_item_source_plug_id=>wwv_flow_imp.id(15332832320563502122)
,p_prompt=>'Universidad'
,p_source=>'UNIVERSIDAD'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>25
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7779380924467829587)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(15332832320563502122)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Registrar Conductor'
,p_static_id=>'initialize-form-registrar-conductor'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>7779380924467829587
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7779381356295829588)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(15332832320563502122)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Registrar Conductor'
,p_static_id=>'process-form-registrar-conductor'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7779381356295829588
,p_created_on=>wwv_flow_imp.dz('20261025191931Z')
,p_updated_on=>wwv_flow_imp.dz('20261025191931Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00101
begin
wwv_flow_imp_page.create_page(
 p_id=>101
,p_name=>unistr('Crear rese\00F1a')
,p_alias=>unistr('CREAR-RESE\00D1A')
,p_step_title=>unistr('Crear rese\00F1a')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com'';',
'',
'function cargarRecorridos() {',
'  const pasajero = document.getElementById(''pasajero'').value;',
'  fetch(`${API_BASE}/pasajeros/${pasajero}/recorridos-sin-resena`)',
'    .then(res => res.json())',
'    .then(data => {',
'      const lista = document.getElementById(''recorrido'');',
'      if (data.length === 0) {',
unistr('        lista.innerHTML = ''<option value="">No tienes recorridos pendientes por rese\00F1ar</option>'';'),
'        return;',
'      }',
'      lista.innerHTML = data.map(r => `',
'        <option value="${r.recorrido_id}">Recorrido ${r.recorrido_id} - ${r.conductor} - ${new Date(r.fecha).toLocaleDateString(''es-CO'')}</option>`).join('''');',
'    });',
'}',
'',
'function crearResena() {',
'  const recorrido = document.getElementById(''recorrido'').value;',
'  const comentario = document.getElementById(''comentario'').value;',
'  if (!recorrido) return;',
'  if (!comentario.trim()) {',
unistr('    apex.message.showErrors([{ message: ''El comentario no puede estar vac\00EDo.'' }]);'),
'    return;',
'  }',
'  fetch(`${API_BASE}/resenas`, {',
'    method: ''POST'',',
'    headers: { ''Content-Type'': ''application/json'' },',
'    body: JSON.stringify({',
'      recorrido_id: parseInt(recorrido),',
'      pasajero_id: parseInt(document.getElementById(''pasajero'').value),',
'      calificacion: parseInt(document.getElementById(''calificacion'').value),',
'      comentario: comentario',
'    })',
'  })',
'    .then(res => res.json())',
'    .then(data => {',
'      if (data.detail) {',
'        apex.message.showErrors([{ message: data.detail }]);',
'        return;',
'      }',
unistr('      document.getElementById(''mensaje'').textContent = ''Rese\00F1a publicada'';'),
'      document.getElementById(''comentario'').value = '''';',
'      cargarRecorridos();',
'    })',
unistr('    .catch(() => apex.message.showErrors([{ message: ''Error enviando la rese\00F1a.'' }]));'),
'}'))
,p_javascript_code_onload=>'cargarRecorridos();'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261130004357Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130005024Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18623962178271485437)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130004357Z')
,p_updated_on=>wwv_flow_imp.dz('20261130004357Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1932335856646982014)
,p_plug_name=>unistr('Crear rese\00F1a')
,p_static_id=>unistr('crear-rese\00F1a')
,p_title=>unistr('Crear rese\00F1a')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p id="mensaje" style="color:green; font-weight:bold;"></p>',
'<label>Id del pasajero</label> <input id="pasajero" type="number" value="101">',
'<button type="button" class="t-Button" onclick="cargarRecorridos()">Ver mis recorridos</button>',
'<hr>',
unistr('<label>Recorrido completado sin rese\00F1a</label><br>'),
'<select id="recorrido" style="min-width:350px;"></select><br><br>',
unistr('<label>Calificaci\00F3n</label><br>'),
'<select id="calificacion">',
unistr('  <option value="5">\2605\2605\2605\2605\2605 (5)</option>'),
unistr('  <option value="4">\2605\2605\2605\2605 (4)</option>'),
unistr('  <option value="3">\2605\2605\2605 (3)</option>'),
unistr('  <option value="2">\2605\2605 (2)</option>'),
unistr('  <option value="1">\2605 (1)</option>'),
'</select><br><br>',
'<label>Comentario</label><br>',
'<textarea id="comentario" rows="4" style="width:100%;"></textarea><br><br>',
unistr('<button type="button" class="t-Button t-Button--hot" onclick="crearResena()">Publicar rese\00F1a</button>')))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130005024Z')
,p_updated_on=>wwv_flow_imp.dz('20261130005024Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00102
begin
wwv_flow_imp_page.create_page(
 p_id=>102
,p_name=>unistr('Mis Rese\00F1as')
,p_alias=>unistr('MIS-RESE\00D1AS')
,p_step_title=>unistr('Mis Rese\00F1as')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com'';',
'',
'let misResenas = [];',
'',
'function cargarHistorial() {',
'  const pasajero = document.getElementById(''pasajero'').value;',
'  fetch(`${API_BASE}/pasajeros/${pasajero}/resenas`)',
'    .then(res => res.json())',
'    .then(data => {',
'      misResenas = data;',
'      const container = document.getElementById(''historial'');',
'      if (data.length === 0) {',
unistr('        container.innerHTML = ''<p>A\00FAn no has escrito rese\00F1as.</p>'';'),
'        return;',
'      }',
'      container.innerHTML = data.map((r, i) => `',
'        <div style="border:1px solid #ddd; border-radius:8px; padding:12px; margin-bottom:10px; ${r.estado === ''eliminada'' ? ''opacity:0.6;'' : ''''}">',
'          <strong>${r.conductor}</strong>',
'          <span style="color:#888; margin-left:10px;">${new Date(r.fecha_creacion).toLocaleDateString(''es-CO'')}</span>',
unistr('          <span style="color:#e8a400; margin-left:10px;">\2605 ${r.calificacion}</span>'),
'          <span style="margin-left:10px;"><b>Estado:</b> ${r.estado}${r.eliminada_por ? '' por el '' + r.eliminada_por : ''''}</span>',
'          <p style="margin-top:6px;">${r.comentario}</p>',
'          <p><b>Respuesta del conductor:</b> ${r.tiene_respuesta ? r.respuesta : ''Sin respuesta''}</p>',
'          ${r.estado !== ''eliminada'' ? `',
'            <button type="button" class="t-Button" onclick="editar(${i})">Editar</button>',
'            <button type="button" class="t-Button t-Button--danger" onclick="eliminar(''${r._id}'')">Eliminar</button>` : ''''}',
'        </div>`).join('''');',
'    });',
'}',
'',
'function editar(i) {',
'  const r = misResenas[i];',
'  document.getElementById(''edit-id'').value = r._id;',
'  document.getElementById(''edit-calificacion'').value = r.calificacion;',
'  document.getElementById(''edit-comentario'').value = r.comentario;',
'  document.getElementById(''editor'').style.display = ''block'';',
'}',
'',
'function guardarEdicion() {',
'  const id = document.getElementById(''edit-id'').value;',
'  fetch(`${API_BASE}/resenas/${id}`, {',
'    method: ''PUT'',',
'    headers: { ''Content-Type'': ''application/json'' },',
'    body: JSON.stringify({',
'      pasajero_id: parseInt(document.getElementById(''pasajero'').value),',
'      calificacion: parseInt(document.getElementById(''edit-calificacion'').value),',
'      comentario: document.getElementById(''edit-comentario'').value',
'    })',
'  })',
'    .then(res => res.json())',
'    .then(data => {',
'      if (data.detail) {',
'        apex.message.showErrors([{ message: data.detail }]);',
'        return;',
'      }',
'      document.getElementById(''editor'').style.display = ''none'';',
unistr('      document.getElementById(''mensaje'').textContent = ''Rese\00F1a actualizada'';'),
'      cargarHistorial();',
'    });',
'}',
'',
'function eliminar(id) {',
'  const pasajero = document.getElementById(''pasajero'').value;',
'  fetch(`${API_BASE}/resenas/${id}?pasajero_id=${pasajero}`, { method: ''DELETE'' })',
'    .then(res => res.json())',
'    .then(data => {',
'      if (data.detail) {',
'        apex.message.showErrors([{ message: data.detail }]);',
'        return;',
'      }',
unistr('      document.getElementById(''mensaje'').textContent = ''Rese\00F1a eliminada'';'),
'      cargarHistorial();',
'    });',
'}'))
,p_javascript_code_onload=>'cargarHistorial();'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261130005400Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130005533Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18627332102182851392)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130005401Z')
,p_updated_on=>wwv_flow_imp.dz('20261130005401Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1932335996348982015)
,p_plug_name=>unistr('Mis rese\00F1as')
,p_static_id=>unistr('mis-rese\00F1as')
,p_title=>unistr('Mis rese\00F1as')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p id="mensaje" style="color:green; font-weight:bold;"></p>',
'<label>Id del pasajero</label> <input id="pasajero" type="number" value="101">',
unistr('<button type="button" class="t-Button" onclick="cargarHistorial()">Ver mis rese\00F1as</button>'),
'<div id="editor" style="display:none; border:2px solid #0572ce; border-radius:8px; padding:12px; margin:12px 0;">',
unistr('  <strong>Editar rese\00F1a</strong>'),
'  <input id="edit-id" type="hidden"><br>',
'  <select id="edit-calificacion">',
'    <option value="5">5</option><option value="4">4</option><option value="3">3</option>',
'    <option value="2">2</option><option value="1">1</option>',
'  </select><br>',
'  <textarea id="edit-comentario" rows="3" style="width:100%;"></textarea><br>',
'  <button type="button" class="t-Button t-Button--hot" onclick="guardarEdicion()">Guardar cambios</button>',
'  <button type="button" class="t-Button" onclick="document.getElementById(''editor'').style.display=''none''">Cancelar</button>',
'</div>',
'<div id="historial"></div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130005533Z')
,p_updated_on=>wwv_flow_imp.dz('20261130005533Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00103
begin
wwv_flow_imp_page.create_page(
 p_id=>103
,p_name=>'Perfil del conductor'
,p_alias=>'PERFIL-DEL-CONDUCTOR'
,p_step_title=>'Perfil del conductor'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com'';',
'',
'let paginaActual = 1;',
'',
'function irPagina(pagina) {',
'  paginaActual = pagina;',
'  const conductor = document.getElementById(''conductor'').value;',
'  const orden = document.getElementById(''orden'').value;',
'  fetch(`${API_BASE}/conductores/${conductor}/resenas?orden=${orden}&pagina=${pagina}&tamano=5`)',
'    .then(res => res.json())',
'    .then(data => {',
unistr('      document.getElementById(''resumen'').innerHTML = `<b>${data.total}</b> rese\00F1as publicadas`;'),
'      document.getElementById(''resenas'').innerHTML = data.resenas.length === 0',
unistr('        ? ''<p>Este conductor a\00FAn no tiene rese\00F1as.</p>'''),
'        : data.resenas.map(r => `',
'          <div style="border:1px solid #ddd; border-radius:8px; padding:12px; margin-bottom:10px;">',
'            <strong>${r.pasajero.nombre}</strong>',
'            <span style="color:#888; margin-left:10px;">${new Date(r.fecha_creacion + ''Z'').toLocaleDateString(''es-CO'')}</span>',
unistr('            <span style="color:#e8a400; margin-left:10px;">\2605 ${r.calificacion}</span>'),
'            ${r.estado === ''destacada'' ? ''<span style="margin-left:10px;"><b>Destacada</b></span>'' : ''''}',
'            <p style="margin-top:6px;">${r.comentario}</p>',
'            ${r.respuesta ? `<div style="background:#f3f7fb; padding:8px; border-left:3px solid #0572ce;"><b>Respuesta del conductor:</b> ${r.respuesta.texto}</div>` : ''''}',
unistr('            <button type="button" class="t-Button" onclick="marcarUtil(''${r._id}'')">\D83D\DC4D \00DAtil (${r.utilidad})</button>'),
'          </div>`).join('''');',
'      document.getElementById(''paginacion'').innerHTML = `',
'        <button type="button" class="t-Button" ${pagina <= 1 ? ''disabled'' : ''''} onclick="irPagina(${pagina - 1})">Anterior</button>',
unistr('        P\00E1gina ${data.pagina} de ${data.paginas}'),
'        <button type="button" class="t-Button" ${pagina >= data.paginas ? ''disabled'' : ''''} onclick="irPagina(${pagina + 1})">Siguiente</button>`;',
'    });',
'}',
'',
'function marcarUtil(id) {',
'  fetch(`${API_BASE}/resenas/${id}/util`, { method: ''POST'' })',
'    .then(res => res.json())',
'    .then(() => irPagina(paginaActual));',
'}'))
,p_javascript_code_onload=>'irPagina(1);'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261130010328Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130010835Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18628359672111602521)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130010328Z')
,p_updated_on=>wwv_flow_imp.dz('20261130010328Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1932336021992982016)
,p_plug_name=>unistr('Rese\00F1as del conductor')
,p_static_id=>unistr('rese\00F1as-del-conductor')
,p_title=>unistr('Rese\00F1as del conductor')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p id="mensaje" style="color:green; font-weight:bold;"></p>',
'<label>Id del conductor</label> <input id="conductor" type="number" value="4">',
'<label>Ordenar por</label>',
'<select id="orden">',
'  <option value="fecha">Fecha</option>',
'  <option value="utilidad">Utilidad</option>',
'</select>',
'<button type="button" class="t-Button" onclick="irPagina(1)">Buscar</button>',
'<div id="resumen" style="margin:10px 0;"></div>',
'<div id="resenas"></div>',
'<div id="paginacion" style="text-align:center;"></div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130010835Z')
,p_updated_on=>wwv_flow_imp.dz('20261130010835Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00104
begin
wwv_flow_imp_page.create_page(
 p_id=>104
,p_name=>'Calificar pasajero'
,p_alias=>'CALIFICAR-PASAJERO'
,p_step_title=>'Calificar pasajero'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com'';',
'',
'function cargarPendientes() {',
'  const conductor = document.getElementById(''conductor'').value;',
'  fetch(`${API_BASE}/conductores/${conductor}/pasajeros-sin-calificar`)',
'    .then(res => res.json())',
'    .then(data => {',
'      const lista = document.getElementById(''pendiente'');',
'      if (data.length === 0) {',
'        lista.innerHTML = ''<option value="">No tienes pasajeros pendientes</option>'';',
'        return;',
'      }',
'      lista.innerHTML = data.map(p => `',
'        <option value="${p.recorrido_id}|${p.pasajero_id}">Recorrido ${p.recorrido_id} - ${p.pasajero} - ${new Date(p.fecha + ''Z'').toLocaleDateString(''es-CO'')}</option>`).join('''');',
'    });',
'}',
'',
'function calificar() {',
'  const pendiente = document.getElementById(''pendiente'').value;',
'  if (!pendiente) return;',
'  const recorrido = pendiente.split(''|'')[0];',
'  const pasajero = pendiente.split(''|'')[1];',
'  fetch(`${API_BASE}/calificaciones-pasajeros`, {',
'    method: ''POST'',',
'    headers: { ''Content-Type'': ''application/json'' },',
'    body: JSON.stringify({',
'      recorrido_id: parseInt(recorrido),',
'      conductor_id: parseInt(document.getElementById(''conductor'').value),',
'      pasajero_id: parseInt(pasajero),',
'      calificacion: parseInt(document.getElementById(''calificacion'').value),',
'      comentario: document.getElementById(''comentario'').value',
'    })',
'  })',
'    .then(res => res.json())',
'    .then(data => {',
'      if (data.detail) {',
'        apex.message.showErrors([{ message: data.detail }]);',
'        return;',
'      }',
unistr('      document.getElementById(''mensaje'').textContent = ''Calificaci\00F3n registrada'';'),
'      document.getElementById(''pasajero'').value = pasajero;',
'      document.getElementById(''comentario'').value = '''';',
'      cargarPendientes();',
'      verPerfil();',
'    });',
'}',
'',
'function verPerfil() {',
'  const pasajero = document.getElementById(''pasajero'').value;',
'  fetch(`${API_BASE}/pasajeros/${pasajero}/calificaciones`)',
'    .then(res => res.json())',
'    .then(data => {',
'      document.getElementById(''perfil'').innerHTML =',
unistr('        `<p>Promedio: <b>${data.promedio ? ''\2605 '' + data.promedio : ''sin calificaciones''}</b> (${data.total} calificaciones)</p>` +'),
'        data.calificaciones.map(c => `',
'          <div style="border-bottom:1px solid #eee; padding:6px 0;">',
unistr('            <span style="color:#e8a400;">\2605 ${c.calificacion}</span> - ${c.conductor.nombre} - ${new Date(c.fecha_creacion + ''Z'').toLocaleDateString(''es-CO'')}'),
'            ${c.comentario ? ''<br>'' + c.comentario : ''''}',
'          </div>`).join('''');',
'    });',
'}'))
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'cargarPendientes();',
'verPerfil();'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261130012747Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130012936Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18631750979883054085)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130012748Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012748Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1932336112943982017)
,p_plug_name=>'Calificar pasajero'
,p_static_id=>'calificar-pasajero'
,p_title=>'Calificar pasajero'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p id="mensaje" style="color:green; font-weight:bold;"></p>',
'<label>Id del conductor</label> <input id="conductor" type="number" value="4">',
'<button type="button" class="t-Button" onclick="cargarPendientes()">Ver pasajeros por calificar</button>',
'<hr>',
'<label>Recorrido y pasajero</label><br>',
'<select id="pendiente" style="min-width:350px;"></select><br><br>',
unistr('<label>Calificaci\00F3n</label><br>'),
'<select id="calificacion">',
'  <option value="5">5</option><option value="4">4</option><option value="3">3</option>',
'  <option value="2">2</option><option value="1">1</option>',
'</select><br><br>',
'<label>Comentario breve (opcional)</label><br>',
'<input id="comentario" type="text" maxlength="300" style="width:100%;"><br><br>',
unistr('<button type="button" class="t-Button t-Button--hot" onclick="calificar()">Registrar calificaci\00F3n</button>'),
'<hr>',
unistr('<h3>Perfil p\00FAblico del pasajero</h3>'),
'<label>Id del pasajero</label> <input id="pasajero" type="number" value="101">',
'<button type="button" class="t-Button" onclick="verPerfil()">Ver perfil</button>',
'<div id="perfil"></div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130012936Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012936Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00105
begin
wwv_flow_imp_page.create_page(
 p_id=>105
,p_name=>unistr('Rese\00F1as recibidas')
,p_alias=>unistr('RESE\00D1AS-RECIBIDAS')
,p_step_title=>unistr('Rese\00F1as recibidas')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'const API_BASE = ''https://entrega3-api.onrender.com'';',
'',
'function cargarRecibidas() {',
'  const conductor = document.getElementById(''conductor'').value;',
'  const orden = document.getElementById(''orden'').value;',
'  fetch(`${API_BASE}/conductores/${conductor}/resenas-recibidas?orden=${orden}`)',
'    .then(res => res.json())',
'    .then(data => {',
'      const container = document.getElementById(''recibidas'');',
'      if (data.length === 0) {',
unistr('        container.innerHTML = ''<p>A\00FAn no tienes rese\00F1as.</p>'';'),
'        return;',
'      }',
'      container.innerHTML = data.map(r => `',
'        <div style="border:1px solid #ddd; border-radius:8px; padding:12px; margin-bottom:10px; ${r.estado === ''eliminada'' ? ''opacity:0.6;'' : ''''}">',
'          <strong>${r.pasajero}</strong>',
'          <span style="color:#888; margin-left:10px;">${new Date(r.fecha_creacion + ''Z'').toLocaleDateString(''es-CO'')}</span>',
unistr('          <span style="color:#e8a400; margin-left:10px;">\2605 ${r.calificacion}</span>'),
'          <span style="margin-left:10px;"><b>Estado:</b> ${r.estado}</span>',
'          <span style="margin-left:10px;"><b>${r.respondida ? ''Respondida'' : ''Sin responder''}</b></span>',
'          ${r.fecha_eliminacion ? `<span style="margin-left:10px;">Eliminada el ${new Date(r.fecha_eliminacion + ''Z'').toLocaleString(''es-CO'')}</span>` : ''''}',
'          <p style="margin-top:6px;">${r.comentario}</p>',
'          ${r.estado !== ''eliminada'' ? `',
unistr('            <textarea id="resp-${r._id}" rows="2" style="width:100%;" placeholder="Escribe tu respuesta p\00FAblica">${r.respuesta || ''''}</textarea>'),
'            <button type="button" class="t-Button t-Button--hot" onclick="responder(''${r._id}'')">${r.respondida ? ''Editar respuesta'' : ''Responder''}</button>',
unistr('            <button type="button" class="t-Button t-Button--danger" onclick="eliminar(''${r._id}'')">Eliminar (viola pol\00EDticas)</button>`'),
'          : (r.respuesta ? `<p><b>Tu respuesta:</b> ${r.respuesta}</p>` : '''')}',
'        </div>`).join('''');',
'    });',
'}',
'',
'function responder(id) {',
'  fetch(`${API_BASE}/resenas/${id}/respuesta`, {',
'    method: ''PUT'',',
'    headers: { ''Content-Type'': ''application/json'' },',
'    body: JSON.stringify({',
'      conductor_id: parseInt(document.getElementById(''conductor'').value),',
'      texto: document.getElementById(''resp-'' + id).value',
'    })',
'  })',
'    .then(res => res.json())',
'    .then(data => {',
'      if (data.detail) {',
'        apex.message.showErrors([{ message: data.detail }]);',
'        return;',
'      }',
'      document.getElementById(''mensaje'').textContent = ''Respuesta guardada'';',
'      cargarRecibidas();',
'    });',
'}',
'',
'function eliminar(id) {',
'  fetch(`${API_BASE}/resenas/${id}/eliminar-conductor`, {',
'    method: ''PUT'',',
'    headers: { ''Content-Type'': ''application/json'' },',
'    body: JSON.stringify({',
'      conductor_id: parseInt(document.getElementById(''conductor'').value),',
unistr('      motivo: ''Viola las pol\00EDticas de convivencia digital'''),
'    })',
'  })',
'    .then(res => res.json())',
'    .then(data => {',
'      if (data.detail) {',
'        apex.message.showErrors([{ message: data.detail }]);',
'        return;',
'      }',
unistr('      document.getElementById(''mensaje'').textContent = ''Rese\00F1a eliminada'';'),
'      cargarRecibidas();',
'    });',
'}'))
,p_javascript_code_onload=>'cargarRecibidas();'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_created_on=>wwv_flow_imp.dz('20261130013450Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130013713Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18633447641183096348)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130013450Z')
,p_updated_on=>wwv_flow_imp.dz('20261130013450Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1932336293619982018)
,p_plug_name=>unistr('Rese\00F1as recibidas')
,p_static_id=>unistr('rese\00F1as-recibidas')
,p_title=>unistr('Rese\00F1as recibidas')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p id="mensaje" style="color:green; font-weight:bold;"></p>',
'<label>Id del conductor</label> <input id="conductor" type="number" value="4">',
'<label>Ordenar por</label>',
'<select id="orden">',
'  <option value="fecha">Fecha</option>',
unistr('  <option value="calificacion">Calificaci\00F3n</option>'),
'</select>',
unistr('<button type="button" class="t-Button" onclick="cargarRecibidas()">Ver rese\00F1as</button>'),
'<div id="recibidas" style="margin-top:12px;"></div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130013713Z')
,p_updated_on=>wwv_flow_imp.dz('20261130013713Z')
,p_created_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
,p_updated_by=>'DF.MARTINEZR1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Wheels Alpes - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261024202850Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551089111276988858)
,p_plug_name=>'Wheels Alpes'
,p_static_id=>'wheels-alpes'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551090682617988890)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7551089111276988858)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551089912824988889)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7551089111276988858)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551090360771988890)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7551089111276988858)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551089578065988888)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7551089111276988858)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551094716044988894)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7551094716044988894
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551094337577988893)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>7551094337577988893
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551091021075988891)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7551091021075988891
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7551092025296988892)
,p_page_process_id=>wwv_flow_imp.id(7551091021075988891)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7551092536530988892)
,p_page_process_id=>wwv_flow_imp.id(7551091021075988891)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7551091535935988891)
,p_page_process_id=>wwv_flow_imp.id(7551091021075988891)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551092971158988892)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7551092971158988892
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7551093919265988893)
,p_page_process_id=>wwv_flow_imp.id(7551092971158988892)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7551093427529988893)
,p_page_process_id=>wwv_flow_imp.id(7551092971158988892)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_10000
begin
wwv_flow_imp_page.create_page(
 p_id=>10000
,p_name=>'Administration'
,p_alias=>'ADMINISTRATION'
,p_step_title=>'Administration'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(7551088521587988856)
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7551087276313988853)
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>The administration page allows application owners (Administrators) to configure the application and maintain common data used across the application.',
'By selecting one of the available settings, administrators can potentially change how the application is displayed and/or features available to the end users.</p>',
'<p>Access to this page should be limited to Administrators only.</p>'))
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551135189019989234)
,p_plug_name=>'Access Control'
,p_static_id=>'access-control'
,p_parent_plug_id=>wwv_flow_imp.id(7551134711201989233)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(7551085505577988851)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551539401302989242)
,p_plug_name=>'Access Control Actions'
,p_static_id=>'access-control-actions'
,p_parent_plug_id=>wwv_flow_imp.id(7551135189019989234)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(7551133465531989232)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551135951658989235)
,p_plug_name=>'ACL Information'
,p_static_id=>'acl-information'
,p_parent_plug_id=>wwv_flow_imp.id(7551135189019989234)
,p_region_css_classes=>'margin-sm'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--horizontal:t-Alert--noIcon:t-Alert--warning:t-Alert--accessibleHeading'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2044111091335791563
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_acl_scope varchar2(45);',
'begin',
'    l_acl_scope := apex_app_setting.get_value( p_name => ''ACCESS_CONTROL_SCOPE'' );',
'',
'    if l_acl_scope = ''ALL_USERS'' then',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ALL_USERS'');',
'    elsif l_acl_scope = ''ACL_ONLY'' then',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ACL_ONLY'');',
'    else',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ACL_VALUE_INVALID'', l_acl_scope);',
'    end if;',
'end;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551132605652989231)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7551081715599988841)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551134711201989233)
,p_plug_name=>'Column 2'
,p_static_id=>'column-2'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>3374665444246510938
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7551136342507989235)
,p_name=>'User Counts Report'
,p_static_id=>'user-counts-report'
,p_parent_plug_id=>wwv_flow_imp.id(7551135189019989234)
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--stacked:t-Region--scrollBody:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-AVPList--rightAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select r.role_name,',
'       (select count(*)',
'          from apex_appl_acl_user_roles ur',
'         where r.role_id = ur.role_id) user_count,',
'       r.role_id',
'  from apex_appl_acl_roles r',
' where r.application_id = :APP_ID',
' group by r.role_name, r.role_id',
' order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2103942766914282568
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7551137872705989240)
,p_query_column_id=>3
,p_column_alias=>'ROLE_ID'
,p_column_display_sequence=>3
,p_column_heading=>'Role Id'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7551137074904989238)
,p_query_column_id=>1
,p_column_alias=>'ROLE_NAME'
,p_column_display_sequence=>1
,p_column_heading=>'Role Name'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7551137405136989239)
,p_query_column_id=>2
,p_column_alias=>'USER_COUNT'
,p_column_display_sequence=>2
,p_column_heading=>'User Count'
,p_column_format=>'999G999G999G999G999G999G990'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551135560504989234)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7551135189019989234)
,p_button_name=>'ADD_USER'
,p_static_id=>'add-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI:t-Button--iconLeft'
,p_button_template_id=>2086257187394300437
,p_button_image_alt=>'Add User'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10012:&APP_SESSION.::&DEBUG.:RP,10012::'
,p_icon_css_classes=>'fa-user-plus'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(7551138519027989241)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(7551135560504989234)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(7551138925899989241)
,p_event_id=>wwv_flow_imp.id(7551138519027989241)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(7551136342507989235)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_10010
begin
wwv_flow_imp_page.create_page(
 p_id=>10010
,p_name=>'Configure Access Control'
,p_alias=>'CONFIGURE-ACCESS-CONTROL'
,p_page_mode=>'MODAL'
,p_step_title=>'Configure Access Control'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(7551088521587988856)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7551087276313988853)
,p_required_patch=>wwv_flow_imp.id(7551085505577988851)
,p_dialog_resizable=>'Y'
,p_protection_level=>'U'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Select the appropriate choice for any authenticated users.<br> ',
'Selecting <strong>No</strong> makes the application more secure as only specified users can access the application. ',
'However, if your application has a large user community then maintaining users may be onerous, and you may prefer to choose <strong>Yes</strong> and only enter application Administrators, and possibly Contributors.<br>',
'If you select <strong>Yes</strong> then you must also select how users not included in the users list are treated.</p>',
'<p>Select between requiring email addresses and any alphanumeric value for Usernames.<br>',
'Generally, you should set this setting to <strong>E-mail Address</strong> if your application uses (or will be configured to use) a centralized authentication scheme such as Oracle Access Manager, or SSO.</p>',
'<p><em><strong>Note:</strong> This application supports the following 3 access levels: Reader, Contributor, and Administrator.',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create, edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>, in addition to Contributors capability, can also perform configuration of the application by accessing the Administration section of the application.</li>',
'</ul>',
'</em></p>'))
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551097782636988901)
,p_plug_name=>'Access Control Configuration'
,p_static_id=>'access-control-configuration'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551097843054988901)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551098952425988904)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7551097843054988901)
,p_button_name=>'APPLY_CHANGES'
,p_static_id=>'apply-changes'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CREATE'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551099309092988904)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7551097843054988901)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(7551099862830988904)
,p_button_id=>wwv_flow_imp.id(7551099309092988904)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7551100486839988905)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551100770716988906)
,p_name=>'P10010_ALLOW_OTHER_USERS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7551097782636988901)
,p_prompt=>'Any authenticated user may access this application'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if apex_app_setting.get_value( p_name => ''ACCESS_CONTROL_SCOPE'' ) = ''ACL_ONLY'' then',
'    return ''N'';',
'else',
'    return ''Y'';',
'end if;'))
,p_source_type=>'FUNCTION_BODY'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_YES_NO'
,p_grid_label_column_span=>3
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_inline_help_text=>'Choose <strong>No</strong> if all users are defined in the access control list. Choose <strong>Yes</strong> if authenticated users not in the access control list may also use this application.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551101146085988907)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Access Control'
,p_static_id=>'set-access-control'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    if :P10010_ALLOW_OTHER_USERS = ''Y'' then',
'        apex_app_setting.set_value (',
'            p_name  => ''ACCESS_CONTROL_SCOPE'',',
'            p_value => ''ALL_USERS'');',
'    else',
'        apex_app_setting.set_value (',
'            p_name  => ''ACCESS_CONTROL_SCOPE'',',
'            p_value => ''ACL_ONLY'');',
'    end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Access Control settings saved.'
,p_internal_uid=>7551101146085988907
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202851Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_10011
begin
wwv_flow_imp_page.create_page(
 p_id=>10011
,p_name=>'Manage User Access'
,p_alias=>'MANAGE-USER-ACCESS'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage User Access'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(7551088521587988856)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(7551087276313988853)
,p_required_patch=>wwv_flow_imp.id(7551085505577988851)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page shows a report of the application users and the access level granted.</p>',
'<p>Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features.<br>',
'Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>',
'<p>Click the edit icon (yellow pencil) to edit the user details and access level, or to delete the user.</p>',
'<p>Click <strong>Add User</strong>, at the top of the report, to add a new user and their access level.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261024202851Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551101589727988907)
,p_plug_name=>'Manage User Access'
,p_static_id=>'manage-user-access'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select id,',
'   user_name_lc USERNAME,',
'   role_names ACCESS_ROLE',
'from APEX_APPL_ACL_USERS',
'where APPLICATION_ID = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(7551102549385989181)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:10012:&APP_SESSION.::&DEBUG.:RP:P10012_ID:\#ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>7551102549385989181
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7551104530453989191)
,p_db_column_name=>'ACCESS_ROLE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Roles'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7551103748018989188)
,p_db_column_name=>'ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7551104119276989190)
,p_db_column_name=>'USERNAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Username'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(7551106128611989194)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'USERNAME:ACCESS_ROLE'
,p_sort_column_2=>'USERNAME'
,p_sort_direction_2=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551106803526989195)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7551101589727988907)
,p_button_name=>'ADD_MULTIPLE_USERS'
,p_static_id=>'add-multiple-users'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Add Multiple Users'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10013:&APP_SESSION.::&DEBUG.:10013::'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551107202132989195)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7551101589727988907)
,p_button_name=>'ADD_USER'
,p_static_id=>'add-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add User'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10012:&APP_SESSION.::&DEBUG.:10012::'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(7551101678378988907)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(7551101589727988907)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(7551107983488989197)
,p_event_id=>wwv_flow_imp.id(7551101678378988907)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(7551101589727988907)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_10012
begin
wwv_flow_imp_page.create_page(
 p_id=>10012
,p_name=>'Manage User Access'
,p_alias=>'MANAGE-USER-ACCESS1'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage User Access'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(7551088521587988856)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7551087276313988853)
,p_required_patch=>wwv_flow_imp.id(7551085505577988851)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use this form to enter users, their email address and set their access level. ',
'The settings defined under <em>Configure Access Control</em> will determine whether the username must be their email address or can be any alphanumeric entry.</p>',
'<p>This application supports the following 3 access levels: Reader, Contributor, and Administrator.</p>',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create, edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>, in addition to Contributors capability, can also perform configuration of the application by accessing the Administration section of the application.</li>',
'</ul>',
'<p>When editing an existing user you can lock their account which will prevent them from accessing the application.</p>',
'<p><em><strong>Note:</strong>   If using Oracle APEX accounts then users entered here must also be defined as end users by a Workspace Administrator, who can also set their password.</em></p>'))
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551108543273989199)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551108489327989199)
,p_plug_name=>'Form on Manage User Access'
,p_static_id=>'form-on-manage-user-access'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'APEX_APPL_ACL_USERS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551109526225989201)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7551108543273989199)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(7551110035284989201)
,p_button_id=>wwv_flow_imp.id(7551109526225989201)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551111353771989202)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7551108543273989199)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add User'
,p_button_position=>'NEXT'
,p_button_condition=>'P10012_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551110507457989202)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7551108543273989199)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P10012_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551110988527989202)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7551108543273989199)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P10012_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551112107733989203)
,p_name=>'P10012_APPLICATION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7551108489327989199)
,p_item_source_plug_id=>wwv_flow_imp.id(7551108489327989199)
,p_item_default=>'&APP_ID.'
,p_source=>'APPLICATION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551111712619989202)
,p_name=>'P10012_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7551108489327989199)
,p_item_source_plug_id=>wwv_flow_imp.id(7551108489327989199)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551112951319989204)
,p_name=>'P10012_ROLE_IDS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(7551108489327989199)
,p_item_source_plug_id=>wwv_flow_imp.id(7551108489327989199)
,p_prompt=>'Roles'
,p_source=>'ROLE_IDS'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'ACCESS_ROLES'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>When Access Control is enabled, Administrators have the ability to restrict access to certain application features for authenticated users. This application supports the following 3 roles: Reader, Contributor, and Administrator.</p>',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create,edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>,in addition to Contributors capability,can also perform configuration of the application.</li>',
'</ul>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551112562364989203)
,p_name=>'P10012_USER_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7551108489327989199)
,p_item_source_plug_id=>wwv_flow_imp.id(7551108489327989199)
,p_prompt=>'Username'
,p_source=>'USER_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>255
,p_read_only_when=>'P10012_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(7551114123604989207)
,p_validation_name=>'Cannot remove yourself from administrator'
,p_static_id=>'cannot-remove-yourself-from-administrator'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10012_USER_NAME = :APP_USER and',
'    apex_acl.is_role_removed_from_user (',
'        p_application_id => :APP_ID,',
'        p_user_name      => :APP_USER,',
'        p_role_static_id => ''ADMINISTRATOR'',',
'        p_role_ids       => apex_string.split_numbers(',
'                                p_str => case when :REQUEST = ''DELETE'' then',
'                                             null',
'                                         else',
'                                             :P10012_ROLE_IDS',
'                                         end,',
'                                p_sep => '':'') ) then',
'    return false;',
'else',
'    return true;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'You cannot remove administrator role from yourself.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551115378802989209)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7551115378802989209
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551114581739989208)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_region_id=>wwv_flow_imp.id(7551108489327989199)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Manage User Access'
,p_static_id=>'initialize-form-manage-user-access'
,p_internal_uid=>7551114581739989208
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551114920951989208)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(7551108489327989199)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Manage User Access'
,p_static_id=>'process-form-manage-user-access'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'N',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'N',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7551114920951989208
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_10013
begin
wwv_flow_imp_page.create_page(
 p_id=>10013
,p_name=>'Add Multiple Users - Step 1'
,p_alias=>'ADD-MULTIPLE-USERS-STEP-1'
,p_page_mode=>'MODAL'
,p_step_title=>'Add Multiple Users'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(7551088521587988856)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7551087276313988853)
,p_required_patch=>wwv_flow_imp.id(7551085505577988851)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551115705382989209)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551115800383989209)
,p_plug_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551117963768989211)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7551115705382989209)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(7551118459442989211)
,p_button_id=>wwv_flow_imp.id(7551117963768989211)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551115913477989209)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7551115705382989209)
,p_button_name=>'NEXT'
,p_static_id=>'next'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>2086257187394300437
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Next'
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-chevron-right'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7551118934397989211)
,p_branch_action=>'f?p=&APP_ID.:10014:&APP_SESSION.::&DEBUG.:RP,10014::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(7551115913477989209)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551119790127989212)
,p_name=>'P10013_PRELIM_USERS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7551115800383989209)
,p_prompt=>'Usernames'
,p_placeholder=>'Enter usernames here'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>80
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_inline_help_text=>'Enter usernames separated by commas, semicolons, or whitespace. Existing or duplicate usernames will automatically be ignored.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551119342300989212)
,p_name=>'P10013_ROLE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7551115800383989209)
,p_prompt=>'Roles'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'ACCESS_ROLES'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551120183769989212)
,p_name=>'P10013_USERNAME_FORMAT'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(7551115800383989209)
,p_prompt=>'Username Format'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'EMAIL_USERNAME_FORMAT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551121227826989214)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create Collections'
,p_static_id=>'create-collections'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_line      varchar2(32767);',
'    l_emails    apex_t_varchar2;',
'    l_username  varchar2(4000);',
'    l_at        number;',
'    l_dot       number;',
'    l_valid     boolean := true;',
'    l_domain    varchar2(4000);',
'begin',
'    -- create collections',
'    apex_collection.create_or_truncate_collection(''ACL_BULK_USER_INVALID'');',
'    apex_collection.create_or_truncate_collection(''ACL_BULK_USER_VALID'');',
'',
'    -- replace delimiting characters with commas',
'    l_line := :P10013_PRELIM_USERS;',
'    l_line := replace(l_line, chr(10), '' '');',
'    l_line := replace(l_line, chr(13), '' '');',
'    l_line := replace(l_line, chr(9),  '' '');',
'    l_line := replace(l_line, ''<'', '' '');',
'    l_line := replace(l_line, ''>'', '' '');',
'    l_line := replace(l_line, '';'', '' '');',
'    l_line := replace(l_line, '':'', '' '');',
'    l_line := replace(l_line, ''('', '' '');',
'    l_line := replace(l_line, '')'', '' '');',
'    l_line := replace(l_line, '' '', '','');',
'',
'    -- get one comma separated line of emails',
'    for j in 1 .. 1000 loop',
'        if instr(l_line, '',,'') > 0 then',
'            l_line := replace(l_line, '',,'', '','');',
'        else',
'            exit;',
'        end if;',
'    end loop;',
'',
'    -- get an array of emails',
'    l_emails := apex_string.split(l_line, '','');',
'',
'    -- add emails to a collection',
'    l_username := null;',
'    l_domain   := null;',
'    l_at       := 0;',
'    l_dot      := 0;',
'    for j in 1..l_emails.count loop',
'        l_valid    := true;',
'        l_username := upper(trim(l_emails(j)));',
'        l_username := trim(both ''.'' from l_username);',
'        l_username := replace(l_username, '' '', null);',
'        l_username := replace(l_username, chr(10), null);',
'        l_username := replace(l_username, chr(9), null);',
'        l_username := replace(l_username, chr(13), null);',
'        l_username := replace(l_username, chr(49824), null);',
'',
'        if l_username is not null then',
'            if nvl(:P10013_USERNAME_FORMAT,''x'') = ''EMAIL'' then',
'              -- Validate',
'              l_at     := instr(nvl(l_username, ''x''), ''@'');',
'              l_domain := substr(l_username, l_at+1);',
'              l_dot    := instr(l_domain, ''.'');',
'              if l_at < 2 then',
'                  -- invalid email',
'                  apex_collection.add_member(',
'                      p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                      p_c001            => l_username,',
'                      p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.MISSING_AT_SIGN''));',
'                  commit;',
'                  l_valid := false;',
'              end if;',
'',
'              if l_dot = 0 and l_valid then',
'                  apex_collection.add_member(',
'                      p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                      p_c001            => l_username,',
'                      p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.MISSING_DOT''));',
'                  commit;',
'                  l_valid := false;',
'              end if;',
'            end if;',
'',
'            if l_valid and length(l_username) > 255 then',
'                apex_collection.add_member(',
'                    p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                    p_c001            => l_username,',
'                    p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.USERNAME_TOO_LONG''));',
'                commit;',
'                l_valid := false;',
'            end if;',
'',
'            if l_valid then',
'                for c1 in (select user_name username',
'                             from APEX_APPL_ACL_USERS',
'                            where user_name = l_username and application_id = :APP_ID)',
'                loop',
'                    apex_collection.add_member(',
'                        p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                        p_c001            => l_username,',
'                        p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.ALREADY_IN_ACL''));',
'                    commit;',
'                    l_valid := false;',
'                    exit;',
'                end loop;',
'            end if;',
'',
'            if l_valid then',
'                for c1 in (select c001',
'                             from apex_collections',
'                            where collection_name = ''ACL_BULK_USER_VALID''',
'                              and c001            = l_username)',
'                loop',
'                    apex_collection.add_member(',
'                        p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                        p_c001            => l_username,',
'                        p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.DUPLICATE_USER''));',
'                        commit;',
'                    l_valid := false;',
'                    exit;',
'                end loop;',
'            end if;',
'',
'            if l_valid then',
'                apex_collection.add_member(',
'                    p_collection_name => ''ACL_BULK_USER_VALID'',',
'                    p_c001            => l_username,',
'                    p_c002            => null,',
'                    p_c003            => :P10013_ROLE);',
'                    commit;',
'            end if;',
'',
'        end if;',
'        l_username := null;',
'    end loop;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7551115913477989209)
,p_internal_uid=>7551121227826989214
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_10014
begin
wwv_flow_imp_page.create_page(
 p_id=>10014
,p_name=>'Add Multiple Users - Step 2'
,p_alias=>'ADD-MULTIPLE-USERS-STEP-2'
,p_page_mode=>'MODAL'
,p_step_title=>'Add Multiple Users'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(7551088521587988856)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.a-ListView-item .fa {',
'  color: var(--ut-component-text-muted-color);',
'}',
'',
'.a-ListView-item .u-success-text {',
'  color: var(--ut-palette-success) !important;',
'}'))
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7551087276313988853)
,p_required_patch=>wwv_flow_imp.id(7551085505577988851)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551116010363989209)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7551116355707989209)
,p_name=>'Exceptions'
,p_static_id=>'exceptions'
,p_parent_plug_id=>wwv_flow_imp.id(7551116107367989209)
,p_template=>2667762537863948531
,p_display_sequence=>60
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:is-collapsed:t-Region--noUI:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlightOff'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select c001 username, c002 reason',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_INVALID''',
'order by 1'))
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_INVALID'''))
,p_display_condition_type=>'EXISTS'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>10000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7551123568447989220)
,p_query_column_id=>2
,p_column_alias=>'REASON'
,p_column_display_sequence=>2
,p_column_heading=>'Reason'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7551123133076989219)
,p_query_column_id=>1
,p_column_alias=>'USERNAME'
,p_column_display_sequence=>1
,p_column_heading=>'Username'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551116591567989209)
,p_plug_name=>'Hidden Items'
,p_static_id=>'hidden-items'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551126459208989224)
,p_plug_name=>'No Valid Users Exist - Page Info'
,p_static_id=>'no-valid-users-exist-page-info'
,p_region_template_options=>'#DEFAULT#:margin-bottom-sm'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'<p>No valid new users found</p>'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551116420456989209)
,p_plug_name=>'&P10014_VALID_COUNT. Users to Add'
,p_static_id=>'p10014-valid-count-users-to-add'
,p_parent_plug_id=>wwv_flow_imp.id(7551116107367989209)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlightOff'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct c001 username',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID''',
'order by 1'))
,p_plug_source_type=>'NATIVE_JQM_LIST_VIEW'
,p_plug_query_num_rows=>10000
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'list_view_features', 'ADVANCED_FORMATTING',
  'text_formatting', '&USERNAME!HTML.')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551125703437989223)
,p_plug_name=>'Valid Users Exist - Page Info'
,p_static_id=>'valid-users-exist-page-info'
,p_region_template_options=>'#DEFAULT#:margin-bottom-sm'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'return ''<p>'' ||',
'       apex_lang.message (',
'           ''APEX.FEATURE.ACL.BULK_USER.CREATE_CONFIRM'',',
'           apex_escape.html(:P10014_VALID_COUNT),',
'           apex_escape.html(:P10014_ROLE)',
'       ) ||',
'       ''</p>'';'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7551116107367989209)
,p_plug_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551127598634989225)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7551116010363989209)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(7551128063479989225)
,p_button_id=>wwv_flow_imp.id(7551127598634989225)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551127180978989224)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7551116010363989209)
,p_button_name=>'PREVIOUS'
,p_static_id=>'previous'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'Previous'
,p_button_position=>'PREVIOUS'
,p_button_redirect_url=>'javascript:history.back();'
,p_icon_css_classes=>'fa-chevron-left'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7551116619398989209)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7551116010363989209)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add Users'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_button_condition_type=>'EXISTS'
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551129396501989226)
,p_name=>'P10014_INVALID_COUNT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7551116591567989209)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*)',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551128566938989225)
,p_name=>'P10014_ROLE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7551116591567989209)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select LISTAGG( role_name, '', '')',
'         WITHIN GROUP (ORDER BY role_name) role_name',
'from APEX_APPL_ACL_ROLES',
'where application_id = :APP_ID',
'and instr(:P10013_ROLE, role_id, 1) > 0'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7551128945950989226)
,p_name=>'P10014_VALID_COUNT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7551116591567989209)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*)',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551129711782989227)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Add Users to Access Control List'
,p_static_id=>'add-users-to-access-control-list'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_user_role_ids apex_application_global.vc_arr2;',
'begin',
'    for c in (  select distinct c001 as username, c003 as user_roles',
'                from   apex_collections',
'                where  collection_name = ''ACL_BULK_USER_VALID'' )',
'    loop',
'         l_user_role_ids := apex_util.string_to_table(c.user_roles);',
'         for i in 1..l_user_role_ids.count loop',
'             apex_acl.add_user_role(p_application_id => :APP_ID, p_user_name => c.username, p_role_id => l_user_role_ids(i));',
'         end loop;',
'    end loop;',
'',
'    apex_collection.delete_collection(''ACL_BULK_USER_INVALID'');',
'    apex_collection.delete_collection(''ACL_BULK_USER_VALID'');',
'    :P10013_PRELIM_USERS := null;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7551116619398989209)
,p_process_success_message=>'User(s) added.'
,p_internal_uid=>7551129711782989227
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7551130108485989227)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7551130108485989227
,p_created_on=>wwv_flow_imp.dz('20261024202854Z')
,p_updated_on=>wwv_flow_imp.dz('20261024202854Z')
,p_created_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
,p_updated_by=>'E.CASTANEDAA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/deployment/definition
begin
null;
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
