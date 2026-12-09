resource "azurerm_sentinel_metadata" "sentinel_metadata" {
  for_each = var.sentinel_metadata

  content_id                 = each.value.content_id
  kind                       = each.value.kind
  name                       = each.value.name
  parent_id                  = each.value.parent_id
  workspace_id               = each.value.workspace_id
  threat_analysis_tactics    = each.value.threat_analysis_tactics
  providers                  = each.value.providers
  preview_images_dark        = each.value.preview_images_dark
  preview_images             = each.value.preview_images
  last_publish_date          = each.value.last_publish_date
  first_publish_date         = each.value.first_publish_date
  threat_analysis_techniques = each.value.threat_analysis_techniques
  dependency                 = each.value.dependency
  custom_version             = each.value.custom_version
  content_schema_version     = each.value.content_schema_version
  icon_id                    = each.value.icon_id
  version                    = each.value.version

  dynamic "author" {
    for_each = each.value.author != null ? [each.value.author] : []
    content {
      email = author.value.email
      link  = author.value.link
      name  = author.value.name
    }
  }

  dynamic "category" {
    for_each = each.value.category != null ? [each.value.category] : []
    content {
      domains   = category.value.domains
      verticals = category.value.verticals
    }
  }

  dynamic "source" {
    for_each = each.value.source != null ? [each.value.source] : []
    content {
      id   = source.value.id
      kind = source.value.kind
      name = source.value.name
    }
  }

  dynamic "support" {
    for_each = each.value.support != null ? [each.value.support] : []
    content {
      email = support.value.email
      link  = support.value.link
      name  = support.value.name
      tier  = support.value.tier
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

