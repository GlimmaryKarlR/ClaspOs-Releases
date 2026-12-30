### Verified SHA-256 Checksums (v1.0.0)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-1.0.0-windows.exe` | 90.68 MB | `11e0d9776a0083dceb74881ccec919bfab16d5192a4fc25c92bcb20e8f13be10` |
| `ClaspOs-1.0.0-mac-applesilicon.dmg` | 104.80 MB | `6d90415e7e41b1e04550495cfafee80d3ee1b730e1642415d5a5991e8dadc4bf` |
| `ClaspOs-1.0.0-mac-intel.dmg` | 109.01 MB | `ee3b84b2534601fbb26f15470b3f13d9fb80319c01d0df8f8786b055688dc37a` |
| `ClaspOs-1.0.0-linux.AppImage` | 116.06 MB | `80cdce4b438018b1803b34af1b37462e88d4f017d2a2547f28c8708fa639fdf3` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
