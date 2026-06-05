-- Funciones
-- Proyecto: IVDUE
-- Ejecutar desde SQL*Plus/SQLcl con APP_SCHEMA definido en 00_run_all.sql

PROMPT Function TIENE_ROL_SQL
CREATE OR REPLACE FUNCTION "&&APP_SCHEMA"."TIENE_ROL_SQL" (p_user VARCHAR2, p_roles VARCHAR2)
RETURN NUMBER
IS
BEGIN
    IF IV_AUTHZ_PKG.tiene_rol(p_user, p_roles) THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END;
/

