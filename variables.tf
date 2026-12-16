variable "servicebus_namespace_customer_managed_keys" {
  description = <<EOT
Map of servicebus_namespace_customer_managed_keys, attributes below
Required:
    - key_vault_key_id
    - namespace_id
Optional:
    - infrastructure_encryption_enabled
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    key_vault_key_id                  = string
    namespace_id                      = string
    infrastructure_encryption_enabled = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicebus_namespace_customer_managed_keys : (
        can(regex("^(/[^/]+/[^/]+)+$", v.namespace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

