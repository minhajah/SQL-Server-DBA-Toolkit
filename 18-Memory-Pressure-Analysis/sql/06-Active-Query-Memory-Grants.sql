/* Module 18 | Active-Query-Memory-Grants
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

SELECT TOP (20) mg.session_id, mg.request_id, DB_NAME(r.database_id) AS DatabaseName,
 r.status, r.wait_type, mg.requested_memory_kb/1024.0 AS Requested_MB,
 mg.granted_memory_kb/1024.0 AS Granted_MB, mg.required_memory_kb/1024.0 AS Required_MB,
 mg.used_memory_kb/1024.0 AS Used_MB, mg.max_used_memory_kb/1024.0 AS Max_Used_MB,
 mg.wait_time_ms, mg.dop, mg.request_time, mg.grant_time, st.text AS SQL_Text
FROM sys.dm_exec_query_memory_grants AS mg
LEFT JOIN sys.dm_exec_requests AS r ON mg.session_id=r.session_id AND mg.request_id=r.request_id
OUTER APPLY sys.dm_exec_sql_text(mg.sql_handle) AS st
ORDER BY CASE WHEN mg.grant_time IS NULL THEN 0 ELSE 1 END, mg.requested_memory_kb DESC;
