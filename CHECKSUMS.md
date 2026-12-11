### Verified SHA-256 Checksums (v0.8.0)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.8.0-windows.exe` | 90.25 MB | `150d2a8bb034ea29b3a358566e1df8f84ea286046f27c9f3605dfc8c5344bdea` |
| `ClaspOs-0.8.0-mac-applesilicon.dmg` | 104.24 MB | `9a6946209bb238d573c6de4d1a0046e94d3a999a0104fae452e378a15791b288` |
| `ClaspOs-0.8.0-mac-intel.dmg` | 108.47 MB | `6af18b2ec336bf3c41f0d032bf896d6d34ddb9f6e8edcfe730fcf65273ed6456` |
| `ClaspOs-0.8.0-linux.AppImage` | 115.52 MB | `92483d99493c5198bbf71fd222957a2a82ff3b08cb3f8c0da38286c3ca2bf32e` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
