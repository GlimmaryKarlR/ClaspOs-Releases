### Verified SHA-256 Checksums (v0.7.7)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.7.7-windows.exe` | 90.24 MB | `426eb7f64d1c4342a65d028ce7e199ff183a2b9ca04ea69bc347ece82d4abe4e` |
| `ClaspOs-0.7.7-mac-applesilicon.dmg` | 104.28 MB | `3998328936a43714c875197e38279d65157d60d65a2c994eab9fea7fd767b96c` |
| `ClaspOs-0.7.7-mac-intel.dmg` | 108.46 MB | `c6680f18d7b93f55cdab6fd9dbe373ce7951b7a124a3ca90b2e50850692abb79` |
| `ClaspOs-0.7.7-linux.AppImage` | 115.52 MB | `6a3fda225b23ec11d0e4fcfaa75d7447ac644369fbd7b5de419504f97d48a3cc` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
