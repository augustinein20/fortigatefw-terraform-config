variable "fw_name" {}

variable "fw_gateway" {}

variable "dns_primary" {}

variable "dns_secondary" {}

variable "ntp_server" {}

variable "session_timeout" {}

variable "interfaces" {
  type = map(object({
    gui_interface = string
    ip_cidr       = string
    comment       = string
  }))
}

variable "vdom" {
  type = string
}
