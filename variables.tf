variable "sentinel_metadata" {
  description = <<EOT
Map of sentinel_metadata, attributes below
Required:
    - content_id
    - kind
    - name
    - parent_id
    - workspace_id
Optional:
    - content_schema_version
    - custom_version
    - dependency
    - first_publish_date
    - icon_id
    - last_publish_date
    - preview_images
    - preview_images_dark
    - providers
    - threat_analysis_tactics
    - threat_analysis_techniques
    - version
    - author (block):
        - email (optional)
        - link (optional)
        - name (optional)
    - category (block):
        - domains (optional)
        - verticals (optional)
    - source (block):
        - id (optional)
        - kind (required)
        - name (optional)
    - support (block):
        - email (optional)
        - link (optional)
        - name (optional)
        - tier (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    content_id                 = string
    kind                       = string
    name                       = string
    parent_id                  = string
    workspace_id               = string
    content_schema_version     = optional(string)
    custom_version             = optional(string)
    dependency                 = optional(string)
    first_publish_date         = optional(string)
    icon_id                    = optional(string)
    last_publish_date          = optional(string)
    preview_images             = optional(list(string))
    preview_images_dark        = optional(list(string))
    providers                  = optional(list(string))
    threat_analysis_tactics    = optional(list(string))
    threat_analysis_techniques = optional(list(string))
    version                    = optional(string)
    author = optional(object({
      email = optional(string)
      link  = optional(string)
      name  = optional(string)
    }))
    category = optional(object({
      domains   = optional(list(string))
      verticals = optional(list(string))
    }))
    source = optional(object({
      id   = optional(string)
      kind = string
      name = optional(string)
    }))
    support = optional(object({
      email = optional(string)
      link  = optional(string)
      name  = optional(string)
      tier  = string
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
      for k, v in var.sentinel_metadata : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        can(regex("^(/[^/]+/[^/]+)+$", v.workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        length(v.content_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        contains(["AnalyticsRule", "AnalyticsRuleTemplate", "AutomationRule", "AzureFunction", "DataConnector", "DataType", "HuntingQuery", "InvestigationQuery", "LogicAppsCustomConnector", "Parser", "Playbook", "PlaybookTemplate", "Solution", "Watchlist", "WatchlistTemplate", "Workbook", "WorkbookTemplate"], v.kind)
      )
    ])
    error_message = "must be one of: \"AnalyticsRule\", \"AnalyticsRuleTemplate\", \"AutomationRule\", \"AzureFunction\", \"DataConnector\", \"DataType\", \"HuntingQuery\", \"InvestigationQuery\", \"LogicAppsCustomConnector\", \"Parser\", \"Playbook\", \"PlaybookTemplate\", \"Solution\", \"Watchlist\", \"WatchlistTemplate\", \"Workbook\", \"WorkbookTemplate\""
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        can(regex("^(/[^/]+/[^/]+)+$", v.parent_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.source == null || (contains(["Community", "LocalWorkspace", "Solution", "SourceRepository"], v.source.kind))
      )
    ])
    error_message = "must be one of: \"Community\", \"LocalWorkspace\", \"Solution\", \"SourceRepository\""
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.source == null || (v.source.name == null || (length(v.source.name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.source == null || (v.source.id == null || (length(v.source.id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.author == null || (v.author.name == null || (length(v.author.name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.author == null || (v.author.email == null || (length(v.author.email) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.author == null || (v.author.link == null || (length(v.author.link) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.support == null || (contains(["Community", "Microsoft", "Partner"], v.support.tier))
      )
    ])
    error_message = "must be one of: \"Community\", \"Microsoft\", \"Partner\""
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.support == null || (v.support.name == null || (length(v.support.name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.support == null || (v.support.email == null || (length(v.support.email) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.support == null || (v.support.link == null || (length(v.support.link) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.dependency == null || (can(jsondecode(v.dependency)))
      )
    ])
    error_message = "must be valid JSON"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.category == null || (v.category.domains == null || (alltrue([for x in v.category.domains : length(x) > 0])))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.category == null || (v.category.verticals == null || (alltrue([for x in v.category.verticals : length(x) > 0])))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.providers == null || (alltrue([for x in v.providers : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.content_schema_version == null || (length(v.content_schema_version) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.custom_version == null || (length(v.custom_version) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.icon_id == null || (length(v.icon_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.preview_images == null || (alltrue([for x in v.preview_images : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.preview_images_dark == null || (alltrue([for x in v.preview_images_dark : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.threat_analysis_tactics == null || (alltrue([for x in v.threat_analysis_tactics : contains(["Reconnaissance", "ResourceDevelopment", "InitialAccess", "Execution", "Persistence", "PrivilegeEscalation", "DefenseEvasion", "CredentialAccess", "Discovery", "LateralMovement", "Collection", "CommandAndControl", "Exfiltration", "Impact", "ImpairProcessControl", "InhibitResponseFunction"], x)]))
      )
    ])
    error_message = "must be one of: \"Reconnaissance\", \"ResourceDevelopment\", \"InitialAccess\", \"Execution\", \"Persistence\", \"PrivilegeEscalation\", \"DefenseEvasion\", \"CredentialAccess\", \"Discovery\", \"LateralMovement\", \"Collection\", \"CommandAndControl\", \"Exfiltration\", \"Impact\", \"ImpairProcessControl\", \"InhibitResponseFunction\""
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.threat_analysis_techniques == null || (alltrue([for x in v.threat_analysis_techniques : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_metadata : (
        v.version == null || (length(v.version) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

