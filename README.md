# IaC DigitalOcean

Infrastructure as Code project for provisioning and managing DigitalOcean infrastructure using Terraform.

This project is based on the [IaC DigitalOcean project roadmap](https://roadmap.sh/projects/iac-digitalocean).

## Project Goals

- Provision a DigitalOcean Droplet using Terraform.
- Configure SSH key authentication.
- Retrieve the Droplet's public IPv4 address.
- Verify remote server access over SSH.
- Explore server configuration automation with Ansible as a stretch goal.

## Technologies

- Terraform
- DigitalOcean
- Ubuntu Linux
- SSH
- Ansible (stretch goal)

## Prerequisites

Before using this project, make sure you have:

- [Terraform](https://developer.hashicorp.com/terraform/install) installed.
- A [DigitalOcean account](https://www.digitalocean.com/).
- A DigitalOcean Personal Access Token with the required permissions.
- An SSH key pair.

## Project Structure

```text
.
├── terraform/
│   ├── droplets.tf
│   ├── outputs.tf
│   ├── providers.tf
│   ├── ssh_keys.tf
│   ├── variables.tf
│   ├── versions.tf
│   └── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Configuration

### 1. Configure the DigitalOcean API token

Set the API token as an environment variable:

```bash
read -s "DO_TOKEN?Paste your DigitalOcean API token: "
echo
export TF_VAR_digitalocean_token="$DO_TOKEN"
unset DO_TOKEN
```

The token is passed to Terraform through the `TF_VAR_digitalocean_token` environment variable.

Never commit API tokens or store them in project files.

### 2. Configure the SSH public key

The Terraform configuration expects the public SSH key at:

```text
~/.ssh/id_ed25519_iac_digitalocean_v2.pub
```

Make sure the corresponding private key is available locally:

```text
~/.ssh/id_ed25519_iac_digitalocean_v2
```

If you use a different key pair, update the public key path in `terraform/ssh_keys.tf` accordingly.

## Usage

Run the following commands from the project root.

### 1. Initialize Terraform

```bash
terraform -chdir=terraform init
```

### 2. Validate the configuration

```bash
terraform -chdir=terraform fmt
terraform -chdir=terraform validate
```

### 3. Preview infrastructure creation

```bash
terraform -chdir=terraform plan -var="create_droplet=true"
```

### 4. Create the DigitalOcean Droplet

```bash
terraform -chdir=terraform apply -var="create_droplet=true"
```

Review the execution plan and type `yes` to confirm.

Terraform will provision an Ubuntu 24.04 Droplet and display its public IPv4 address.

### 5. Connect to the Droplet over SSH

Use the public IPv4 address returned by Terraform:

```bash
ssh -i ~/.ssh/id_ed25519_iac_digitalocean_v2 \
  -o IdentitiesOnly=yes \
  root@<DROPLET_PUBLIC_IP>
```

Replace `<DROPLET_PUBLIC_IP>` with the actual address.

### 6. Destroy the Droplet

When the server is no longer needed, preview the destruction plan:

```bash
terraform -chdir=terraform plan -var="create_droplet=false"
```

If the plan shows only the intended Droplet destruction, run:

```bash
terraform -chdir=terraform apply -var="create_droplet=false"
```

Review the plan and type `yes` to confirm.

The DigitalOcean SSH key resource is retained in Terraform state.

## Security

- Never commit DigitalOcean API tokens.
- Never commit private SSH keys.
- Never commit Terraform state files.
- Keep sensitive credentials outside version control.
- Review Terraform plans before applying infrastructure changes.
- Destroy cloud resources when they are no longer needed to avoid unnecessary costs.

## Project Status

- [x] Terraform project initialized.
- [x] DigitalOcean provider configured.
- [x] SSH public key registered with DigitalOcean.
- [x] Optional Droplet provisioning implemented.
- [x] Public IPv4 output configured.
- [x] SSH connectivity successfully tested.
- [x] Droplet destruction verified.
- [ ] Ansible server configuration automation (stretch goal).
