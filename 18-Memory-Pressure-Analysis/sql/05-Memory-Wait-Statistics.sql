/* Module 18 | Memory-Wait-Statistics
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

-- Cumulative since startup or last reset. Save two snapshots and compare deltas.
SELECT sqlserver_start_time FROM sys.dm_os_sys_info;
SELECT wait_type, waiting_tasks_count, wait_time_ms, signal_wait_time_ms,
 wait_time_ms*1.0/NULLIF(waiting_tasks_count,0) AS Avg_Wait_MS
FROM sys.dm_os_wait_stats WHERE wait_type IN ('RESOURCE_SEMAPHORE',
 'RESOURCE_SEMAPHORE_QUERY_COMPILE','MEMORY_ALLOCATION_EXT','CMEMTHREAD',
 'PAGEIOLATCH_SH','PAGEIOLATCH_EX') ORDER BY wait_time_ms DESC;
