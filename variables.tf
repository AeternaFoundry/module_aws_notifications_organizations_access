variable "notifications_organizations_accesses" {
  description = <<EOT
Map of notifications_organizations_accesses, attributes below
Required:
    - enabled
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    enabled = bool
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

