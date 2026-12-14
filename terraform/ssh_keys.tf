resource "digitalocean_ssh_key" "iac" {
  name       = "iac-digitalocean"
  public_key = file(pathexpand("~/.ssh/id_ed25519_iac_digitalocean_v2.pub"))
}
