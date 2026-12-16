variable "workloads_sap_single_node_virtual_instances" {
  description = <<EOT
Map of workloads_sap_single_node_virtual_instances, attributes below
Required:
    - app_location
    - environment
    - location
    - name
    - resource_group_name
    - sap_fqdn
    - sap_product
    - single_server_configuration (block):
        - app_resource_group_name (required)
        - database_type (optional)
        - disk_volume_configuration (optional, block):
            - number_of_disks (required)
            - size_in_gb (required)
            - sku_name (required)
            - volume_name (required)
        - secondary_ip_enabled (optional)
        - subnet_id (required)
        - virtual_machine_configuration (required, block):
            - image (required, block):
                - offer (required)
                - publisher (required)
                - sku (required)
                - version (required)
            - os_profile (required, block):
                - admin_username (required)
                - ssh_private_key (required)
                - ssh_public_key (required)
            - virtual_machine_size (required)
        - virtual_machine_resource_names (optional, block):
            - data_disk (optional, block):
                - names (required)
                - volume_name (required)
            - host_name (optional)
            - network_interface_names (optional)
            - os_disk_name (optional)
            - virtual_machine_name (optional)
Optional:
    - managed_resource_group_name
    - managed_resources_network_access_type
    - tags
    - identity (block):
        - identity_ids (required)
        - type (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    app_location                          = string
    environment                           = string
    location                              = string
    name                                  = string
    resource_group_name                   = string
    sap_fqdn                              = string
    sap_product                           = string
    managed_resource_group_name           = optional(string)
    managed_resources_network_access_type = optional(string)
    tags                                  = optional(map(string))
    single_server_configuration = object({
      app_resource_group_name = string
      database_type           = optional(string)
      disk_volume_configuration = optional(list(object({
        number_of_disks = number
        size_in_gb      = number
        sku_name        = string
        volume_name     = string
      })))
      secondary_ip_enabled = optional(bool)
      subnet_id            = string
      virtual_machine_configuration = object({
        image = object({
          offer     = string
          publisher = string
          sku       = string
          version   = string
        })
        os_profile = object({
          admin_username  = string
          ssh_private_key = string
          ssh_public_key  = string
        })
        virtual_machine_size = string
      })
      virtual_machine_resource_names = optional(object({
        data_disk = optional(list(object({
          names       = list(string)
          volume_name = string
        })))
        host_name               = optional(string)
        network_interface_names = optional(list(string))
        os_disk_name            = optional(string)
        virtual_machine_name    = optional(string)
      }))
    })
    identity = optional(object({
      identity_ids = set(string)
      type         = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        can(regex("^[A-Z][A-Z0-9][A-Z0-9]$", v.name))
      )
    ])
    error_message = "[from validate.SAPVirtualInstanceName: must match ^[A-Z][A-Z0-9][A-Z0-9]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(trimspace(v.app_location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.sap_fqdn) >= 2 && length(v.sap_fqdn) <= 34
      )
    ])
    error_message = "must be between 2 and 34 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.single_server_configuration.app_resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        !endswith(v.single_server_configuration.app_resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.single_server_configuration.app_resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        can(regex("^[-\\w._()]+$", v.single_server_configuration.app_resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.single_server_configuration.virtual_machine_configuration.image.offer) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        contains(["RedHat", "SUSE"], v.single_server_configuration.virtual_machine_configuration.image.publisher)
      )
    ])
    error_message = "must be one of: \"RedHat\", \"SUSE\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.single_server_configuration.virtual_machine_configuration.image.sku) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.single_server_configuration.virtual_machine_configuration.image.version) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.single_server_configuration.virtual_machine_configuration.os_profile.admin_username) >= 1 && length(v.single_server_configuration.virtual_machine_configuration.os_profile.admin_username) <= 64
      )
    ])
    error_message = "must be between 1 and 64 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.single_server_configuration.virtual_machine_configuration.os_profile.ssh_private_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.single_server_configuration.virtual_machine_configuration.os_profile.ssh_public_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        length(v.single_server_configuration.virtual_machine_configuration.virtual_machine_size) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.single_server_configuration.database_type == null || (contains(["DB2", "HANA"], v.single_server_configuration.database_type))
      )
    ])
    error_message = "must be one of: \"DB2\", \"HANA\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.single_server_configuration.disk_volume_configuration == null || alltrue([for item in v.single_server_configuration.disk_volume_configuration : (contains(["backup", "hana/data", "hana/log", "hana/shared", "os", "usr/sap"], item.volume_name))])
      )
    ])
    error_message = "must be one of: \"backup\", \"hana/data\", \"hana/log\", \"hana/shared\", \"os\", \"usr/sap\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.single_server_configuration.disk_volume_configuration == null || alltrue([for item in v.single_server_configuration.disk_volume_configuration : (item.number_of_disks >= 1)])
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.single_server_configuration.disk_volume_configuration == null || alltrue([for item in v.single_server_configuration.disk_volume_configuration : (contains(["Premium_LRS", "PremiumV2_LRS", "Premium_ZRS", "Standard_LRS", "StandardSSD_LRS", "StandardSSD_ZRS", "UltraSSD_LRS"], item.sku_name))])
      )
    ])
    error_message = "must be one of: \"Premium_LRS\", \"PremiumV2_LRS\", \"Premium_ZRS\", \"Standard_LRS\", \"StandardSSD_LRS\", \"StandardSSD_ZRS\", \"UltraSSD_LRS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.single_server_configuration.virtual_machine_resource_names == null || (v.single_server_configuration.virtual_machine_resource_names.data_disk == null || alltrue([for item in v.single_server_configuration.virtual_machine_resource_names.data_disk : (contains(["default"], item.volume_name))]))
      )
    ])
    error_message = "must be one of: \"default\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.single_server_configuration.virtual_machine_resource_names == null || (v.single_server_configuration.virtual_machine_resource_names.data_disk == null || alltrue([for item in v.single_server_configuration.virtual_machine_resource_names.data_disk : (alltrue([for x in item.names : length(x) >= 1 && length(x) <= 80]))]))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.single_server_configuration.virtual_machine_resource_names == null || (v.single_server_configuration.virtual_machine_resource_names.host_name == null || (length(v.single_server_configuration.virtual_machine_resource_names.host_name) >= 1 && length(v.single_server_configuration.virtual_machine_resource_names.host_name) <= 13))
      )
    ])
    error_message = "must be between 1 and 13 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.single_server_configuration.virtual_machine_resource_names == null || (v.single_server_configuration.virtual_machine_resource_names.network_interface_names == null || (alltrue([for x in v.single_server_configuration.virtual_machine_resource_names.network_interface_names : can(regex("^[0-9a-zA-Z][0-9a-zA-Z_.-]{0,62}[0-9a-zA-Z_]$", x))])))
      )
    ])
    error_message = "[from networkValidate.NetworkInterfaceName: must match ^[0-9a-zA-Z][0-9a-zA-Z_.-]{0,62}[0-9a-zA-Z_]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.single_server_configuration.virtual_machine_resource_names == null || (v.single_server_configuration.virtual_machine_resource_names.os_disk_name == null || (length(v.single_server_configuration.virtual_machine_resource_names.os_disk_name) >= 1 && length(v.single_server_configuration.virtual_machine_resource_names.os_disk_name) <= 80))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.single_server_configuration.virtual_machine_resource_names == null || (v.single_server_configuration.virtual_machine_resource_names.virtual_machine_name == null || ((length(trimspace(v.single_server_configuration.virtual_machine_resource_names.virtual_machine_name)) > 0) && (length(v.single_server_configuration.virtual_machine_resource_names.virtual_machine_name) >= 1 && length(v.single_server_configuration.virtual_machine_resource_names.virtual_machine_name) <= 80) && (can(regex("^[a-zA-Z0-9._-]+$", v.single_server_configuration.virtual_machine_resource_names.virtual_machine_name))) && (can(regex("^[a-zA-Z0-9]", v.single_server_configuration.virtual_machine_resource_names.virtual_machine_name))) && (can(regex("\\w$", v.single_server_configuration.virtual_machine_resource_names.virtual_machine_name))) && (!can(regex("^\\d+$", v.single_server_configuration.virtual_machine_resource_names.virtual_machine_name)))))
      )
    ])
    error_message = "all of: must not be empty or only whitespace; must be between 1 and 80 characters; may only contain alphanumeric characters, dots, dashes and underscores; must begin with an alphanumeric character; must end with an alphanumeric character or underscore; cannot contain only numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        contains(["NonProd", "Prod"], v.environment)
      )
    ])
    error_message = "must be one of: \"NonProd\", \"Prod\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        contains(["ECC", "Other", "S4HANA"], v.sap_product)
      )
    ])
    error_message = "must be one of: \"ECC\", \"Other\", \"S4HANA\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.identity == null || (contains(["UserAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.identity == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.managed_resource_group_name == null || (length(v.managed_resource_group_name) <= 90)
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.managed_resource_group_name == null || (!endswith(v.managed_resource_group_name, "."))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.managed_resource_group_name == null || (length(v.managed_resource_group_name) != 0)
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.managed_resource_group_name == null || (can(regex("^[-\\w._()]+$", v.managed_resource_group_name)))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.managed_resources_network_access_type == null || (contains(["Private", "Public"], v.managed_resources_network_access_type))
      )
    ])
    error_message = "must be one of: \"Private\", \"Public\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_single_node_virtual_instances : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

