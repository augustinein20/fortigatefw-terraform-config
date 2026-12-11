terraform {

  required_version = ">= 1.8.0"

  required_providers {

    fortios = {

      source = "fortinetdev/fortios"

      version = "~> 1.21"

    }
  }
}

provider "fortios" {

  hostname = var.fw_ip_address

  username = var.fortigate_username

  password = var.fortigate_password

  insecure = true
}