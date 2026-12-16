variable "api_management_identity_provider_twitters" {
  description = <<EOT
Map of api_management_identity_provider_twitters, attributes below
Required:
    - api_key (or both of the two fields below)
    - api_key_key_vault_id (with api_key_key_vault_secret_name, reads api_key from Key Vault instead)
    - api_key_key_vault_secret_name (with api_key_key_vault_id, reads api_key from Key Vault instead)
    - api_management_name
    - api_secret_key (or both of the two fields below)
    - api_secret_key_key_vault_id (with api_secret_key_key_vault_secret_name, reads api_secret_key from Key Vault instead)
    - api_secret_key_key_vault_secret_name (with api_secret_key_key_vault_id, reads api_secret_key from Key Vault instead)
    - resource_group_name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_key                              = optional(string)
    api_key_key_vault_id                 = optional(string)
    api_key_key_vault_secret_name        = optional(string)
    api_management_name                  = string
    api_secret_key                       = optional(string)
    api_secret_key_key_vault_id          = optional(string)
    api_secret_key_key_vault_secret_name = optional(string)
    resource_group_name                  = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        v.api_key != null || (v.api_key_key_vault_id != null && v.api_key_key_vault_secret_name != null)
      )
    ])
    error_message = "must set api_key, or both api_key_key_vault_id and api_key_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        v.api_secret_key != null || (v.api_secret_key_key_vault_id != null && v.api_secret_key_key_vault_secret_name != null)
      )
    ])
    error_message = "must set api_secret_key, or both api_secret_key_key_vault_id and api_secret_key_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        (v.api_key_key_vault_id == null) == (v.api_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both api_key_key_vault_id and api_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        (v.api_secret_key_key_vault_id == null) == (v.api_secret_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both api_secret_key_key_vault_id and api_secret_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        can(regex("^[0-9a-zA-Z-]{1,50}$", v.api_management_name))
      )
    ])
    error_message = "[from validate.ApiManagementServiceName: must match ^[0-9a-zA-Z-]{1,50}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        v.api_key == null || (length(v.api_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_twitters : (
        v.api_secret_key == null || (length(v.api_secret_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

