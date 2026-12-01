# ClaspOS Official Standalone Releases

Public distribution repository for **ClaspOS** standalone workstation binaries and verified cryptographic checksums.

> **Source Code Notice**: ClaspOS source code is proprietary and private. This repository contains official release documentation, SHA-256 verification hashes, and direct download links to GitHub Release assets.

---

## Latest Release: v0.7.3

### Direct Download Links (GitHub Releases):

* **Windows 10 / 11 (x64)**: [`ClaspOs-0.7.3-windows.exe`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.3/ClaspOs-0.7.3-windows.exe)
* **macOS (Apple Silicon M1 / M2 / M3 / M4)**: [`ClaspOs-0.7.3-mac-applesilicon.dmg`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.3/ClaspOs-0.7.3-mac-applesilicon.dmg)
* **macOS (Intel Core x86_64)**: [`ClaspOs-0.7.3-mac-intel.dmg`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.3/ClaspOs-0.7.3-mac-intel.dmg)
* **macOS (Universal - Both M-Series & Intel)**: [`ClaspOs-0.7.3-mac-universal.dmg`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.3/ClaspOs-0.7.3-mac-universal.dmg)
* **Linux (Ubuntu, Debian, Fedora, Arch)**: [`ClaspOs-0.7.3-linux.AppImage`](https://github.com/GlimmaryKarlR/ClaspOs-Releases/releases/download/v0.7.3/ClaspOs-0.7.3-linux.AppImage)

---

### Verified SHA-256 Checksums (v0.7.3)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.7.3-windows.exe` | 90.21 MB | `804e05deee55688bb8c44df672a243e95051e7b34ee0be7ad25d7c67cee7525b` |
| `ClaspOs-0.7.3-mac-applesilicon.dmg` | 104.18 MB | `b0f428d1e8feefc880e3fa3601b64e247d66f4c9c3dad602ad606473067d3d29` |
| `ClaspOs-0.7.3-mac-intel.dmg` | 108.44 MB | `b2926c852c9a52f25d8fa0280de10887d2f18c9fe68c1c8537762d2cc6ffd1b0` |
| `ClaspOs-0.7.3-linux.AppImage` | 115.47 MB | `5f49111e51673e788723368a1851126cb37afb513bd8c5000a6975ff315212fd` |
| `ClaspOs-0.7.3-mac-universal.dmg` | 181.26 MB | `d144570e784c27f636ed0fb6111c0be2db897e6d056b13f3874394ad0a7d5b38` |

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
shasum -a 256 ClaspOs-0.7.3-mac-applesilicon.dmg

# Or verify entire SHA256SUMS file:
sha256sum -c SHA256SUMS.txt
```

### Windows (PowerShell)
```powershell
Get-FileHash .\ClaspOs-0.7.3-windows.exe -Algorithm SHA256
```

### Windows (Command Prompt)
```cmd
certutil -hashfile ClaspOs-0.7.3-windows.exe SHA256
```
