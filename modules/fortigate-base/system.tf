resource "fortios_system_dns" "dns" {

  primary   = var.dns_primary

  secondary = var.dns_secondary
}

resource "fortios_system_settings" "settings" {

  central_nat = "enable"
}

resource "fortios_system_sessionttl" "ttl" {

  default = var.session_timeout
}

resource "fortios_system_ntpserver" "ntp1" {

  id = 1

  server = var.ntp_server

}