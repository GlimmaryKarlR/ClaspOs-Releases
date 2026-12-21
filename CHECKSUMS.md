### Verified SHA-256 Checksums (v0.9.0)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.9.0-windows.exe` | 90.66 MB | `ca6c9f99e27c74395e5fbb077ea87e136a80120a49cfdc12b0c9db9bec16a6ab` |
| `ClaspOs-0.9.0-mac-applesilicon.dmg` | 104.75 MB | `ff62e196822d07001be9747520d4959c59b0232e571cd647d85cf84299cca40f` |
| `ClaspOs-0.9.0-mac-intel.dmg` | 108.98 MB | `72fa4b44e2dd44646afc1dc0cef48b19a2b2c7874492e77c76c42a791b8e74f7` |
| `ClaspOs-0.9.0-linux.AppImage` | 116.05 MB | `c52df3611486ed9bc67af524b5d9c06e6f20bc313d9ff963d2f8b069bc0d98aa` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
