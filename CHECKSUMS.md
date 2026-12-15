### Verified SHA-256 Checksums (v0.8.2)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.8.2-windows.exe` | 90.25 MB | `150d2a8bb034ea29b3a358566e1df8f84ea286046f27c9f3605dfc8c5344bdea` |
| `ClaspOs-0.8.2-mac-applesilicon.dmg` | 104.23 MB | `c8e30ae791ebbce0f16379c8787a0975166dc6875a06800cfec51ae1f6dcd344` |
| `ClaspOs-0.8.2-mac-intel.dmg` | 108.47 MB | `8e8861c90138d9b41930b67e9e85d2fa6e7ac0474b3fe1ccb9da798324d0c34d` |
| `ClaspOs-0.8.2-linux.AppImage` | 115.52 MB | `04bd1ff625fd2d278828c699087ace4edcfd77330b555615c2b6f79c52e2494c` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
