# HD Optimizer

A lightweight Windows optimization tool built with Batch scripts (`.bat`). HD Optimizer allows users to disable selected Windows background services and features that may consume system resources.

## Features

The optimization script includes:

- **SysMain (Superfetch):** Disables the SysMain service.
- **Windows Search:** Disables Windows Search indexing.
- **Windows Telemetry:** Disables selected telemetry services.
- **Delivery Optimization:** Disables peer-to-peer download sharing.
- **Hibernation:** Disables hibernation and removes `hiberfil.sys`.

## Files

| File | Description |
|---|---|
| `Optimization.bat` | Applies the Windows optimizations. |
| `Reverse.bat` | Restores selected Windows settings. |

## Requirements

- Windows 10 or Windows 11.
- Administrator privileges.
- No additional software required.

## Installation & Usage

1. Download or clone this repository.
2. Extract the files if downloaded as a ZIP archive.
3. Right-click the desired `.bat` file.
4. Select **Run as administrator**.

### Optimization

Run `Optimization.bat` to apply the selected optimizations.

### Reversal

Run `Reverse.bat` to restore selected Windows settings.

## Portability

**No installation required!**

Both scripts are fully portable and can be executed directly from any folder on your computer, including Downloads, Desktop, external drives, or USB devices.

There is no need to move the files to a specific Windows directory.

## Important Notes

- Some Windows services and features may be useful depending on your system and usage.
- Disabling Windows Search affects file indexing and may make searches slower.
- Disabling SysMain may not improve performance on every computer.
- The reversal script restores selected settings but does not recreate services deleted by the optimization script.
- A system restart is recommended after applying changes.

**Use at your own risk. Review the scripts before execution.**

## License

This project is licensed under the MIT License.
