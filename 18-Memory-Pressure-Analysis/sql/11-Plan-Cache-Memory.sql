/* Module 18 | Plan-Cache-Memory
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

SELECT objtype, cacheobjtype, COUNT_BIG(*) AS Plan_Count,
 SUM(CONVERT(bigint,size_in_bytes))/1048576.0 AS Cache_MB,
 SUM(CASE WHEN usecounts=1 THEN CONVERT(bigint,size_in_bytes) ELSE 0 END)/1048576.0 AS Single_Use_MB
FROM sys.dm_exec_cached_plans GROUP BY objtype, cacheobjtype
ORDER BY SUM(CONVERT(bigint,size_in_bytes)) DESC;
