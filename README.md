# project02-n01760616 (Ansible) — Overview

This project provides learners with a real-world challenging scenario of codifying both infrastructure and configuration in the Azure cloud. The project challenges them to apply their Terraform, Ansible, and Microsoft Azure knowledge and skills gained from the course to build a highly available, scalable, and secure infrastructure in Azure and configure the guest operating systems.

In this repository, Terraform (`project01-n01760616`) provisions the VMs and data disks in Azure, and Ansible (`project02-n01760616`) runs **Phase 1** configuration on the Linux VMs using parametrized roles and a single playbook.

## Objectives

1. Configure the Linux nodes via Ansible roles after Terraform provisioning.
2. Apply four roles:
   - `profile-n01760616`
   - `user-n01760616`
   - `datadisk-n01760616`
   - `webserver-n01760616`
3. Run the playbook automatically via Terraform `null_resource` `local-exec` after VMs and disks exist.

## Role Implementation (Steps 1–5)

### Step 1 — `profile-n01760616`

On all `linux` hosts, the role appends two lines to `/etc/profile` using `lineinfile`:
- `#Test block added by Ansible……n01760616 `
- `export  TMOUT=1500`

Source: [`project02-n01760616/roles/profile-n01760616/tasks/main.yaml`](project02-n01760616/roles/profile-n01760616/tasks/main.yaml)

### Step 2 — `user-n01760616`

The role:
1. Creates group `cloudadmins`.
2. Creates users `user100`, `user200`, `user300` via a loop, and assigns them to `cloudadmins` and `wheel`.
3. Generates an RSA SSH keypair for each user (no passphrase, using the Ansible `user` module).
4. Authorizes `user100` so SSH login using the fetched private key works:
   - Adds `user100`’s generated public key into `authorized_keys` on VM1.
   - Fetches VM1’s `user100` private key to the control node at `project02-n01760616/keys/user100_id_rsa`.

Sources:
- [`project02-n01760616/roles/user-n01760616/tasks/main.yaml`](project02-n01760616/roles/user-n01760616/tasks/main.yaml)
- [`project02-n01760616/roles/user-n01760616/vars/main.yaml`](project02-n01760616/roles/user-n01760616/vars/main.yaml)

### Step 3 — `datadisk-n01760616`

Partitions and mounts the data disk on each Linux VM:
- GPT label on `/dev/sdc`
- Partition 1: 4 GB XFS mounted at `/part1`
- Partition 2: 5 GB EXT4 mounted at `/part2`
- Persistent mounts via `ansible.builtin.mount`

Sources:
- [`project02-n01760616/roles/datadisk-n01760616/tasks/main.yaml`](project02-n01760616/roles/datadisk-n01760616/tasks/main.yaml)
- [`project02-n01760616/roles/datadisk-n01760616/vars/main.yaml`](project02-n01760616/roles/datadisk-n01760616/vars/main.yaml)

### Step 4 — `webserver-n01760616`

Configures Apache HTTP server on each Linux VM:
- Installs `httpd` via `dnf`
- Creates `vm1.html`, `vm2.html`, and `vm3.html` on the automation server containing each node’s FQDN
- Copies the correct file to each node as `/var/www/html/index.html` (mode `0444`)
- Starts the service via a handler (`notify: start apache`)
- Enables Apache to start on reboot using `systemd`

Sources:
- [`project02-n01760616/roles/webserver-n01760616/tasks/main.yaml`](project02-n01760616/roles/webserver-n01760616/tasks/main.yaml)
- [`project02-n01760616/roles/webserver-n01760616/vars/main.yaml`](project02-n01760616/roles/webserver-n01760616/vars/main.yaml)
- [`project02-n01760616/roles/webserver-n01760616/handlers/main.yaml`](project02-n01760616/roles/webserver-n01760616/handlers/main.yaml)

### Step 5 — Ansible triggered by Terraform

Terraform runs Ansible after infrastructure is ready:
- `project01-n01760616/main.tf` defines `null_resource.ansible_linux`
- `local-exec` runs `ansible-playbook` using `working_dir = ../project02-n01760616`
- This targets the `linux` inventory group

## Deployment / Validation Process

From `project-terraform-ansible/project02-n01760616`:
- `ansible --version` — verify Ansible is installed
- `ansible-playbook n01760616-playbook.yaml --syntax-check` — validate syntax
- `ansible-playbook n01760616-playbook.yaml` — run manually (optional)

From `project-terraform-ansible/project01-n01760616`:
- `terraform apply` — triggers Ansible automatically after provisioning

## Inventory setup note

`project02-n01760616/hosts` is excluded from version control (it contains plaintext Windows credentials).

Before running Ansible, create that file with the required format (Linux uses `ansible_host` FQDNs).

## Video link of deployment process:
https://humberital-my.sharepoint.com/:v:/r/personal/n01760616_humber_ca/Documents/CCGC%205502%20-%20Automation/Project/Video%20Recording/project02-deployment.mp4?d=w4973f318dde4407abb562533c7e38bce&csf=1&web=1&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=sxpRzk

## References
- https://docs.ansible.com/ansible/latest/index.html
- https://docs.ansible.com/ansible/latest/collections/ansible/builtin/
- https://docs.ansible.com/ansible/latest/collections/community/general/

