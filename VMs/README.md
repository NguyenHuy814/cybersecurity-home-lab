# VMs

Point VirtualBox here so all lab VMs live in one place:
VirtualBox > File > Preferences (or Tools > Preferences) > General > Default Machine Folder =
`C:\Users\<you>\Desktop\HomeLab\VMs`

Note: VMs take a lot of space (20 to 80 GB each). If your Desktop is on a small drive,
use a folder on a bigger drive instead and update this note.

Naming convention: `LAB-<ROLE>-<Name>`, for example `LAB-ATK-Kali`, `LAB-TGT-META2`, `LAB-DEF-Wazuh`.
The snapshot script in `Scripts\` only touches VMs whose names start with `LAB-`.

The VM files themselves are not in this repository (see `.gitignore`).
