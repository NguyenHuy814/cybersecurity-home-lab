# Roadmap

Each step becomes a lesson in `lessons/`. The goal is a **purple-team loop**: attack, check what the defenses saw, write or tune a detection rule, then attack again to prove it works.

## Phase 1: Attack basics
- [x] **01 Lab setup**: Kali + Metasploitable 2 on an isolated network
- [ ] **02 Reconnaissance**: Nmap host discovery, port and version scans of Metasploitable
- [ ] **03 Exploiting vsftpd 2.3.4 backdoor** with Metasploit
- [ ] **04 Exploiting Samba** (usermap_script)
- [ ] **05 Exploiting distcc**
- [ ] **06 Password attacks**: Hydra (online) and John the Ripper (offline cracking)
- [ ] **07 Web attacks with DVWA**: SQL injection, XSS, command injection

## Phase 2: Add the blue team
- [ ] **08 Wazuh SIEM** deployed and receiving logs
- [ ] **09 Windows VM** with Sysmon + Wazuh agent
- [ ] **10 Re-run earlier attacks** and document what Wazuh detects and misses
- [ ] **11 Write a custom Wazuh rule** for an attack it missed, then re-test

## Phase 3: Network defense
- [ ] **12 pfSense firewall** and segmented networks
- [ ] **13 Suricata IDS** on pfSense, alerts for the lab attacks

## Phase 4: Enterprise
- [ ] **14 Active Directory domain controller** (Windows Server evaluation)
- [ ] **15 AD attacks and detections** (e.g. Kerberoasting, password spraying)
