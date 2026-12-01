/* Module 18 | DBCC-Memory-Status
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

-- Optional deep diagnostic; verbose output. Run only when needed.
DBCC MEMORYSTATUS;
