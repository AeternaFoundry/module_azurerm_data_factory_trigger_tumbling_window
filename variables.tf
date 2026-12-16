variable "data_factory_trigger_tumbling_windows" {
  description = <<EOT
Map of data_factory_trigger_tumbling_windows, attributes below
Required:
    - data_factory_id
    - frequency
    - interval
    - name
    - start_time
    - pipeline (block):
        - name (required)
        - parameters (optional)
Optional:
    - activated
    - additional_properties
    - annotations
    - delay
    - description
    - end_time
    - max_concurrency
    - retry (block):
        - count (required)
        - interval (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
    - trigger_dependency (block):
        - offset (optional)
        - size (optional)
        - trigger_name (optional)
EOT

  type = map(object({
    data_factory_id       = string
    frequency             = string
    interval              = number
    name                  = string
    start_time            = string
    activated             = optional(bool)
    additional_properties = optional(map(string))
    annotations           = optional(list(string))
    delay                 = optional(string)
    description           = optional(string)
    end_time              = optional(string)
    max_concurrency       = optional(number)
    pipeline = object({
      name       = string
      parameters = optional(map(string))
    })
    retry = optional(object({
      count    = number
      interval = optional(number)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
    trigger_dependency = optional(list(object({
      offset       = optional(string)
      size         = optional(string)
      trigger_name = optional(string)
    })))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        can(regex("^[A-Za-z0-9_][^<>*#.%&:\\\\+?/]*$", v.name))
      )
    ])
    error_message = "invalid name, see https://docs.microsoft.com/azure/data-factory/naming-rules"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        can(regex("^(/[^/]+/[^/]+)+$", v.data_factory_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        contains(["Hour", "Minute", "Month"], v.frequency)
      )
    ])
    error_message = "must be one of: \"Hour\", \"Minute\", \"Month\""
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        v.interval >= 1
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        can(regex("^[A-Za-z0-9_][^<>*#.%&:\\\\+?/]*$", v.pipeline.name))
      )
    ])
    error_message = "invalid name, see https://docs.microsoft.com/azure/data-factory/naming-rules"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        v.annotations == null || (alltrue([for x in v.annotations : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        v.delay == null || (can(regex("^\\-?((\\d+)\\.)?(\\d\\d):(60|([0-5][0-9])):(60|([0-5][0-9]))", v.delay)))
      )
    ])
    error_message = "invalid timespan, must be of format hh:mm:ss"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        v.max_concurrency == null || (v.max_concurrency >= 1 && v.max_concurrency <= 50)
      )
    ])
    error_message = "must be between 1 and 50"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        v.retry == null || (v.retry.count >= 1)
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        v.retry == null || (v.retry.interval == null || (v.retry.interval >= 0))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        v.trigger_dependency == null || alltrue([for item in v.trigger_dependency : (item.offset == null || (can(regex("^\\-?((\\d+)\\.)?(\\d\\d):(60|([0-5][0-9])):(60|([0-5][0-9]))", item.offset))))])
      )
    ])
    error_message = "invalid timespan, must be of format hh:mm:ss"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_tumbling_windows : (
        v.trigger_dependency == null || alltrue([for item in v.trigger_dependency : (item.size == null || (can(regex("^\\-?((\\d+)\\.)?(\\d\\d):(60|([0-5][0-9])):(60|([0-5][0-9]))", item.size))))])
      )
    ])
    error_message = "invalid timespan, must be of format hh:mm:ss"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

