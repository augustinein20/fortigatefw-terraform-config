fw_name = "US-FW-1"

fw_ip_address = "192.168.1.25"

fw_gateway = "192.168.1.1"

dns_primary = "8.8.8.8"

dns_secondary = "1.1.1.1"

ntp_server = "pool.ntp.org"

session_timeout = 480

interfaces = {

  port1 = {

    gui_interface = "port1"

    ip_cidr = "192.168.1.25/24"

    comment = "WAN"

  }

  port2 = {

    gui_interface = "port2"

    ip_cidr = "10.10.20.15/24"

    comment = "GREEN"

  }

  port3 = {

    gui_interface = "port3"

    ip_cidr = "172.16.10.15/24"

    comment = "DMZ"

  }

  port4 = {

    gui_interface = "port4"

    ip_cidr = "10.10.10.15/24"

    comment = "LAN"

  }

}