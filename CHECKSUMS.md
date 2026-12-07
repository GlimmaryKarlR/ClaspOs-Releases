### Verified SHA-256 Checksums (v0.7.8)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.7.8-windows.exe` | 90.24 MB | `4dcc62fe169c3b35a4750c09002396d0acc73c696bbf3f34e36e45e04c10928e` |
| `ClaspOs-0.7.8-mac-applesilicon.dmg` | 104.28 MB | `e2b408792fac8a49c9f5e73f720f9e38d6d1163e255cdc0ea27b46ffca7a317e` |
| `ClaspOs-0.7.8-mac-intel.dmg` | 108.46 MB | `8c9efb627df747c0c1a9b4cf7f275d5ef9e8e9e1770874b444b8e3b710175dbd` |
| `ClaspOs-0.7.8-linux.AppImage` | 115.52 MB | `c225695a0e7ab6913b3f20a59cb91e2381510985c3f840e8a896cbd1993495c9` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
