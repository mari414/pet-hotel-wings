variable "env" {
  type        = string
  description = "dev or prod"

validation {
    condition     = contains(["dev", "prod"], var.env)
    error_message = "env must be dev or prod."
  }
}

variable "owner" {
  type        = string
  description = "mariam"
}

variable "location" {
  type        = string
  description = "Azure region"
}


variable "guests" {
  type        = list(string)
  description = "list of pets, still and her friends"
}

variable "replication_type" {
  type        = string
  description = "LRS (cheap) or GRS (a copy in a second region)"
  default     = "LRS"
}

variable "wing_name" {
  type        = string
  description = "the wing"
}

variable "check_in_time" {
  type        = string
  description = "show this in the website"
  default     = "23:00"
}
