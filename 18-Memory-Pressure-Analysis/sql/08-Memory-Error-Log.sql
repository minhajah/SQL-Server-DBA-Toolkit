/* Module 18 | Memory-Error-Log
   Diagnostic only. Review and test before production.
   Never publish production output or SQL text. */
USE master;
SET NOCOUNT ON;
SELECT @@SERVERNAME AS ServerName, SYSDATETIMEOFFSET() AS CaptureTime;

-- Optional: log scans may be expensive when error logs are large.
-- Change archive number from 0 to 1, 2, etc. for previous logs.
DECLARE @Archive int=0;
EXEC master.dbo.sp_readerrorlog @Archive, 1, N'insufficient memory';
EXEC master.dbo.sp_readerrorlog @Archive, 1, N'memory pressure';
EXEC master.dbo.sp_readerrorlog @Archive, 1, N'paged out';
EXEC master.dbo.sp_readerrorlog @Archive, 1, N'Error: 701,';
EXEC master.dbo.sp_readerrorlog @Archive, 1, N'Error: 8645,';
EXEC master.dbo.sp_readerrorlog @Archive, 1, N'Error: 17890,';
