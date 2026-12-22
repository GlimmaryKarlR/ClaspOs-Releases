### Verified SHA-256 Checksums (v0.9.3)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.9.3-windows.exe` | 90.67 MB | `b17449292ded35ab53cce480c92784f5347e2d3d85113bc94b4560548f0c9e1d` |
| `ClaspOs-0.9.3-mac-applesilicon.dmg` | 104.79 MB | `e96b41f246582d56c27a28fcaf7ba36364a907b1c22ea736868bf0da46044b70` |
| `ClaspOs-0.9.3-mac-intel.dmg` | 109.00 MB | `7ca66324cc3bc6fee9ae9d7931d5e2cedf99c62f1b321270be88136c0dcef636` |
| `ClaspOs-0.9.3-linux.AppImage` | 116.06 MB | `7673798d8caaffcd126d4408176172a201e1f944b3fe0a3353de8a4438c8b781` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
