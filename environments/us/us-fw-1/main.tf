module "fortigate_base" {

  source = "../../../modules/fortigate-base"

  dns_primary = var.dns_primary

  dns_secondary = var.dns_secondary

  ntp_server = var.ntp_server

  session_timeout = var.session_timeout

}
