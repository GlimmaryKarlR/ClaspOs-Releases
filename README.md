# ClaspOS Official Standalone Releases

Public distribution repository for **ClaspOS** standalone workstation binaries and verified cryptographic checksums.

> **Source Code Notice**: ClaspOS source code is proprietary and private. This repository contains official release documentation, SHA-256 verification hashes, and direct download links to GitHub Release assets.

---

## Latest Release: v0.7.2

### Direct Download Links (GitHub Releases):

* **Windows 10 / 11 (x64)**: [`ClaspOs-0.7.2-windows.exe`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.2/ClaspOs-0.7.2-windows.exe)
* **macOS (Apple Silicon M1 / M2 / M3 / M4)**: [`ClaspOs-0.7.2-mac-applesilicon.dmg`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.2/ClaspOs-0.7.2-mac-applesilicon.dmg)
* **macOS (Intel Core x86_64)**: [`ClaspOs-0.7.2-mac-intel.dmg`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.2/ClaspOs-0.7.2-mac-intel.dmg)
* **macOS (Universal - Both M-Series & Intel)**: [`ClaspOs-0.7.2-mac-universal.dmg`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.2/ClaspOs-0.7.2-mac-universal.dmg)
* **Linux (Ubuntu, Debian, Fedora, Arch)**: [`ClaspOs-0.7.2-linux.AppImage`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.2/ClaspOs-0.7.2-linux.AppImage)

---

### Verified SHA-256 Checksums (v0.7.2)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.7.2-windows.exe` | 90.13 MB | `d7cc456af9239721ef7f498e719a9d7fa61367b0fb12b47e817eaf936d626cec` |
| `ClaspOs-0.7.2-mac-applesilicon.dmg` | 104.12 MB | `5df14250081b5903660b92ee369662284918d95d136d2a18e97041c252822fd1` |
| `ClaspOs-0.7.2-mac-intel.dmg` | 108.32 MB | `8b7cca48a90fe4c14645346f49d017e245d091dad98eaf6b60c3944b20ca5332` |
| `ClaspOs-0.7.2-linux.AppImage` | 115.38 MB | `6ab5ce3c589d7f5f3d5604e49104c49736dfeadc8263bf65dfd5168b10c3dd64` |
| `ClaspOs-0.7.2-mac-universal.dmg` | 181.17 MB | `05c0590557bc5c7366067a95cf779c37eb5498cfffc65feb6ffcba23b2101162` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`


---

## Integrity Verification Guide

To verify your downloaded binary matches the official build byte-for-byte before running:

### macOS / Linux
```bash
# Test specific binary:
shasum -a 256 ClaspOs-0.7.2-mac-applesilicon.dmg

# Or verify entire SHA256SUMS file:
sha256sum -c SHA256SUMS.txt
```

### Windows (PowerShell)
```powershell
Get-FileHash .\ClaspOs-0.7.2-windows.exe -Algorithm SHA256
```

### Windows (Command Prompt)
```cmd
certutil -hashfile ClaspOs-0.7.2-windows.exe SHA256
```
