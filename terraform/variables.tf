variable "aws_region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "eu-north-1"
}

variable "key_name" {
  description = "The name of the EC2 key pair"
  type        = string
  default     = "ansible-key"
}