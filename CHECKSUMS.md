### Verified SHA-256 Checksums (v0.8.8)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.8.8-windows.exe` | 90.63 MB | `8df8ada047161ca440e9b79576b298e23e1f6e045f43f14571778fc119f82acb` |
| `ClaspOs-0.8.8-mac-applesilicon.dmg` | 104.74 MB | `baa35088d7db9d57b31ccf0ceedfa66f7756a42c7c905c08e90ed53519eb4c44` |
| `ClaspOs-0.8.8-mac-intel.dmg` | 108.98 MB | `92a4b4891311831ab33720d73aa7f1e4fb8ad15046a416607ebf8d83bad41560` |
| `ClaspOs-0.8.8-linux.AppImage` | 116.03 MB | `aaac6026ddaa5141d80fd8efeef85a6e20d15e882a3d765012d56985d92838d5` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
