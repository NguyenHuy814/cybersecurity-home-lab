# VMs

Point VirtualBox here so all lab VMs live in one place:
VirtualBox > File > Preferences (or Tools > Preferences) > General > Default Machine Folder
= C:\Users\Kiwih\Desktop\HomeLab\VMs

Note: VMs take a lot of space (20 to 80 GB each). If your Desktop is on a small drive,
use a folder on a bigger drive instead and update this note.

Naming convention: LAB-<role>-<os>, for example LAB-ATK-Kali, LAB-TGT-Meta2, LAB-DEF-Wazuh.
The snapshot script in Scripts\ only touches VMs whose names start with "LAB-".
