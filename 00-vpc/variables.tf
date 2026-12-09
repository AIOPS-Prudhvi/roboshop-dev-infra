variable "project" {
  description = "Project name"
  type        = string
  default     = "roboshop"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

# variable "subnet_tags" {
#   description = "A map of tags to assign to the subnets"
#   type        = map(string)
#   default     = {
#     Name = 
#   }
# }