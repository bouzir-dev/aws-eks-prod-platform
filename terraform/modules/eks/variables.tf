variable "cluster_name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "private_subnets" {
  type = list(string)
}

variable "key_name" {
  type = string
}

variable "tags" {
  type = map(string)
}
