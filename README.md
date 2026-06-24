# QuickClean

A one-click Windows cleanup tool that silently removes junk files and frees up disk space.

## What it cleans

| Location | Description |
|---|---|
| `%TEMP%` | Current user's temp files |
| `C:\Windows\Temp` | System temp files |
| `C:\Windows\Prefetch` | Windows prefetch cache |
| Recycle Bin | All drives |

## Usage

1. Double-click **QuickClean.exe**
2. Accept the UAC (admin) prompt
3. Wait for the cleanup to finish
4. A summary popup will show the results

## Summary popup

After cleanup, a dialog shows:

- **Items deleted** — number of files/folders successfully removed
- **Skipped (locked)** — files that were in use and could not be deleted
- **Space cleared** — total disk space freed (auto-scales to KB / MB / GB)

## Notes

- Locked files (in use by running processes) are skipped silently — this is normal
- Run it whenever your PC feels sluggish or you want to free up space
- Safe to run at any time; it will never touch your personal files

## Files

| File | Purpose |
|---|---|
| `QuickClean.exe` | The compiled executable — this is what you run |
| `QuickClean.ps1` | Source PowerShell script |
