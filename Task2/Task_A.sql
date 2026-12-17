CONNECT system

SELECT file_name FROM dba_data_files;

CREATE TABLESPACE school_ts

DATAFILE 'C:\ORACLEXE\ORADATA\XE\SCHOOL.DBF'

SIZE 50M;

SELECT tablespace_name FROM dba_tablespaces;

CREATE USER school_user

IDENTIFIED BY &school_password

DEFAULT TABLESPACE school_ts

TEMPORARY TABLESPACE temp

QUOTA 20M ON school_ts;

SELECT username, account_status, default_tablespace

FROM dba_users

WHERE username = 'SCHOOL_USER';

CREATE ROLE school_role;

GRANT CREATE SESSION,

      CREATE TABLE,

      CREATE VIEW

TO school_role;

GRANT school_role TO school_user;

SELECT grantee, granted_role

FROM dba_role_privs

WHERE grantee = 'SCHOOL_USER';

ALTER SYSTEM SET RESOURCE_LIMIT = TRUE;

CREATE PROFILE school_profile LIMIT

SESSIONS_PER_USER 2

FAILED_LOGIN_ATTEMPTS 3;

ALTER USER school_user

PROFILE school_profile;

SELECT username, profile

FROM dba_users

WHERE username = 'SCHOOL_USER';

ALTER USER school_user ACCOUNT LOCK;

ALTER USER school_user ACCOUNT UNLOCK;
 
