/* Module 18 | Memory-Performance-Counters
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

SELECT object_name, counter_name, instance_name,
 CASE WHEN counter_name LIKE '%(KB)' THEN cntr_value/1024.0 ELSE cntr_value END AS Counter_Value,
 CASE WHEN counter_name LIKE '%(KB)' THEN 'MB' WHEN counter_name='Page life expectancy' THEN 'Seconds' ELSE 'Count' END AS Unit
FROM sys.dm_os_performance_counters
WHERE counter_name IN ('Total Server Memory (KB)','Target Server Memory (KB)',
 'Memory Grants Pending','Memory Grants Outstanding','Granted Workspace Memory (KB)',
 'Maximum Workspace Memory (KB)','Page life expectancy')
ORDER BY counter_name, instance_name;
