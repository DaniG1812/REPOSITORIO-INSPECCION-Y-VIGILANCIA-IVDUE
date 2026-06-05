-- Paquetes - especificacion
-- Proyecto: IVDUE
-- Ejecutar desde SQL*Plus/SQLcl con APP_SCHEMA definido en 00_run_all.sql

PROMPT Package IV_AUTH_PKG
CREATE OR REPLACE PACKAGE "&&APP_SCHEMA"."IV_AUTH_PKG" AS

    FUNCTION generar_salt RETURN VARCHAR2;

    FUNCTION hash_password(
        p_password IN VARCHAR2,
        p_salt     IN VARCHAR2
    ) RETURN VARCHAR2;

    FUNCTION autenticar(
        p_username IN VARCHAR2,
        p_password IN VARCHAR2
    ) RETURN BOOLEAN;

END IV_AUTH_PKG;
/

PROMPT Package IV_AUTHZ_PKG
CREATE OR REPLACE PACKAGE "&&APP_SCHEMA"."IV_AUTHZ_PKG" as
    function tiene_rol(
        p_username in varchar2,
        p_roles    in varchar2
    ) return boolean;
end IV_AUTHZ_PKG;
/

