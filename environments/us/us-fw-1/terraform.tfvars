fw_name = "US-FW-1"

fw_ip_address = "192.168.1.25"

dns_primary = "8.8.8.8"

dns_secondary = "1.1.1.1"

ntp_server = "pool.ntp.org"

session_timeout = 480

interfaces = {

  port2 = {

    gui_interface = "port2"

    ip_cidr = "10.10.10.25 255.255.255.0"

    comment = "GREEN"

  }

  port3 = {

    gui_interface = "port3"

    ip_cidr = "10.10.20.25 255.255.255.0"

    comment = "DMZ"

  }

}