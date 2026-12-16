variable "public_maintenance_configurations_lookup" {
  description = <<EOT
Map of public_maintenance_configurations_lookup, attributes below
Optional:
    - location
    - recur_every
    - scope
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    location    = optional(string)
    recur_every = optional(string)
    scope       = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.public_maintenance_configurations_lookup : (
        v.scope == null || (contains(["Extension", "Host", "InGuestPatch", "OSImage", "SQLDB", "SQLManagedInstance"], v.scope))
      )
    ])
    error_message = "must be one of: \"Extension\", \"Host\", \"InGuestPatch\", \"OSImage\", \"SQLDB\", \"SQLManagedInstance\""
  }
  validation {
    condition = alltrue([
      for k, v in var.public_maintenance_configurations_lookup : (
        v.recur_every == null || (contains(["Monday-Thursday", "Friday-Sunday"], v.recur_every))
      )
    ])
    error_message = "must be one of: \"Monday-Thursday\", \"Friday-Sunday\""
  }
}

