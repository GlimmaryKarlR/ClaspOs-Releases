### Verified SHA-256 Checksums (v0.9.7)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.9.7-windows.exe` | 90.68 MB | `9cc4f265488b6fe309bee794b37f344962244854d2999887e31eb285149b918e` |
| `ClaspOs-0.9.7-mac-applesilicon.dmg` | 104.83 MB | `993acb41523130ac9abcc7b558f398b0077f3315970ad7c58d2f42fec392c560` |
| `ClaspOs-0.9.7-mac-intel.dmg` | 109.02 MB | `e280d1a499cde1d012bb9724dd603a90bb2513512464c9191f46953d62bddec3` |
| `ClaspOs-0.9.7-linux.AppImage` | 116.07 MB | `999f4c8cbec8d19b201169864f3c1efe5ea9ba7d7eb797f00006a39019070851` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
