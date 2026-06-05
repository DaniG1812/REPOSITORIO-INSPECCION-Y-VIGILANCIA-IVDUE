-- Paquetes - cuerpos
-- Proyecto: IVDUE
-- Ejecutar desde SQL*Plus/SQLcl con APP_SCHEMA definido en 00_run_all.sql

PROMPT Package Body IV_AUTH_PKG
CREATE OR REPLACE PACKAGE BODY "&&APP_SCHEMA"."IV_AUTH_PKG" AS

    FUNCTION generar_salt RETURN VARCHAR2 IS
    BEGIN
        RETURN RAWTOHEX(SYS_GUID());
    END generar_salt;

    FUNCTION hash_password(
        p_password IN VARCHAR2,
        p_salt     IN VARCHAR2
    ) RETURN VARCHAR2 IS
        l_hash RAW(32);
    BEGIN
      l_hash := DBMS_CRYPTO.HASH(
              UTL_I18N.STRING_TO_RAW(p_salt || p_password, 'AL32UTF8'),
              DBMS_CRYPTO.HASH_SH1
          );

        RETURN RAWTOHEX(l_hash);
    END hash_password;

    FUNCTION autenticar(
        p_username IN VARCHAR2,
        p_password IN VARCHAR2
    ) RETURN BOOLEAN IS
        l_salt       IVDUE.IV_USUARIO.PASSWORD_SALT%TYPE;
        l_hash_guard IVDUE.IV_USUARIO.PASSWORD_HASH%TYPE;
        l_hash_calc  VARCHAR2(64);
        l_estado     IVDUE.IV_USUARIO.ESTADO%TYPE;
    BEGIN
        SELECT password_salt,
               password_hash,
               estado
          INTO l_salt,
               l_hash_guard,
               l_estado
          FROM &&APP_SCHEMA.IV_USUARIO
         WHERE UPPER(correo) = UPPER(p_username);

        IF l_estado <> 'ACTIVO' THEN
            APEX_UTIL.SET_CUSTOM_AUTH_STATUS('USUARIO_INACTIVO');
            RETURN FALSE;
        END IF;

        l_hash_calc := hash_password(p_password, l_salt);

        IF l_hash_calc = l_hash_guard THEN
            APEX_UTIL.SET_CUSTOM_AUTH_STATUS('LOGIN_OK');
            RETURN TRUE;
        ELSE
            APEX_UTIL.SET_CUSTOM_AUTH_STATUS('PASSWORD_INVALIDO');
            RETURN FALSE;
        END IF;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            APEX_UTIL.SET_CUSTOM_AUTH_STATUS('USUARIO_NO_EXISTE');
            RETURN FALSE;
        WHEN OTHERS THEN
            APEX_UTIL.SET_CUSTOM_AUTH_STATUS('ERROR: ' || SQLERRM);
            RETURN FALSE;
    END autenticar;

END IV_AUTH_PKG;
/

PROMPT Package Body IV_AUTHZ_PKG
CREATE OR REPLACE PACKAGE BODY "&&APP_SCHEMA"."IV_AUTHZ_PKG" as

    function tiene_rol(
        p_username in varchar2,
        p_roles    in varchar2
    ) return boolean is
        v_count number;
    begin
        select count(*)
          into v_count
          from IV_USUARIO u
          join IV_ROL r
            on r.ID_ROL = u.ID_ROL
         where (
                  upper(u.CORREO) = upper(p_username)
               or upper(u.NOMBRE) = upper(p_username)
               )
           and u.ESTADO = 'ACTIVO'
           and r.ACTIVO = 'S'
           and instr(
                 ':' || upper(p_roles) || ':',
                 ':' || upper(r.NOMBRE) || ':'
               ) > 0;

        return v_count > 0;

    exception
        when others then
            return false;
    end tiene_rol;

end IV_AUTHZ_PKG;
/

