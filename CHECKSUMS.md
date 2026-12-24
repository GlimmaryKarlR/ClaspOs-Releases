### Verified SHA-256 Checksums (v0.9.8)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.9.8-windows.exe` | 90.68 MB | `9cc4f265488b6fe309bee794b37f344962244854d2999887e31eb285149b918e` |
| `ClaspOs-0.9.8-mac-applesilicon.dmg` | 104.80 MB | `0e1fbff97febe09af4ced8c29ca6421ca2cd53ed404a3e845b4e8384fcfe15a2` |
| `ClaspOs-0.9.8-mac-intel.dmg` | 109.00 MB | `1a6c88970c51242043197e05134d118302c6b7126f05186c4f038924225ffcdb` |
| `ClaspOs-0.9.8-linux.AppImage` | 116.06 MB | `eb76ee3f20325f243cb2491c8456d4ba6738ed5ce340c712450b1c990defaabc` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
