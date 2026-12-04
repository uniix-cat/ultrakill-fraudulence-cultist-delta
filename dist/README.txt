Waffle.Fraudulence — Cultist API compatibility patch
=====================================================

Version: 1.0.0-beta.1
Format:  xdelta3 / VCDIFF delta patch
Status:  BETA

This distribution contains ONLY a binary delta patch. It does not contain
decompiled source, game assemblies, asset bundles, the original mod DLL, or
the original .cert file.

You must already own the original Waffle.Fraudulence.dll.

-----------------------------------------------------
1. Required base file
-----------------------------------------------------

Base file: Waffle.Fraudulence.dll from the original Waffle.Fraudulence release
(dated 2025-12-02 in the original package).

Expected SHA-256 of the base DLL:

  6345a83e9c245215eaab9840daa622db5cdbd400043bb0fdeb2a77ac69699444

Expected SHA-256 of the patched DLL:

  88797b32b17a526b23b00efce968e2a50d6be52ac5a996c8044e0955d25dbff1

If your base DLL has a different hash, do not apply the patch. It was built
for the original DLL only.

-----------------------------------------------------
2. Requirements
-----------------------------------------------------

- xdelta3 3.x (Linux: xdelta3 package; Windows: xdelta3.exe)
- The original Waffle.Fraudulence.dll
- A backup of the original DLL

-----------------------------------------------------
3. Apply the patch
-----------------------------------------------------

Linux:

  xdelta3 -d -f -s Waffle.Fraudulence.dll \
      Waffle.Fraudulence-v1.0.0-beta.1.xdelta \
      Waffle.Fraudulence.patched.dll

or simply:

  bash apply.sh Waffle.Fraudulence.dll Waffle.Fraudulence.patched.dll

Windows:

  xdelta3.exe -d -f -s Waffle.Fraudulence.dll ^
      Waffle.Fraudulence-v1.0.0-beta.1.xdelta ^
      Waffle.Fraudulence.patched.dll

or run apply.bat.

Verify the result:

  sha256sum Waffle.Fraudulence.patched.dll

Expected:

  88797b32b17a526b23b00efce968e2a50d6be52ac5a996c8044e0955d25dbff1

-----------------------------------------------------
4. Install
-----------------------------------------------------

1. Close ULTRAKILL.
2. Back up:
   <profile>/BepInEx/plugins/EternalsTeam-AngryLevelLoader/AngryLevelLoader/Scripts/Waffle.Fraudulence.dll
3. Replace that DLL with the patched DLL.
4. Keep the original FRAUDULENCE asset bundle and the original .cert in place.
5. AngryLevelLoader will report "Unverified Script" because the original RSA
   signature cannot match a modified DLL. Choose "Load" or
   "Don't Ask Again For This Script".

Target game build:
  Unity 2022.3.29f1 (2022.3.29.9261324)
  BepInEx 5.4.23.5
  Assembly-CSharp.dll SHA-256:
  816a334fa4bbd78181c1fdf20b2edc5ffc83a61b3ddf0bf71fb7ec925471d21d

Older ULTRAKILL builds using the ~2.0 MB Assembly-CSharp.dll are not supported.

-----------------------------------------------------
5. Beta notes
-----------------------------------------------------

The patched DLL is a beta build and contains temporary [FraudDiag] logging.
The log is at:

  <profile>/BepInEx/LogOutput.log

Expected success markers:

  [FraudDiag] ShootCoroutine start ...
  [FraudDiag] ShootBeam spawned=...

If the Cultist still does not fire, keep the [FraudDiag] block and the full
exception stack trace from LogOutput.log.

This is an unofficial interoperability patch. It is not affiliated with
New Blood Interactive, Hakita, or the original Waffle.Fraudulence author.
No game assets or original mod binaries are included.
