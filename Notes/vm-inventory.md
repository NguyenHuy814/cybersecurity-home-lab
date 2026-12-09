# VM inventory

Fill this in as you build each VM. **Never write real or changed passwords here**: this file gets published. Keep them in a password manager.

| VM name | OS | RAM | IP | Network | Login | Baseline snapshot | Notes |
|---------|----|-----|----|---------|-------|-------------------|-------|
| LAB-ATK-Kali | Kali Linux 2026.3 | 4 GB | 10.10.10.10 | Adapter 1 NAT + Adapter 2 lab-net | kali / (changed, kept in password manager) | [x] | Disconnect NAT during exercises |
| LAB-TGT-META2 | Metasploitable 2 (Ubuntu 32-bit) | 512 MB | 10.10.10.20 | lab-net only | msfadmin / msfadmin (public default) | [x] | Never bridge |
| LAB-DEF-Wazuh | Wazuh OVA | 4-8 GB | 10.10.10.50 | lab-net (+ NAT while installing) | (see Wazuh docs) | [ ] | Planned |
