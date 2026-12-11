### Verified SHA-256 Checksums (v0.7.9)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.7.9-windows.exe` | 90.25 MB | `150d2a8bb034ea29b3a358566e1df8f84ea286046f27c9f3605dfc8c5344bdea` |
| `ClaspOs-0.7.9-mac-applesilicon.dmg` | 104.24 MB | `4cea6e66fcc688a4a81e72bfe5b5dd2ee42513674fc4f339db1edbac59a36333` |
| `ClaspOs-0.7.9-mac-intel.dmg` | 108.47 MB | `af20de5dab6ddeffb25733631517383f2b0f32965972e61962ef8725bf8a13b1` |
| `ClaspOs-0.7.9-linux.AppImage` | 115.52 MB | `533a75dfde2e388a9adc638e8ded20c83cf25f523ccc293db3475ee1708a689d` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
