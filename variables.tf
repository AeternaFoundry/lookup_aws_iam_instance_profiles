variable "iam_instance_profiles_lookup" {
  description = <<EOT
Map of iam_instance_profiles_lookup, attributes below
Required:
    - role_name
EOT

  type = map(object({
    role_name = string
  }))
  validation {
    condition = alltrue([
      for k, v in var.iam_instance_profiles_lookup : (
        (can(regex("^[\\w+=,.@-]*$", v.role_name)))
      )
    ])
    error_message = "all of: must match [\\w+=,.@-] (1 further check(s) enforced by the provider, not mirrored here)"
  }
}

