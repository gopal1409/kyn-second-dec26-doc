variable "resource_group_name" { #after variables the name is user define
  description = "The name of the resource group"
  type        = string
  default     = "gopal-rg" #default value of the resource group
}

variable "location" { #after variables the name is user define
  description = "The location of the resource group"
  type        = string
  default     = "eastus" #default value of the location
  validation {
    condition     = contains(["eastus", "westus"], var.location)
    error_message = "location must be east us or west us"
  }
}

variable "vnet_name" {
  description = "the name of the virtual-network"
  type        = string
  default     = "kyn-vnet"
}

variable "vnet_address_space" {
  description = "vnet address space"
  type        = list(string)
  default     = ["172.31.0.0/16", "172.32.1.0/24", "172.33.1.0/24"]
}

variable "web_subnet_name" {
  description = "name of the subnet"
  type        = string
  default     = "web-subnet"
}

variable "web_subnet_address" {
  description = "web subnet address"
  type        = list(string)
  default     = ["172.31.1.0/24"]
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "business_unit" {
  type    = string
  default = "sap" #hrms
}
