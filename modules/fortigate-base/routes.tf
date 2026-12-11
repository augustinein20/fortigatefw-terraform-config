resource "fortios_router_static" "default_route" {

  dst = "0.0.0.0/0"

  gateway = var.fw_gateway

  device = "port1"

}