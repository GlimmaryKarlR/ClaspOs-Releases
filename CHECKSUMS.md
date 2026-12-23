### Verified SHA-256 Checksums (v0.9.6)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.9.6-windows.exe` | 90.68 MB | `9cc4f265488b6fe309bee794b37f344962244854d2999887e31eb285149b918e` |
| `ClaspOs-0.9.6-mac-applesilicon.dmg` | 104.82 MB | `1ed512f59c8268546adaee39684543e59c6429978e9e566e187bfe30462210b5` |
| `ClaspOs-0.9.6-mac-intel.dmg` | 109.02 MB | `60641e2afd76e9a197048e1945b217e681fe209ba0b6a2f98b95ecc1d01ae4e1` |
| `ClaspOs-0.9.6-linux.AppImage` | 116.06 MB | `77787bfaec3a1f3ace9783e09b6367b880d5da90d1ec605d4a0a282f35547860` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
