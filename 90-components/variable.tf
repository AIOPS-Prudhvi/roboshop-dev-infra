variable "domain_name" {
    default = "prudhvi.store"
}
variable "zone_id" {
  type        = string
  default     = "Z0970256W74FS2R5N49F"
}

variable "project" {
  type        = string
  default     = "roboshop"
}

variable "environment" {
  type        = string
  default     = "dev"
}

variable "components" {
  default = {
    catalogue = {
      #rule_priority = 10
      app_version = "v3"
    }
  }
}