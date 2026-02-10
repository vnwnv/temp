data "alicloud_zones" "vswitch" {
  available_resource_creation = "VSwitch"
}

data "alicloud_instance_types" "ecs" {
  availability_zone = coalesce(var.availability_zone, data.alicloud_zones.vswitch.zones[0].id)
  cpu_core_count    = 2
  memory_size       = 4
}

data "alicloud_images" "ubuntu_2204" {
  owners      = "system"
  most_recent = true
  name_regex  = "^ubuntu_22.*64"
}

locals {
  zone_id           = coalesce(var.availability_zone, data.alicloud_zones.vswitch.zones[0].id)
  selected_image_id = coalesce(var.image_id, data.alicloud_images.ubuntu_2204.images[0].id)
  instance_type     = coalesce(var.instance_type, data.alicloud_instance_types.ecs.instance_types[0].id)
}

resource "alicloud_vpc" "main" {
  vpc_name   = var.vpc_name
  cidr_block = var.vpc_cidr
  tags       = var.tags
}

resource "alicloud_vswitch" "main" {
  vpc_id       = alicloud_vpc.main.id
  zone_id      = local.zone_id
  cidr_block   = var.vswitch_cidr
  vswitch_name = var.vswitch_name
  tags         = var.tags
}

resource "alicloud_security_group" "main" {
  name        = var.security_group_name
  description = "Security group for ${var.instance_name}"
  vpc_id      = alicloud_vpc.main.id
  tags        = var.tags
}

resource "alicloud_security_group_rule" "ssh_ingress" {
  type              = "ingress"
  ip_protocol       = "tcp"
  nic_type          = "intranet"
  policy            = "accept"
  port_range        = "22/22"
  priority          = 1
  cidr_ip           = var.ssh_ingress_cidr
  security_group_id = alicloud_security_group.main.id
}

resource "alicloud_instance" "compute" {
  instance_name = var.instance_name
  image_id      = local.selected_image_id
  instance_type = local.instance_type

  vswitch_id      = alicloud_vswitch.main.id
  security_groups = [alicloud_security_group.main.id]

  internet_charge_type       = "PayByTraffic"
  internet_max_bandwidth_out = var.internet_max_bandwidth_out

  system_disk_category = var.system_disk_category
  system_disk_size     = var.system_disk_size
  password             = var.instance_password
  tags                 = var.tags
}
