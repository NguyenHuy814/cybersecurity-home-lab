# Lesson 01: Lab setup and isolated network

**Date:** 2026-12-08  
**Difficulty:** Beginner  
**VMs used:** LAB-ATK-Kali (10.10.10.10), LAB-TGT-META2 (10.10.10.20)

## Objective
Build a safe, isolated attack-and-defend lab in Oracle VirtualBox: one attacker VM (Kali Linux) and one intentionally vulnerable target (Metasploitable 2) that can talk to each other but not to my home network or the internet.

## Tools
| Tool | Purpose |
|------|---------|
| Oracle VirtualBox | Hypervisor for all lab VMs |
| Kali Linux 2026.3 (VirtualBox image) | Attacker workstation |
| Metasploitable 2 | Intentionally vulnerable Linux target |
| nmcli (NetworkManager) | Static IP on Kali |
| `/etc/network/interfaces` | Static IP on Metasploitable |
| `ping` | Connectivity test |
| VirtualBox snapshots / `Scripts/lab-snapshots.ps1` | Baseline restore points |

## Network design
- Internal Network `lab-net`, subnet `10.10.10.0/24`, no DHCP and no gateway.
- Kali gets a second adapter on NAT for updates only, disconnected during exercises.
- Metasploitable has **only** the internal adapter, so it can never reach the internet.

Diagram and IP plan: [docs/architecture.md](../../docs/architecture.md)

## Steps

### 1. Kali attacker VM (LAB-ATK-Kali)
1. Imported the official Kali 2026.3 VirtualBox image and renamed the VM to `LAB-ATK-Kali`. Gave it 4 GB RAM.
2. Network settings:
   - Adapter 1: **NAT** (internet for updates)
   - Adapter 2: **Internal Network**, name `lab-net`
3. Set a static IP on the lab-net connection:
   ```bash
   nmcli con show                       # find the connection name for the lab-net adapter
   sudo nmcli con mod "<connection>" ipv4.method manual ipv4.addresses 10.10.10.10/24
   sudo nmcli con mod "<connection>" ipv6.method disabled
   sudo nmcli con up "<connection>"
   ip -4 addr                            # confirm 10.10.10.10/24 is assigned
   ```
4. Updated the system:
   ```bash
   sudo apt update && sudo apt full-upgrade -y
   ```
5. Changed the default `kali/kali` password with `passwd`.
6. Took a snapshot named `baseline`.

### 2. Metasploitable 2 target VM (LAB-TGT-META2)
1. Created a new VM `LAB-TGT-META2`: type Linux, version Ubuntu (32-bit), 512 MB RAM, using the existing `Metasploitable.vmdk` disk.
2. Network: **one adapter only**, Internal Network `lab-net`. No NAT, no Bridged.
3. Set a static IP in `/etc/network/interfaces`:
   ```
   auto eth0
   iface eth0 inet static
       address 10.10.10.20
       netmask 255.255.255.0
   ```
   then `sudo /etc/init.d/networking restart`.
4. Rebooted to confirm the setting survives a restart.
5. Took a snapshot named `baseline`.

### 3. Connectivity test
From Kali:
```bash
ping -c 4 10.10.10.20
```
Replies received after the Metasploitable reboot, so the two VMs can reach each other on lab-net.

<!-- Add screenshots to the screenshots/ folder and link them, for example:
![Kali IP config](screenshots/01-kali-ip.png)
![Ping from Kali to Metasploitable](screenshots/02-ping.png)
-->

## Findings
- The lab works: Kali (10.10.10.10) reaches Metasploitable (10.10.10.20) over an isolated internal network.
- Metasploitable has no path to the internet or my home LAN, which is the main safety control for running vulnerable software.

## Detection and defense
This lesson is about building the lab, so there is no attack yet. The defensive choices made here:
- **Network isolation:** vulnerable host on an Internal Network only (no Bridged or NAT adapter).
- **Least exposure for the attacker:** Kali's internet adapter is disconnected during exercises.
- **Credential hygiene:** default Kali password changed. Lab passwords are kept out of this repository.
- **Recovery:** baseline snapshots let me reset any VM to a known-good state after each exercise.

## MITRE ATT&CK mapping
No attack techniques in this lesson. It sets up the environment used for the next lessons, starting with Reconnaissance (TA0043) and Discovery (TA0007).

## Troubleshooting
| Problem | Cause | Fix |
|---------|-------|-----|
| `nmcli con up` timed out on the lab-net connection | NetworkManager was waiting for IPv6 auto-configuration, which never completes on an internal network with no router | `sudo nmcli con mod "<connection>" ipv6.method disabled`, then `nmcli con up` again |
| Kali had no IPv4 address on lab-net after booting | NetworkManager had not applied the static profile at boot | `sudo systemctl restart NetworkManager`, then checked with `ip -4 addr` |
| Ping only worked after rebooting Metasploitable | The static IP in `/etc/network/interfaces` was applied cleanly only after a restart | Rebooted Metasploitable, then pinged again |

## Lessons learned
- An Internal Network has no DHCP and no router, so every VM needs a static IP, and anything that waits for automatic addressing (like IPv6) can hang.
- Check IP settings with `ip -4 addr` after every reboot instead of assuming they stuck.
- Take a snapshot right after setup. It makes every future exercise repeatable and safe to break.
- Keep passwords out of notes that get published.

## Cleanup
- [x] `baseline` snapshot taken on both VMs

## References
- Kali VirtualBox images: https://www.kali.org/get-kali/#kali-virtual-machines
- Metasploitable 2: https://sourceforge.net/projects/metasploitable/
- VirtualBox networking modes: https://www.virtualbox.org/manual/ (chapter "Virtual Networking")
