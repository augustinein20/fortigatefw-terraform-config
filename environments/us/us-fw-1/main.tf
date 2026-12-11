module "fortigate_base" {

  source = "../../../modules/fortigate-base"

  fw_name = var.fw_name

  vdom = "root"

  dns_primary = var.dns_primary

  dns_secondary = var.dns_secondary

  ntp_server = var.ntp_server

  session_timeout = var.session_timeout

  interfaces = var.interfaces

}