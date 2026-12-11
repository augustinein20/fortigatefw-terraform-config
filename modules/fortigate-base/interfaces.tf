
resource "fortios_system_interface" "interfaces" {

  for_each = var.interfaces

  vdom = var.vdom

  name = each.value.gui_interface

  type = "physical"

  mode = "static"

  ip = each.value.ip_cidr

  allowaccess = "ping https ssh"

  alias = each.value.comment

}
