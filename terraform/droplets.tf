resource "digitalocean_droplet" "iac" {
  count = var.create_droplet ? 1 : 0

  name     = "iac-digitalocean"
  region   = "fra1"
  size     = "s-1vcpu-1gb"
  image    = "ubuntu-24-04-x64"
  ssh_keys = [digitalocean_ssh_key.iac.fingerprint]

  monitoring = true
}
