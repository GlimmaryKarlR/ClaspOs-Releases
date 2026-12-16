### Verified SHA-256 Checksums (v0.8.4)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.8.4-windows.exe` | 90.63 MB | `6e97d202ef27c11d8743f46e082baf44c16e245c0f1379e539600b17c0f653d3` |
| `ClaspOs-0.8.4-mac-applesilicon.dmg` | 104.70 MB | `2b56c87d6d0779e780c2b9ac986bf0fbd98c31b54d65ee9c32db2bee7c75ec52` |
| `ClaspOs-0.8.4-mac-intel.dmg` | 108.97 MB | `09c0c061c32036f1700042f01ba95888d830e72d4b04e8e55b4c08e95e2d3677` |
| `ClaspOs-0.8.4-linux.AppImage` | 116.00 MB | `1344499c4140da0853dd1bf8239c7838103b4d1e49f960d6ae0b35eca2167863` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
