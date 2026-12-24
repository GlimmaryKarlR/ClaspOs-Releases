### Verified SHA-256 Checksums (v0.9.9)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.9.9-windows.exe` | 90.68 MB | `9cc4f265488b6fe309bee794b37f344962244854d2999887e31eb285149b918e` |
| `ClaspOs-0.9.9-mac-applesilicon.dmg` | 104.80 MB | `824bdbe3f5eec069d3d488783779dbc50ccebff165e0f36915212e07f63d07d3` |
| `ClaspOs-0.9.9-mac-intel.dmg` | 109.00 MB | `d72e92d68a21a0e2540d8b42aaa6454952dcc1d5318a7182bece63802a76deb9` |
| `ClaspOs-0.9.9-linux.AppImage` | 116.06 MB | `c6db676405fe6cdc08d0278c525839dd469da46e231ff48d7e6696d782780851` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
