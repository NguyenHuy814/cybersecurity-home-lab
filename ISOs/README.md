# ISOs and images to download

Download each one from the official site only, and check its SHA256 hash against the one published there.

## Phase 1: basic attack/defend
| Role | Image | Where | Notes |
|------|-------|-------|-------|
| Attacker | Kali Linux (VirtualBox image, .7z) | https://www.kali.org/get-kali/#kali-virtual-machines | Pre-built. Default login kali / kali. Extract, then double-click the .vbox file. |
| Target | Metasploitable 2 | https://sourceforge.net/projects/metasploitable/ | Intentionally vulnerable Linux. Login msfadmin / msfadmin. Never expose it to your home network. |
| Defender | Wazuh (OVA) | https://wazuh.com/ (Documentation > Installation > Virtual machine OVA) | SIEM and endpoint monitoring. Lighter than Security Onion. |

## Phase 2: add segmentation and Windows
| Role | Image | Where | Notes |
|------|-------|-------|-------|
| Firewall/router | OPNsense or pfSense CE | https://opnsense.org/download/ or https://www.pfsense.org/download/ | Splits the lab into separate networks. |
| Domain controller | Windows Server (evaluation ISO) | https://www.microsoft.com/en-us/evalcenter | Free 180-day evaluation, for Active Directory practice. |
| Workstation | Windows 10/11 Enterprise (evaluation ISO) | https://www.microsoft.com/en-us/evalcenter | Join it to the domain. |
| Network sensor (optional) | Security Onion | https://securityonionsolutions.com/software | Very powerful but heavy (needs about 12 GB+ RAM by itself). Skip it if your PC has 16 GB total. |

## Download checklist
- [ ] Kali Linux VirtualBox image
- [ ] Metasploitable 2
- [ ] Wazuh OVA
- [ ] OPNsense or pfSense ISO
- [ ] Windows Server evaluation ISO
- [ ] Windows 10/11 Enterprise evaluation ISO
