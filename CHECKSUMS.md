### Verified SHA-256 Checksums (v0.8.3)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.8.3-windows.exe` | 90.63 MB | `3a54fe8e7af13523716bd44974024050fefcb9a39cc3fffcb05933720585860f` |
| `ClaspOs-0.8.3-mac-applesilicon.dmg` | 104.71 MB | `a675775cd6f406342dae5813fa66a8185f7d721d3b040922541359162e733f01` |
| `ClaspOs-0.8.3-mac-intel.dmg` | 108.97 MB | `9093d201072bc0179c9de6c77ad6c8156c776373d8b9efef0b22d6f94915a06f` |
| `ClaspOs-0.8.3-linux.AppImage` | 116.00 MB | `55f9a08a735f6cfb3204c795cbe8a9c2e76dd5c3003271ac3fc46bf172f30590` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
