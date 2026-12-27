
# Windows Disk Space Analysis

## Overview

This module contains PowerShell scripts to investigate disk-space consumption on Windows Servers hosting SQL Server workloads.

It helps DBAs identify folders and individual files consuming significant disk space during capacity investigations and troubleshooting activities.

## Folder Structure

```text
19-Windows-Disk-Space-Analysis/
│
├── README.md
│
└── powershell/
    ├── 01-Get-Largest-Folders.ps1
    └── 02-Get-Largest-Files.ps1
```

## Scripts

### 01 - Get Largest Folders

Identifies folders consuming the most disk space within a specified drive.

**Usage:**

```powershell
.\01-Get-Largest-Folders.ps1 -Path "C:\" -Top 20
```

**Parameters:**

| Parameter | Description | Default |
|---|---|---|
| Path | Drive or directory to scan | C:\ |
| Top | Number of largest folders to display | 20 |

### 02 - Get Largest Files

Identifies the largest individual files within a specified drive or directory.

**Usage:**

```powershell
.\02-Get-Largest-Files.ps1 -Path "C:\" -Top 30
```

**Parameters:**

| Parameter | Description | Default |
|---|---|---|
| Path | Drive or directory to scan | C:\ |
| Top | Number of largest files to display | 30 |

## Common DBA Investigation Areas

When investigating unexpected disk-space growth, consider checking:

- SQL Server backup files (.bak, .trn)
- SQL Server database files (.mdf, .ndf, .ldf)
- SQL Server ERRORLOG and archived logs
- Windows temporary folders
- Application log directories
- Backup application directories
- Windows update and system temporary files

## Requirements

- Windows Server
- Windows PowerShell 5.1 or later
- Appropriate permissions to access directories
- Administrator privileges recommended for better visibility

## Recommended Investigation Workflow

1. Identify the drive experiencing unexpected disk-space growth.
2. Run the largest-folder analysis.
3. Identify the folders consuming the most space.
4. Run the largest-file analysis against the identified folders.
5. Review file extensions, ownership and last-modified timestamps.
6. Identify the application or service responsible for the storage consumption.
7. Coordinate with the respective application or infrastructure team before performing cleanup activities.

## Important Notes

- These scripts are intended for read-only investigation.
- No files are deleted or modified.
- Access-denied directories may be skipped.
- Large drives may require additional execution time.
- Reparse points and junctions should be handled carefully to avoid duplicate reporting.
- Review file ownership, application dependencies and retention requirements before removing or moving files.
- Folder sizes represent scanned file sizes and may differ from Windows Explorer due to permissions, filesystem allocation and other factors.

## Purpose

To provide SQL Server DBAs with practical Windows Server disk-space investigation utilities for troubleshooting unexpected storage growth and supporting capacity planning.

