variable "vpc_config" {
  description = "Contains the VPC configuration. More specifically, the required cidr_block and the VPC name."
  type = object({
    cidr_block = string
    name       = string
  })
}

variable "subnet_config" {
  description = <<EOT
	Accepts a map of subnet configurations. Each subnet configuration should contain:
	- cidr_block: The CIDR block for the subnet
	- public: A boolean indicating if the subnet is public (default: false)
	- az: The availability zone for the subnet
	EOT
  type = map(object({
    cidr_block = string
    public     = optional(bool, false)
    az         = string
  }))

  validation {
    condition = alltrue([
      for config in values(var.subnet_config) : can(cidrnetmask(config.cidr_block))
    ])
    error_message = "The cidr_block config option must contain a valid CIDR block."
  }
}
