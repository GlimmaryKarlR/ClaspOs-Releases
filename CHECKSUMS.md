### Verified SHA-256 Checksums (v0.9.5)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.9.5-windows.exe` | 90.68 MB | `9cc4f265488b6fe309bee794b37f344962244854d2999887e31eb285149b918e` |
| `ClaspOs-0.9.5-mac-applesilicon.dmg` | 104.82 MB | `730f64d7b3eb0a6d42017972f4cd21a047ee42cf12fd5bd4f346a8c6f22cc9c2` |
| `ClaspOs-0.9.5-mac-intel.dmg` | 109.02 MB | `80fffe4bab5b56e62af045cc3486d9b4b6d0562b126c28979ca23bede77f7465` |
| `ClaspOs-0.9.5-linux.AppImage` | 116.06 MB | `bb9e64eb6f4a8b230deaa927407fd35fee5cf6c79e835558b5aef815f0f21af8` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
