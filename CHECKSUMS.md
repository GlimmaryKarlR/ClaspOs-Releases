### Verified SHA-256 Checksums (v0.9.4)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.9.4-windows.exe` | 90.68 MB | `9cc4f265488b6fe309bee794b37f344962244854d2999887e31eb285149b918e` |
| `ClaspOs-0.9.4-mac-applesilicon.dmg` | 104.82 MB | `564b6962eee8bca4716a2dcfd587029e0d2ff96742678847fb5505a738a6d961` |
| `ClaspOs-0.9.4-mac-intel.dmg` | 109.00 MB | `8f8d1e1dab1764fde776978a63774e910072c1810032761e298e0a69bd5ce1be` |
| `ClaspOs-0.9.4-linux.AppImage` | 116.06 MB | `4ceca5d0834ed1240690f7a794d3fc9eda943f4ec707f6cd528c4d4805c9b596` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
