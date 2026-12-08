## Waffle.Fraudulence Cultist API Patch (BETA)

Small binary `xdelta3` compatibility patch for the Cultist enemy in the ULTRAKILL `FRAUDULENCE` custom campaign (`8-2 High Society`).

This repo only contains the delta patch, apply scripts, checksums, and docs. No game files, source code, original DLL/cert, or asset bundles are included.

## Target Environment

- **Unity:** `2022.3.29f1` (`2022.3.29.9261324`)
- **BepInEx:** `5.4.23.5` / `0Harmony 2.9.0.0` (AngryLevelLoader)
- **`Assembly-CSharp.dll` SHA-256:** `816a334fa4bbd78181c1fdf20b2edc5ffc83a61b3ddf0bf71fb7ec925471d21d`

Older ULTRAKILL builds (~2.0 MB `Assembly-CSharp.dll`) are not supported.

## Checksums (SHA-256)

Do not apply if your base DLL hash does not match.

| File | SHA-256 |
|---|---|
| Base `Waffle.Fraudulence.dll` | `6345a83e9c245215eaab9840daa622db5cdbd400043bb0fdeb2a77ac69699444` |
| Patched DLL | `88797b32b17a526b23b00efce968e2a50d6be52ac5a996c8044e0955d25dbff1` |
| Delta (`Waffle.Fraudulence-v1.0.0-beta.1.xdelta`) | `16b831d1bb2f032efd8bd1dd8e24441af596c48eb548f092cbe392349fdf510e` |

## Usage

Requires `xdelta3` 3.x and your original `Waffle.Fraudulence.dll`.

**Unix:**
```bash
bash apply.sh Waffle.Fraudulence.dll Waffle.Fraudulence.patched.dll
# or manually:
xdelta3 -d -f -s Waffle.Fraudulence.dll Waffle.Fraudulence-v1.0.0-beta.1.xdelta Waffle.Fraudulence.patched.dll

---

**Windows:**
Run apply.bat