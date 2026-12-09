# HomeLab network plan

## Phase 1: one isolated network (start here)

All lab VMs share one VirtualBox **Internal Network** named `lab-net`.
An internal network has no route to your home network or the internet, which is what you want for vulnerable targets.
Internal networks need no setup: in each VM go to Settings > Network > Adapter 1 > Attached to: Internal Network, Name: `lab-net`.
There is no DHCP on it, so give every VM a static IP from the table below.

Subnet: 10.10.10.0/24, mask 255.255.255.0, no gateway needed in Phase 1.

| VM name | Role | Adapter 1 | Adapter 2 | IP on lab-net |
|---------|------|-----------|-----------|---------------|
| LAB-ATK-Kali | Attacker | NAT (for updates only, disable during exercises) | Internal `lab-net` | 10.10.10.10 |
| LAB-TGT-META2 | Target | Internal `lab-net` | none | 10.10.10.20 |
| LAB-DEF-Wazuh | SIEM/monitoring | Internal `lab-net` | NAT (only while installing/updating) | 10.10.10.50 |

Install the Wazuh agent on each target you can (Metasploitable 2 is too old for it; use it on Kali and later on the Windows VMs) and point it at 10.10.10.50.

Quick test once all three are running: from Kali, `ping 10.10.10.20` then `nmap -sV 10.10.10.20`. Then check whether Wazuh saw anything.

### Setting a static IP
- Kali: `sudo nmcli con mod "Wired connection 1" ipv4.method manual ipv4.addresses 10.10.10.10/24` then `sudo nmcli con mod "Wired connection 1" ipv6.method disabled` and `sudo nmcli con up "Wired connection 1"` (check the connection name with `nmcli con show`; pick the one on the lab-net adapter). Disabling IPv6 stops `con up` from timing out on a network with no router.
- Metasploitable 2: edit `/etc/network/interfaces`, set `iface eth0 inet static`, `address 10.10.10.20`, `netmask 255.255.255.0`, then `sudo /etc/init.d/networking restart`.

## Phase 2: segmented network behind a firewall

Add an OPNsense/pfSense VM as the router. Each segment is its own Internal Network, and the firewall decides what can talk to what.

| Segment | VirtualBox network | Subnet | Firewall IP (gateway) | Members |
|---------|--------------------|--------|-----------------------|---------|
| WAN | NAT | (from VirtualBox) | DHCP | firewall only |
| Attack | Internal `lab-atk` | 10.10.10.0/24 | 10.10.10.1 | Kali 10.10.10.10 |
| Targets (DMZ) | Internal `lab-dmz` | 10.10.20.0/24 | 10.10.20.1 | Metasploitable 10.10.20.20, other vulnerable VMs .21+ |
| Corporate (AD) | Internal `lab-corp` | 10.10.30.0/24 | 10.10.30.1 | Windows Server DC 10.10.30.10, Windows client 10.10.30.20+ |
| Security | Internal `lab-sec` | 10.10.40.0/24 | 10.10.40.1 | Wazuh 10.10.40.50, Security Onion 10.10.40.60 |

Starting firewall rules (adjust as you practice):
- Attack -> Targets: allow all (this is the playground).
- Attack -> Corporate: allow, once you start AD attack practice.
- Everything -> Security: allow only Wazuh agent ports (1514, 1515 TCP).
- Targets and Corporate -> WAN (internet): block. Allow temporarily only for Windows updates.
- Security -> WAN: allow for rule and signature updates.

Optional network sensor: give Security Onion a second adapter on the segment you want to watch, with Promiscuous Mode set to "Allow All" (Settings > Network > Advanced).

## Address conventions
- .1 = gateway (firewall)
- .10-.19 = servers / attackers
- .20-.49 = targets and clients
- .50-.69 = security tools

## Resources (rough)
| VM | RAM | Disk |
|----|-----|------|
| Kali | 2-4 GB | 80 GB |
| Metasploitable 2 | 512 MB | 8 GB |
| Wazuh | 4-8 GB | 50 GB |
| OPNsense/pfSense | 1 GB | 20 GB |
| Windows Server | 2-4 GB | 60 GB |
| Windows client | 4 GB | 60 GB |
