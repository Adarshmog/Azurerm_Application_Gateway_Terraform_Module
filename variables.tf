variable "location" {
  default = "centralus"
}

variable "resource_group_name" {
  default = "appgw-rg"
}

variable "backend_ips" {
  type    = list(string)
  default = ["10.0.2.4", "10.0.2.5"]
}
