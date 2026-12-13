# IaC DigitalOcean

Infrastructure as Code project for provisioning and managing DigitalOcean infrastructure using Terraform.

## Project Goals

- Provision DigitalOcean infrastructure using Terraform.
- Create and configure DigitalOcean Droplets.
- Manage SSH access securely.
- Validate infrastructure deployment and connectivity.
- Explore server configuration automation with Ansible.

## Project Structure

```text
.
├── terraform/
│   └── .gitkeep
├── .gitignore
└── README.md
```

## Prerequisites

- Terraform
- DigitalOcean account
- DigitalOcean API token
- SSH key pair

## Technologies

- Terraform
- DigitalOcean
- Linux
- Ansible (optional)

## Security

- Never commit API tokens, private SSH keys, or Terraform state files.
- Store sensitive credentials outside version control.
- Use environment variables for sensitive configuration.

## Status

Project initialization completed. Terraform configuration and infrastructure provisioning will be implemented in subsequent stages.
