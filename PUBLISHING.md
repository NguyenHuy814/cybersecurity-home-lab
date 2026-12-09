# Publishing this lab to GitHub

## One-time setup
1. Install Git for Windows: https://git-scm.com/download/win (default options are fine).
2. Create a free GitHub account if you don't have one.
3. On GitHub, click **New repository**. Name it e.g. `cybersecurity-home-lab`, set it **Public**, and do **not** add a README (we already have one).
4. Open PowerShell and run:
   ```powershell
   cd $HOME\Desktop\HomeLab   # or wherever your HomeLab folder is
   git config --global user.name "Your Name"
   git config --global user.email "the email on your GitHub account"
   git init -b main
   git add .
   git status            # CHECK: no .vdi/.vmdk/.vbox files, no Notes.txt
   git commit -m "Lesson 01: lab setup"
   git remote add origin https://github.com/<your-username>/cybersecurity-home-lab.git
   git push -u origin main
   ```
   The first push opens a browser window to sign in to GitHub.

## After each lesson
1. Copy `lessons/_TEMPLATE.md` to `lessons/NN-short-name/README.md` and fill it in.
2. Save screenshots in that lesson's `screenshots/` folder.
3. Add the lesson to the table in the main `README.md` and tick it in `docs/roadmap.md`.
4. Publish:
   ```powershell
   cd $HOME\Desktop\HomeLab   # or wherever your HomeLab folder is
   git add .
   git status            # look before you commit
   git commit -m "Lesson NN: short name"
   git push
   ```

## Before every push: secret check
- No passwords, password hashes you cracked, API keys or private keys in any file.
- Screenshots don't show passwords, your real name/email, or your home network IPs.
- `git status` shows no big VM files. If one shows up, add its extension to `.gitignore`.
- If a secret was ever pushed: change that password right away. Deleting the file later does not remove it from GitHub's history.
