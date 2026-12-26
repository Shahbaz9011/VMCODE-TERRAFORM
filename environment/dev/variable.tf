variable "resource_group" {
  type = map(any)
}

variable "virtual_network" {
  type = map(object({
    name                = string
    address_space       = list(string)
    location            = string
    resource_group_name = string
  }))
}

variable "subnet" {
  type = map(any)
}

variable "public_ip" {
  type = map(any)
}

variable "vms" {
  type = map(any)
}