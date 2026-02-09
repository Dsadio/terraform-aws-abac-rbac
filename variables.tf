# ============================================================================
# VARIABLES
# ============================================================================

variable "aws_region" {
  description = "Région AWS"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environnement (Production, Development, etc.)"
  type        = string
  default     = "Production"
}

