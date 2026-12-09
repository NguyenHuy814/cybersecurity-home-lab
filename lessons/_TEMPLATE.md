# Lesson NN: <Title>

**Date:** YYYY-MM-DD  
**Time spent:** ~X hours  
**Difficulty:** Beginner / Intermediate / Advanced  
**VMs used:** LAB-ATK-Kali (10.10.10.10), LAB-TGT-META2 (10.10.10.20)

## Objective
One or two sentences: what I set out to do and why it matters.

## Tools
| Tool | Purpose |
|------|---------|
| e.g. nmap | Port and service discovery |

## Setup / starting state
- Snapshot restored before starting: `baseline`
- Kali NAT adapter disconnected: yes / no

## Steps
1. What I did, with the exact command:
   ```bash
   command here
   ```
   What happened (paste the key output or add a screenshot):
   ![description](screenshots/01-step.png)
2. ...

## Findings
What I found, in plain words. For attacks: what was vulnerable and what access I got.

| Finding | Severity | Evidence |
|---------|----------|----------|
| e.g. vsftpd 2.3.4 backdoor gives root shell | Critical | screenshot 03 |

## Detection and defense
- **What logs or alerts showed it?** (Wazuh, Suricata, auth.log, Sysmon...)
- **What was missed, and why?**
- **How to prevent it:** patch, disable service, firewall rule, stronger password...
- **Detection rule written or tuned** (if any):
  ```xml
  <!-- rule here -->
  ```

## MITRE ATT&CK mapping
| Tactic | Technique | ID |
|--------|-----------|----|
| e.g. Reconnaissance | Active Scanning | T1595 |

## Troubleshooting
| Problem | Cause | Fix |
|---------|-------|-----|

## Lessons learned
- What I'd tell myself before starting.
- What I'd do differently.

## Cleanup
- [ ] Restored `baseline` snapshot on all VMs
- [ ] Kali NAT adapter back on only if needed

## References
- Links to docs or articles I used
