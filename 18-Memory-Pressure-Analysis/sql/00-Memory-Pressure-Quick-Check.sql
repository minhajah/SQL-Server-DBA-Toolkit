/* Quick check: no persistent changes. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;
PRINT N'01-OS-Memory';
SELECT total_physical_memory_kb/1024.0 AS Total_RAM_MB,
 available_physical_memory_kb/1024.0 AS Available_RAM_MB,
 100.0*available_physical_memory_kb/NULLIF(total_physical_memory_kb,0) AS Available_Pct,
 total_page_file_kb/1024.0 AS Commit_Limit_MB,
 available_page_file_kb/1024.0 AS Available_Commit_MB,
 system_low_memory_signal_state, system_memory_state_desc
FROM sys.dm_os_sys_memory;

PRINT N'02-Memory-Configuration';
SELECT name, value AS Configured_Value, value_in_use AS Running_Value
FROM sys.configurations WHERE name IN ('min server memory (MB)',
 'max server memory (MB)','max degree of parallelism','min memory per query (KB)','query wait (s)');

PRINT N'03-SQL-Process-Memory';
SELECT physical_memory_in_use_kb/1024.0 AS SQL_Memory_MB,
 locked_page_allocations_kb/1024.0 AS Locked_Pages_MB,
 large_page_allocations_kb/1024.0 AS Large_Pages_MB,
 memory_utilization_percentage, available_commit_limit_kb/1024.0 AS Available_Commit_MB,
 page_fault_count, process_physical_memory_low, process_virtual_memory_low
FROM sys.dm_os_process_memory;

PRINT N'04-Memory-Performance-Counters';
SELECT object_name, counter_name, instance_name,
 CASE WHEN counter_name LIKE '%(KB)' THEN cntr_value/1024.0 ELSE cntr_value END AS Counter_Value,
 CASE WHEN counter_name LIKE '%(KB)' THEN 'MB' WHEN counter_name='Page life expectancy' THEN 'Seconds' ELSE 'Count' END AS Unit
FROM sys.dm_os_performance_counters
WHERE counter_name IN ('Total Server Memory (KB)','Target Server Memory (KB)',
 'Memory Grants Pending','Memory Grants Outstanding','Granted Workspace Memory (KB)',
 'Maximum Workspace Memory (KB)','Page life expectancy')
ORDER BY counter_name, instance_name;

PRINT N'05-Memory-Wait-Statistics';
-- Cumulative since startup or last reset. Save two snapshots and compare deltas.
SELECT sqlserver_start_time FROM sys.dm_os_sys_info;
SELECT wait_type, waiting_tasks_count, wait_time_ms, signal_wait_time_ms,
 wait_time_ms*1.0/NULLIF(waiting_tasks_count,0) AS Avg_Wait_MS
FROM sys.dm_os_wait_stats WHERE wait_type IN ('RESOURCE_SEMAPHORE',
 'RESOURCE_SEMAPHORE_QUERY_COMPILE','MEMORY_ALLOCATION_EXT','CMEMTHREAD',
 'PAGEIOLATCH_SH','PAGEIOLATCH_EX') ORDER BY wait_time_ms DESC;

PRINT N'06-Active-Query-Memory-Grants';
SELECT TOP (20) mg.session_id, mg.request_id, DB_NAME(r.database_id) AS DatabaseName,
 r.status, r.wait_type, mg.requested_memory_kb/1024.0 AS Requested_MB,
 mg.granted_memory_kb/1024.0 AS Granted_MB, mg.required_memory_kb/1024.0 AS Required_MB,
 mg.used_memory_kb/1024.0 AS Used_MB, mg.max_used_memory_kb/1024.0 AS Max_Used_MB,
 mg.wait_time_ms, mg.dop, mg.request_time, mg.grant_time, st.text AS SQL_Text
FROM sys.dm_exec_query_memory_grants AS mg
LEFT JOIN sys.dm_exec_requests AS r ON mg.session_id=r.session_id AND mg.request_id=r.request_id
OUTER APPLY sys.dm_exec_sql_text(mg.sql_handle) AS st
ORDER BY CASE WHEN mg.grant_time IS NULL THEN 0 ELSE 1 END, mg.requested_memory_kb DESC;

PRINT N'07-Memory-Clerks';
SELECT TOP (20) type AS Memory_Clerk, SUM(pages_kb)/1024.0 AS Pages_MB,
 SUM(virtual_memory_committed_kb)/1024.0 AS Virtual_Committed_MB,
 SUM(shared_memory_committed_kb)/1024.0 AS Shared_Committed_MB
FROM sys.dm_os_memory_clerks GROUP BY type ORDER BY SUM(pages_kb) DESC;

PRINT N'09-Query-Resource-Semaphores';
SELECT pool_id, resource_semaphore_id, target_memory_kb/1024.0 AS Target_MB,
 available_memory_kb/1024.0 AS Available_MB, granted_memory_kb/1024.0 AS Granted_MB,
 used_memory_kb/1024.0 AS Used_MB, grantee_count, waiter_count, timeout_error_count,
 forced_grant_count FROM sys.dm_exec_query_resource_semaphores;
