variable "name" {
    description = "The name of the Application Gateway."
    type        = string
  
}

variable "location" {
    description = "The Azure location where the Application Gateway will be deployed."
    type        = string
}

variable "resource_group_name" {
    description = "The name of the resource group in which to create the Application Gateway."
    type        = string
}

variable "subnet_id" {
    description = "The ID of the subnet in which to deploy the Application Gateway."
    type        = string
}

variable "backend_ip_addresses" {
    description = "A list of IP addresses for the backend address pool."
    type        = list(string)
}

