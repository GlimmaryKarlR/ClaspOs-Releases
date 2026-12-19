### Verified SHA-256 Checksums (v0.8.9)

Customers can verify the authenticity and integrity of downloaded ClaspOS binaries before running them:

| Platform / Binary | Size | SHA-256 Checksum |
| :--- | :--- | :--- |
| `ClaspOs-0.8.9-windows.exe` | 90.66 MB | `8f09d438bf3ae42b00406c44d77c748ab78299a20b0917bca323e482a2c6326b` |
| `ClaspOs-0.8.9-mac-applesilicon.dmg` | 104.75 MB | `d0cc1537e1857fc1ebd9d6e27e2d43a5bb5b84929be7063d891ac0c266b234ad` |
| `ClaspOs-0.8.9-mac-intel.dmg` | 108.99 MB | `fe1b9f1cbc20c1c8109c3c810d42db5da4855aed8ea7e2254a28b5f31b371368` |
| `ClaspOs-0.8.9-linux.AppImage` | 116.03 MB | `b3792bacbe9170b16eb511d7b6488c0fb914f9f948d3f6226b2aa24ef5894f04` |

#### How to Verify Locally:
* **macOS / Linux**: `shasum -a 256 <filename>` (or `sha256sum -c SHA256SUMS.txt`)
* **Windows (PowerShell)**: `Get-FileHash <filename> -Algorithm SHA256`
* **Windows (Command Prompt)**: `certutil -hashfile <filename> SHA256`
