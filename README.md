# Cybersecurity Home Lab (Red Team + Blue Team)

A self-built, fully isolated VirtualBox lab where I practice **attacking** vulnerable systems and **detecting and defending** against those same attacks. Every exercise is written up as a lesson with the steps, findings, defensive takeaways and a MITRE ATT&CK mapping.

**Skills shown:** virtualization, network design and segmentation, Linux administration, troubleshooting, reconnaissance, exploitation, log analysis and SIEM (planned), technical writing.

## Lab at a glance

| VM | Role | OS | IP (lab-net) |
|----|------|----|--------------|
| LAB-ATK-Kali | Attacker | Kali Linux 2026.3 | 10.10.10.10 |
| LAB-TGT-META2 | Vulnerable target | Metasploitable 2 (Ubuntu 8.04) | 10.10.10.20 |
| LAB-DEF-Wazuh | SIEM / defender (planned) | Wazuh | 10.10.10.50 |

```mermaid
flowchart LR
    Internet((Internet)) -. NAT, updates only .- Kali
    subgraph labnet["Internal network: lab-net 10.10.10.0/24 (no internet)"]
        Kali["LAB-ATK-Kali<br/>10.10.10.10"]
        Meta["LAB-TGT-META2<br/>10.10.10.20"]
        Wazuh["LAB-DEF-Wazuh<br/>10.10.10.50 (planned)"]
    end
    Kali --> Meta
    Kali -. logs .-> Wazuh
```

Full details: [docs/architecture.md](docs/architecture.md)

## Lessons

| # | Lesson | Focus | Status |
|---|--------|-------|--------|
| 01 | [Lab setup and isolated network](lessons/01-lab-setup/README.md) | Virtualization, networking, troubleshooting | Done |
| 02 | Network reconnaissance with Nmap | Recon (TA0043 / TA0007) | Next |

What's coming: [docs/roadmap.md](docs/roadmap.md)

## Repository layout

| Folder | What's in it |
|--------|--------------|
| `lessons/` | One folder per lesson: write-up plus screenshots. Start from `lessons/_TEMPLATE.md`. |
| `docs/` | Lab architecture and roadmap |
| `Notes/` | Working notes: network plan, VM inventory, exercise log |
| `Scripts/` | Helper scripts, e.g. `lab-snapshots.ps1` to snapshot or restore every lab VM at once |
| `ISOs/`, `VMs/` | Download list and VM folder (the large image files are not in this repo) |

## Safety rules I follow

1. Vulnerable VMs never get a Bridged adapter. They live on an Internal Network only.
2. Every VM gets a `baseline` snapshot before any attack, and is restored after.
3. Kali's NAT (internet) adapter is disconnected during exercises.
4. All attacks happen only against machines I own, inside this lab.

> Disclaimer: this lab is for education. The techniques here are used only against my own isolated VMs.
