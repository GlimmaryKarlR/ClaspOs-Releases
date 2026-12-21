### Verified SHA-256 Checksums (v0.9.1)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.9.1-windows.exe` | 90.66 MB | `ca6c9f99e27c74395e5fbb077ea87e136a80120a49cfdc12b0c9db9bec16a6ab` |
| `ClaspOs-0.9.1-mac-applesilicon.dmg` | 104.78 MB | `852ee4fa8d2dae6062b14fab4e50cefa9b3963b9ce4f90acbbb81b05c27c436f` |
| `ClaspOs-0.9.1-mac-intel.dmg` | 108.99 MB | `98b28ef83e9b3c35f18d8c544870169ef01443a2abbc4178e41963d5d8b63db1` |
| `ClaspOs-0.9.1-linux.AppImage` | 116.05 MB | `a294c0f64b872bf8ee64e866f097924fa68d431e84a78041e95a950f332102c3` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
