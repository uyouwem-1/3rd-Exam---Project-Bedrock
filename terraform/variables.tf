variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "use_emulator" {
  type    = bool
  default = false
}

variable "emulator_endpoint" {
  type    = string
  default = "https://127.0.0.1:9297"
}

variable "emulator_ca_file" {
  type    = string
  default = "../evidence/emulator/ca.pem"
}

variable "emulator_credentials_file" {
  type    = string
  default = "../evidence/emulator/emulator_credentials"
}

variable "budget_email" {
  type    = string
  default = ""
}

variable "github_repo" {
  type    = string
  default = "uyouwem/3rd-exam-project-bedrock"
}