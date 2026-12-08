variable "hosts" {
  type        = any
  description = "Hosts to configure: a map of names to addresses, or to host objects with an address and optional host_key, user, port, private_key_file or jump_hosts."
}

variable "ssh_user" {
  type        = string
  default     = "root"
  description = "User to log in as."
}

variable "ssh_port" {
  type        = number
  default     = 22
  description = "SSH port."
}

variable "ssh_private_key_file" {
  type        = string
  default     = null
  description = "Path to a private key. When null, Conn3x uses the SSH agent."
}

variable "ssh_known_hosts_file" {
  type        = string
  default     = null
  description = "known_hosts file to check host keys against. When null, ~/.ssh/known_hosts."
}

variable "ssh_become" {
  type        = bool
  default     = false
  description = "Run commands as root through sudo."
}

variable "sdk_version" {
  type        = string
  default     = "10.0.405"
  description = "The .NET SDK release to install, such as \"10.0.405\". Change checksums with it."

  validation {
    condition     = can(regex("^[0-9]+\\.[0-9]+\\.[0-9]+$", var.sdk_version))
    error_message = "sdk_version must look like \"10.0.405\"."
  }
}

variable "checksums" {
  type        = map(string)
  description = "SHA-256 of the linux-x64 and linux-arm64 SDK tarballs. Microsoft publishes SHA-512, so check that first; the README shows how. Change these with sdk_version."
  default = {
    x64   = "503f51433c556f1e9c7dacfd2f30d0c77fa4a4d0d9fb0d80859255a15f7fd56f"
    arm64 = "3b0d8c79e3d1344218bc998a5e6bef2024a6d033826d246911a23d810097af69"
  }

  validation {
    condition     = alltrue([for c in values(var.checksums) : can(regex("^[0-9a-f]{64}$", c))])
    error_message = "Each of checksums must be a SHA-256 in lowercase hex."
  }
}

variable "telemetry" {
  type        = bool
  default     = false
  description = "Let the .NET CLI send Microsoft its usage telemetry. Off by default: the dotnet command sets DOTNET_CLI_TELEMETRY_OPTOUT=1."
}
