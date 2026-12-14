variable "digitalocean_token" {
  description = "DigitalOcean API token"
  type        = string
  sensitive   = true
}

variable "create_droplet" {
  description = "Whether to create the DigitalOcean Droplet"
  type        = bool
  default     = false
}
