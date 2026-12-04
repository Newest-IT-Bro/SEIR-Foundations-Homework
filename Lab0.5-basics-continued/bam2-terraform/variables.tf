
variable "aws_region" {
  description = "Region for EC2 AND Bedrock calls (BAM 2.1 requirement: these must match)."
  type        = string
  default     = "us-east-1"
}

variable "key_name" {
  description = "Name of an EXISTING EC2 key pair in this Region (as shown in EC2 -> Key Pairs)."
  type        = string
}

variable "instance_type" {
  description = "Instance type. Confirm it is Free Tier / credit eligible for YOUR account."
  type        = string
  default     = "t3.micro"
}

variable "bedrock_model_id" {
  description = "Claude inference profile ID from the Bedrock console (us., eu., apac., or global.)."
  type        = string

  validation {
    condition     = can(regex("^(us|eu|apac|global)\\.", var.bedrock_model_id))
    error_message = "Use the inference profile ID (e.g. starts with 'eu.' in Europe), not the base model ID."
  }
}

variable "create_golden_ami" {
  description = "BAM 2.3 step 1: set true ONLY after the baked instance shows 'Installation complete.'"
  type        = bool
  default     = false
}

variable "launch_from_golden_ami" {
  description = "BAM 2.3 step 2: set true (with create_golden_ami) to launch an instance from the AMI."
  type        = bool
  default     = false
}