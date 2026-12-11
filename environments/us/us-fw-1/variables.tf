variable "fortigate_username" {
  sensitive = true
}

variable "fortigate_password" {
  sensitive = true
}

variable "fw_name" {}

variable "fw_ip_address" {}

variable "fw_gateway" {}

variable "dns_primary" {}

variable "dns_secondary" {}

variable "ntp_server" {}

variable "session_timeout" {}

variable "interfaces" {
  type = map(any)
}