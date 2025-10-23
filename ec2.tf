module "mongodb" {
  source = "../terraform-aws-instance"
  ami_id = var.ami_id
  instance_type = var.instance_type
  sg_ids = var.sg_ids
  tags = var.tags
}

output "public_ip" {
  value = module.mongodb.public_ip
}

output "private_ip" {
  value = module.mongodb.private_ip
}

output "instance_id" {
  value = module.mongodb.instance_id
}