variable "virtual_machine" {
  type = map(object({
    nic-name             = string
    location             = string
    resource_group_name  = string
    virtual_machine_name = string
    size                 = string
    admin_username       = string
    admin_password       = string
    subnet_name          = string
    virtual_network_name = string
    source_image_reference = map(string)
  }))
}
