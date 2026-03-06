The "win32" directory contains scripts to be packaged as an intunewin app for Intune deployment as a Win32 app in the SYSTEM context.
It copies the wallpaper file locally, and sets the HKLM registry keys for setting the lockscreen.

The "remediation" directory contains the detection and remediation scripts to be run in the USER context.
These detect a misconfigured or corrupted wallpaper, and remediates them.
It is designed to be used in tandem with the Win32 app, as unlike the Win32 app, it can set the HKCU keys for the logged on user.
