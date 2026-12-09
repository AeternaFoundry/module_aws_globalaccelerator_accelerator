variable "globalaccelerator_accelerators" {
  description = <<EOT
Map of globalaccelerator_accelerators, attributes below
Required:
    - name
Optional:
    - enabled
    - ip_address_type
    - ip_addresses
    - tags
    - tags_all
    - attributes (block):
        - flow_logs_enabled (optional)
        - flow_logs_s3_bucket (optional)
        - flow_logs_s3_prefix (optional)
    - timeouts (block):
        - create (optional)
        - update (optional)
EOT

  type = map(object({
    name            = string
    enabled         = optional(bool)
    ip_address_type = optional(string)
    ip_addresses    = optional(list(string))
    tags            = optional(map(string))
    tags_all        = optional(map(string))
    attributes = optional(object({
      flow_logs_enabled   = optional(bool)
      flow_logs_s3_bucket = optional(string)
      flow_logs_s3_prefix = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

