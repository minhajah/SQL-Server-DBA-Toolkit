/* Module 18 | SQL-Process-Memory
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

SELECT physical_memory_in_use_kb/1024.0 AS SQL_Memory_MB,
 locked_page_allocations_kb/1024.0 AS Locked_Pages_MB,
 large_page_allocations_kb/1024.0 AS Large_Pages_MB,
 memory_utilization_percentage, available_commit_limit_kb/1024.0 AS Available_Commit_MB,
 page_fault_count, process_physical_memory_low, process_virtual_memory_low
FROM sys.dm_os_process_memory;
