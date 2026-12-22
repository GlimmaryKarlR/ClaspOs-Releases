### Verified SHA-256 Checksums (v0.9.2)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.9.2-windows.exe` | 90.66 MB | `ca6c9f99e27c74395e5fbb077ea87e136a80120a49cfdc12b0c9db9bec16a6ab` |
| `ClaspOs-0.9.2-mac-applesilicon.dmg` | 104.78 MB | `7a4c282f2fcdffde9397a09533601003aab751987954137a1ef80dc54fb605aa` |
| `ClaspOs-0.9.2-mac-intel.dmg` | 108.99 MB | `7147d55e3edd166a2209ca4c0d49be8b9bdec74f9b763ccd56cfce4a64366090` |
| `ClaspOs-0.9.2-linux.AppImage` | 116.05 MB | `3c1d4ec2661968de43fdb6adbca34dce8e06bbb4578db4fe5d22a53028a611be` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
