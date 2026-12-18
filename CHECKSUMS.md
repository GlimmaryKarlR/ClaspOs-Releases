### Verified SHA-256 Checksums (v0.8.7)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.8.7-windows.exe` | 90.63 MB | `8df8ada047161ca440e9b79576b298e23e1f6e045f43f14571778fc119f82acb` |
| `ClaspOs-0.8.7-mac-applesilicon.dmg` | 104.75 MB | `cd2392601ece01d6096cb57304655536ecd7b510100fe7e40d2f85ae1aa78144` |
| `ClaspOs-0.8.7-mac-intel.dmg` | 108.97 MB | `953d399def9b517681559d131080491545f16176342c7f83a0d46aca432e45ba` |
| `ClaspOs-0.8.7-linux.AppImage` | 116.03 MB | `6a4cea89a33acbef537523eaf437320ff5281dd06d789928e56126bade9eae6b` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
