# Lab architecture

## Host
- Windows PC running Oracle VirtualBox
- All lab VMs follow the naming pattern `LAB-<role>-<os>` (ATK = attacker, TGT = target, DEF = defender)

## Phase 1 network (current)

One VirtualBox **Internal Network** called `lab-net`. It has no route to my home network or the internet, so vulnerable machines can't reach out and nothing outside can reach them. There is no DHCP, so every VM has a static IP.

- Subnet: `10.10.10.0/24`, no gateway
- Kali has a second adapter on NAT for updates. It is disconnected while exercises run.

```mermaid
flowchart LR
    Internet((Internet)) -. "NAT (Adapter 1)<br/>disconnected during exercises" .- Kali
    subgraph labnet["Internal network: lab-net 10.10.10.0/24"]
        Kali["LAB-ATK-Kali<br/>Kali 2026.3<br/>10.10.10.10"]
        Meta["LAB-TGT-META2<br/>Metasploitable 2<br/>10.10.10.20"]
        Wazuh["LAB-DEF-Wazuh (planned)<br/>10.10.10.50"]
    end
    Kali -- attacks --> Meta
    Kali -. agent logs .-> Wazuh
```

| VM | OS | RAM | Adapter 1 | Adapter 2 | IP |
|----|----|-----|-----------|-----------|----|
| LAB-ATK-Kali | Kali Linux 2026.3 (64-bit) | 4 GB | NAT | Internal `lab-net` | 10.10.10.10/24 |
| LAB-TGT-META2 | Metasploitable 2 (Ubuntu, 32-bit) | 512 MB | Internal `lab-net` | none | 10.10.10.20/24 |
| LAB-DEF-Wazuh | Wazuh OVA | 4-8 GB | Internal `lab-net` | NAT (install only) | 10.10.10.50/24 |

### IP plan
- `.1` gateway (firewall, Phase 2)
- `.10-.19` servers and attackers
- `.20-.49` targets and clients
- `.50-.69` security tools

## Phase 2 network (planned)

A pfSense firewall splits the lab into segments, so I can practice firewall rules, network IDS (Suricata) and lateral movement.

```mermaid
flowchart TB
    WAN((Internet / NAT)) --- FW["pfSense + Suricata"]
    FW --- ATK["lab-atk 10.10.10.0/24<br/>Kali"]
    FW --- DMZ["lab-dmz 10.10.20.0/24<br/>Metasploitable, DVWA"]
    FW --- CORP["lab-corp 10.10.30.0/24<br/>Windows DC, Windows client"]
    FW --- SEC["lab-sec 10.10.40.0/24<br/>Wazuh"]
```

Planned rules: Attack to DMZ allowed; Attack to Corporate allowed during AD practice; everything to Security only on Wazuh agent ports (1514/1515 TCP); DMZ and Corporate blocked from the internet.

See also: [Notes/network-plan.md](../Notes/network-plan.md)
