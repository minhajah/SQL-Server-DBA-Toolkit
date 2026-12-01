/* Module 18 | Query-Resource-Semaphores
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

SELECT pool_id, resource_semaphore_id, target_memory_kb/1024.0 AS Target_MB,
 available_memory_kb/1024.0 AS Available_MB, granted_memory_kb/1024.0 AS Granted_MB,
 used_memory_kb/1024.0 AS Used_MB, grantee_count, waiter_count, timeout_error_count,
 forced_grant_count FROM sys.dm_exec_query_resource_semaphores;
