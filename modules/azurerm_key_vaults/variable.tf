variable "kv9125" {
  type = map(object({
    kv_name                     = string
    resource_group_name         = string
    location                    = string
    enabled_for_disk_encryption = string
    soft_delete_retention_days  = number
    purge_protection_enabled    = string
  }))


}
