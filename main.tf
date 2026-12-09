resource "aws_notifications_organizations_access" "notifications_organizations_accesses" {
  for_each = var.notifications_organizations_accesses

  enabled = each.value.enabled

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

