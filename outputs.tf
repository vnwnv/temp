output "vpc_id" {
  description = "VPC ID"
  value       = alicloud_vpc.main.id
}

output "vswitch_id" {
  description = "VSwitch ID"
  value       = alicloud_vswitch.main.id
}

output "security_group_id" {
  description = "Security Group ID"
  value       = alicloud_security_group.main.id
}

output "ecs_instance_id" {
  description = "ECS Instance ID"
  value       = alicloud_instance.compute.id
}

output "ecs_private_ip" {
  description = "ECS private IP"
  value       = alicloud_instance.compute.private_ip
}

output "ecs_public_ip" {
  description = "ECS public IP"
  value       = alicloud_instance.compute.public_ip
}
