# ClaspOS Official Standalone Releases

Public distribution repository for **ClaspOS** standalone workstation binaries and verified cryptographic checksums.

> **Source Code Notice**: ClaspOS source code is proprietary and private. This repository contains official release documentation, SHA-256 verification hashes, and direct download links to GitHub Release assets.

---

## Latest Release: v0.7.4

### Direct Download Links (GitHub Releases):

* **Windows 10 / 11 (x64)**: [`ClaspOs-0.7.4-windows.exe`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.4/ClaspOs-0.7.4-windows.exe)
* **macOS (Apple Silicon M1 / M2 / M3 / M4)**: [`ClaspOs-0.7.4-mac-applesilicon.dmg`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.4/ClaspOs-0.7.4-mac-applesilicon.dmg)
* **macOS (Intel Core x86_64)**: [`ClaspOs-0.7.4-mac-intel.dmg`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.4/ClaspOs-0.7.4-mac-intel.dmg)
* **macOS (Universal - Both M-Series & Intel)**: [`ClaspOs-0.7.4-mac-universal.dmg`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.4/ClaspOs-0.7.4-mac-universal.dmg)
* **Linux (Ubuntu, Debian, Fedora, Arch)**: [`ClaspOs-0.7.4-linux.AppImage`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.4/ClaspOs-0.7.4-linux.AppImage)

---

### Verified SHA-256 Checksums (v0.7.4)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.7.4-windows.exe` | 90.24 MB | `658ae47a23a11874f9c19f46d293acc1618103caf433d822e65bf0dc10bd822d` |
| `ClaspOs-0.7.4-mac-applesilicon.dmg` | 104.28 MB | `08b9485279bb7eef6a8d4bac9f0e69d39313e9654aab0480f319f40ecea25703` |
| `ClaspOs-0.7.4-mac-intel.dmg` | 108.46 MB | `98d3a2cf74bf9a7149f85882be705937cdd582923de8389ab0420613c0896d7e` |
| `ClaspOs-0.7.4-linux.AppImage` | 115.52 MB | `a04149a9fb5c8764c64077160dae8003d263cb96b876ee1c363a9ddd502404d4` |
| `ClaspOs-0.7.4-mac-universal.dmg` | 181.33 MB | `e5b037f97b78c7e03ad431b301b3499e028793c37882da33e139e98e2826586a` |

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
shasum -a 256 ClaspOs-0.7.4-mac-applesilicon.dmg

# Or verify entire SHA256SUMS file:
sha256sum -c SHA256SUMS.txt
```

### Windows (PowerShell)
```powershell
Get-FileHash .\ClaspOs-0.7.4-windows.exe -Algorithm SHA256
```

### Windows (Command Prompt)
```cmd
certutil -hashfile ClaspOs-0.7.4-windows.exe SHA256
```
