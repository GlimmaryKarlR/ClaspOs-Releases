### Verified SHA-256 Checksums (v0.8.1)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.8.1-windows.exe` | 90.25 MB | `150d2a8bb034ea29b3a358566e1df8f84ea286046f27c9f3605dfc8c5344bdea` |
| `ClaspOs-0.8.1-mac-applesilicon.dmg` | 104.24 MB | `9ea265fabd66ada15f4108d29af022538c112093684cb5e2ad1676ad3d15455a` |
| `ClaspOs-0.8.1-mac-intel.dmg` | 108.47 MB | `b8dddf51077f54819066ff9bb109f0799e94fa0b9304747a35ee2d559035a459` |
| `ClaspOs-0.8.1-linux.AppImage` | 115.52 MB | `dce178cfd223b87ef22b4840463371033694e3d8ef0744ec0b0d6af745817053` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
