variable "region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "t3.micro"
  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.instance_type)
    error_message = "Use a free-tier size: t2.micro or t3.micro."
  }
}

variable "server_count" {
  default = 2
  validation {
    condition     = var.server_count >= 2 && var.server_count <= 4
    error_message = "server_count must be between 2 and 4."
  }
}

variable "my_ip" {
  description = "Your public IP with /32"
  type        = string
}
