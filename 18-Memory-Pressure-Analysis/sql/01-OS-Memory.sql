/* Module 18 | OS-Memory
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

SELECT total_physical_memory_kb/1024.0 AS Total_RAM_MB,
 available_physical_memory_kb/1024.0 AS Available_RAM_MB,
 100.0*available_physical_memory_kb/NULLIF(total_physical_memory_kb,0) AS Available_Pct,
 total_page_file_kb/1024.0 AS Commit_Limit_MB,
 available_page_file_kb/1024.0 AS Available_Commit_MB,
 system_low_memory_signal_state, system_memory_state_desc
FROM sys.dm_os_sys_memory;
