
variable "fw_name" {
  type = string
}

variable "vdom" {
  type = string
}

variable "dns_primary" {
  type = string
}

variable "dns_secondary" {
  type = string
}

variable "ntp_server" {
  type = string
}

variable "session_timeout" {
  type = number
}

variable "interfaces" {
  type = map(object({
    gui_interface = string
    ip_cidr       = string
    comment       = string
  }))
}
