# 18 - Memory Pressure Analysis

## Purpose
Assess SQL Server and Windows memory pressure before approving additional RAM. Independent SSMS scripts; no permanent objects, configuration changes, cache clearing or restarts.

## Requirements and safety
Designed for SQL Server 2016–2022 on Windows (standalone and AG replicas). Run on each affected instance. Most DMVs require VIEW SERVER STATE (2016–2019) or VIEW SERVER PERFORMANCE STATE (2022); error-log and DBCC permissions differ. Use approved DBA access. Scripts are statically reviewed, not executed against a live SQL Server. Test first. Cache scans and log scans may add overhead; skip optional scripts on distressed servers. Query texts and server names are sensitive; do not commit outputs.

## Scripts

| File | Purpose |
|---|---|
| 00-Memory-Pressure-Quick-Check.sql | Combined core snapshot (01–07 and 09) |
| 01-OS-Memory.sql | OS Memory |
| 02-Memory-Configuration.sql | Memory Configuration |
| 03-SQL-Process-Memory.sql | SQL Process Memory |
| 04-Memory-Performance-Counters.sql | Memory Performance Counters |
| 05-Memory-Wait-Statistics.sql | Memory Wait Statistics |
| 06-Active-Query-Memory-Grants.sql | Active Query Memory Grants |
| 07-Memory-Clerks.sql | Memory Clerks |
| 08-Memory-Error-Log.sql | Memory Error Log |
| 09-Query-Resource-Semaphores.sql | Query Resource Semaphores |
| 10-Cached-Query-Memory-Grants.sql | Cached Query Memory Grants |
| 11-Plan-Cache-Memory.sql | Plan Cache Memory |
| 12-DBCC-Memory-Status.sql | DBCC Memory Status |

## Execution order
Run 00 during the incident; repeat at 5–15 minute intervals and compare with normal workload. Use 08 and 10–12 selectively. Waits are cumulative and may reset; compare deltas only across the same startup/reset interval. Query grant snapshots are transient; cached grants disappear on eviction or restart. Max granted and max used can refer to different executions. Current unused grant is not proof of overgrant.

## Decision guide
- Low OS available memory (e.g. persistently below 5–10%) is an investigation signal, not a universal threshold. Check paging and OS low-memory flags.
- SQL Server using most of its configured memory can be normal. Max server memory does not cap all process allocations. Leave room for Windows, agents and other instances.
- Sustained Memory Grants Pending, semaphore waiters and rising RESOURCE_SEMAPHORE waits warrant investigation of query plans, estimates, indexes, statistics and resource pool limits.
- PLE must be compared with the server and NUMA-node baseline; no universal 300-second rule.
- PAGEIOLATCH waits may reflect storage latency or excessive reads rather than memory shortage.
- Confirm sustained pressure after configuration/workload review before approving RAM. In urgent incidents capacity relief may be appropriate in parallel with tuning.

## Infrastructure evidence
Request 7-day trends for installed RAM, available memory, paging, process working set/private bytes, hypervisor ballooning/swapping, current/proposed allocation, incident time and application impact. Compare SQL snapshots at the same time. After any approved increase, review max server memory separately and validate performance and pressure indicators again.

## References
- https://learn.microsoft.com/en-us/troubleshoot/sql/database-engine/performance/troubleshoot-memory-issues
- https://learn.microsoft.com/en-us/troubleshoot/sql/database-engine/performance/troubleshoot-memory-grant-issues
