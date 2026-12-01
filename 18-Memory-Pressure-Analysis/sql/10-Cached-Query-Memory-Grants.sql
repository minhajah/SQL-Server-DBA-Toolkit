/* Module 18 | Cached-Query-Memory-Grants
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

-- SQL Server 2016+. Cached completed executions only; history is not durable.
SELECT TOP (20) qs.execution_count, qs.last_execution_time,
 qs.max_grant_kb/1024.0 AS Max_Grant_MB, qs.max_used_grant_kb/1024.0 AS Max_Used_Grant_MB,
 qs.last_grant_kb/1024.0 AS Last_Grant_MB, qs.last_used_grant_kb/1024.0 AS Last_Used_Grant_MB,
 qs.total_grant_kb/1024.0/NULLIF(qs.execution_count,0) AS Avg_Grant_MB,
 SUBSTRING(st.text, qs.statement_start_offset/2+1,
 (CASE WHEN qs.statement_end_offset=-1 THEN DATALENGTH(st.text) ELSE qs.statement_end_offset END-qs.statement_start_offset)/2+1) AS Statement_Text
FROM sys.dm_exec_query_stats AS qs OUTER APPLY sys.dm_exec_sql_text(qs.sql_handle) AS st
ORDER BY qs.max_grant_kb DESC;
