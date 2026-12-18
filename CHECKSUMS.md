### Verified SHA-256 Checksums (v0.8.6)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.8.6-windows.exe` | 90.63 MB | `8df8ada047161ca440e9b79576b298e23e1f6e045f43f14571778fc119f82acb` |
| `ClaspOs-0.8.6-mac-applesilicon.dmg` | 104.75 MB | `16af55dc7471f3a9bd204d0b910f3a92d30f4b4ff65e6368eb5c26a08cd44ff4` |
| `ClaspOs-0.8.6-mac-intel.dmg` | 108.97 MB | `8d9e4b649ddc6111c0420ea77908c5936d6d7ebb1786a0f42a7bd5bf6930bf08` |
| `ClaspOs-0.8.6-linux.AppImage` | 116.02 MB | `a16dbd7010a8cc192d7dad94668a55ffd1db7a9faba300dd1580a2c12e3ab7fb` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
