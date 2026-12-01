/* Module 18 | Memory-Clerks
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

SELECT TOP (20) type AS Memory_Clerk, SUM(pages_kb)/1024.0 AS Pages_MB,
 SUM(virtual_memory_committed_kb)/1024.0 AS Virtual_Committed_MB,
 SUM(shared_memory_committed_kb)/1024.0 AS Shared_Committed_MB
FROM sys.dm_os_memory_clerks GROUP BY type ORDER BY SUM(pages_kb) DESC;
