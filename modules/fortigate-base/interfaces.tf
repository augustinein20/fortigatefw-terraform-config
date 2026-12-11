resource "fortios_system_interface" "interfaces" {

  for_each = var.interfaces

  vdom = "root"

  name = each.value.gui_interface

  mode = "static"

  ip = each.value.ip_cidr

  allowaccess = "ping https ssh http"

  alias = each.value.comment

}