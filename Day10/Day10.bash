ssh steve@stapp02

# The zip package must be installed on given App Server before executing the script. 
# This package is essential for creating the zip archive of the website files. 
# Install it manually outside the script. 

sudo yum install zip

# Please make sure script won't ask for password while copying the archive file: 
# set up passwordless SSH (a key) from the respective server user 
# (for example, tony in case of App Server 1) to the Storage Server. 
# That user must be able to run the script; 
# the check deletes both archives and runs the script once as that user.

# generate a common ssh key for all app servers with type rsa and bit 2048
ssh-keygen -t rsa -b 2048

# Press Enter for default path and Enter again for empty passphrase.
# This creates:
# ~/.ssh/id_rsa
# ~/.ssh/id_rsa.pub

# Copy public key to app server

ssh-copy-id natasha@ststor01
# Enter password once.

# Test the connection to accept the host fingerprint and confirm no password is requested:
ssh natasha@ststor01 
exit

# Create a file named beta_archive.sh and write the following commands into it.
# 'EOF' – Marks the beginning and ending boundary of the input.

cat << 'EOF' > /scripts/beta_archive.sh

# Specifies Bash as the interpreter for the newly created script.
#!/bin/bash

# zip this file into this folder 
# -r means it recursively includes all files and subdirectories
zip -r /archives/xfusioncorp_beta.zip /var/www/html/beta

# securely copy file from this to this server and folder
scp /archives/xfusioncorp_beta.zip natasha@ststor01:/archives/
EOF

# Make the script executable:
chmod +x /scripts/beta_archive.sh
