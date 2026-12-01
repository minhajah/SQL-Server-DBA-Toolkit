/* Module 18 | Memory-Configuration
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

SELECT name, value AS Configured_Value, value_in_use AS Running_Value
FROM sys.configurations WHERE name IN ('min server memory (MB)',
 'max server memory (MB)','max degree of parallelism','min memory per query (KB)','query wait (s)');
