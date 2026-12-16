variable "monitor_alert_processing_rule_suppressions" {
  description = <<EOT
Map of monitor_alert_processing_rule_suppressions, attributes below
Required:
    - name
    - resource_group_name
    - scopes
Optional:
    - description
    - enabled
    - tags
    - condition (block):
        - alert_context (optional, block):
            - operator (required)
            - values (required)
        - alert_rule_id (optional, block):
            - operator (required)
            - values (required)
        - alert_rule_name (optional, block):
            - operator (required)
            - values (required)
        - description (optional, block):
            - operator (required)
            - values (required)
        - monitor_condition (optional, block):
            - operator (required)
            - values (required)
        - monitor_service (optional, block):
            - operator (required)
            - values (required)
        - severity (optional, block):
            - operator (required)
            - values (required)
        - signal_type (optional, block):
            - operator (required)
            - values (required)
        - target_resource (optional, block):
            - operator (required)
            - values (required)
        - target_resource_group (optional, block):
            - operator (required)
            - values (required)
        - target_resource_type (optional, block):
            - operator (required)
            - values (required)
    - schedule (block):
        - effective_from (optional)
        - effective_until (optional)
        - recurrence (optional, block):
            - daily (optional, block):
                - end_time (required)
                - start_time (required)
            - monthly (optional, block):
                - days_of_month (required)
                - end_time (optional)
                - start_time (optional)
            - weekly (optional, block):
                - days_of_week (required)
                - end_time (optional)
                - start_time (optional)
        - time_zone (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    scopes              = list(string)
    description         = optional(string)
    enabled             = optional(bool)
    tags                = optional(map(string))
    condition = optional(object({
      alert_context = optional(object({
        operator = string
        values   = list(string)
      }))
      alert_rule_id = optional(object({
        operator = string
        values   = list(string)
      }))
      alert_rule_name = optional(object({
        operator = string
        values   = list(string)
      }))
      description = optional(object({
        operator = string
        values   = list(string)
      }))
      monitor_condition = optional(object({
        operator = string
        values   = list(string)
      }))
      monitor_service = optional(object({
        operator = string
        values   = list(string)
      }))
      severity = optional(object({
        operator = string
        values   = list(string)
      }))
      signal_type = optional(object({
        operator = string
        values   = list(string)
      }))
      target_resource = optional(object({
        operator = string
        values   = list(string)
      }))
      target_resource_group = optional(object({
        operator = string
        values   = list(string)
      }))
      target_resource_type = optional(object({
        operator = string
        values   = list(string)
      }))
    }))
    schedule = optional(object({
      effective_from  = optional(string)
      effective_until = optional(string)
      recurrence = optional(object({
        daily = optional(list(object({
          end_time   = string
          start_time = string
        })))
        monthly = optional(list(object({
          days_of_month = list(number)
          end_time      = optional(string)
          start_time    = optional(string)
        })))
        weekly = optional(list(object({
          days_of_week = list(string)
          end_time     = optional(string)
          start_time   = optional(string)
        })))
      }))
      time_zone = optional(string)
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
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        can(regex("^([a-zA-Z\\d])[a-zA-Z\\d-_]*$", v.name))
      )
    ])
    error_message = "should begin with a letter or number, contain only letters, numbers, underscores and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        alltrue([for x in v.scopes : can(regex("^(/[^/]+/[^/]+)+$", x))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        v.schedule == null || (v.schedule.effective_from == null || (can(regex("^\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}$", v.schedule.effective_from))))
      )
    ])
    error_message = "expected date time format is 'yyyy'-'MM'-'dd'T'HH':'mm':'ss'."
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        v.schedule == null || (v.schedule.effective_until == null || (can(regex("^\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}$", v.schedule.effective_until))))
      )
    ])
    error_message = "expected date time format is 'yyyy'-'MM'-'dd'T'HH':'mm':'ss'."
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        v.schedule == null || (v.schedule.recurrence == null || (v.schedule.recurrence.daily == null || alltrue([for item in v.schedule.recurrence.daily : (can(regex("^\\d{2}:\\d{2}:\\d{2}$", item.start_time)))])))
      )
    ])
    error_message = "expected date time format is: 'HH':'mm':'ss'."
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        v.schedule == null || (v.schedule.recurrence == null || (v.schedule.recurrence.daily == null || alltrue([for item in v.schedule.recurrence.daily : (can(regex("^\\d{2}:\\d{2}:\\d{2}$", item.end_time)))])))
      )
    ])
    error_message = "expected date time format is: 'HH':'mm':'ss'."
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        v.schedule == null || (v.schedule.recurrence == null || (v.schedule.recurrence.weekly == null || alltrue([for item in v.schedule.recurrence.weekly : (item.start_time == null || (can(regex("^\\d{2}:\\d{2}:\\d{2}$", item.start_time))))])))
      )
    ])
    error_message = "expected date time format is: 'HH':'mm':'ss'."
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        v.schedule == null || (v.schedule.recurrence == null || (v.schedule.recurrence.weekly == null || alltrue([for item in v.schedule.recurrence.weekly : (item.end_time == null || (can(regex("^\\d{2}:\\d{2}:\\d{2}$", item.end_time))))])))
      )
    ])
    error_message = "expected date time format is: 'HH':'mm':'ss'."
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        v.schedule == null || (v.schedule.recurrence == null || (v.schedule.recurrence.monthly == null || alltrue([for item in v.schedule.recurrence.monthly : (item.start_time == null || (can(regex("^\\d{2}:\\d{2}:\\d{2}$", item.start_time))))])))
      )
    ])
    error_message = "expected date time format is: 'HH':'mm':'ss'."
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        v.schedule == null || (v.schedule.recurrence == null || (v.schedule.recurrence.monthly == null || alltrue([for item in v.schedule.recurrence.monthly : (item.end_time == null || (can(regex("^\\d{2}:\\d{2}:\\d{2}$", item.end_time))))])))
      )
    ])
    error_message = "expected date time format is: 'HH':'mm':'ss'."
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        v.schedule == null || (v.schedule.recurrence == null || (v.schedule.recurrence.monthly == null || alltrue([for item in v.schedule.recurrence.monthly : (alltrue([for x in item.days_of_month : x >= 1 && x <= 31]))])))
      )
    ])
    error_message = "must be between 1 and 31"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_processing_rule_suppressions : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 27 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

