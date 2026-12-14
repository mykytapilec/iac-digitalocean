output "droplet_ipv4_address" {
  description = "Public IPv4 address of the Droplet"
  value       = one(digitalocean_droplet.iac[*].ipv4_address)
}

output "droplet_name" {
  description = "Name of the Droplet"
  value       = one(digitalocean_droplet.iac[*].name)
}
