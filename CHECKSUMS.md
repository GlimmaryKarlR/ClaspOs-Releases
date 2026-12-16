### Verified SHA-256 Checksums (v0.8.5)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.8.5-windows.exe` | 90.63 MB | `8df8ada047161ca440e9b79576b298e23e1f6e045f43f14571778fc119f82acb` |
| `ClaspOs-0.8.5-mac-applesilicon.dmg` | 104.71 MB | `1ab28e52d826f63f300af7c01252859d983b6d981b0468c7af1ef8e0c52f7ef7` |
| `ClaspOs-0.8.5-mac-intel.dmg` | 108.96 MB | `f8e21a51aa57ef840bf4232e4c1ae9f231f831c205a85e787b5c7900adf60cd3` |
| `ClaspOs-0.8.5-linux.AppImage` | 116.00 MB | `987b03313f3f297c44d1c639c408cd9aeb1c7ad82db33ee90fb5740fdc532de0` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
