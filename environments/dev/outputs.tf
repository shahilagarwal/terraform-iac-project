output "alb_dns_name" {
  value = module.loadbalancer.alb_dns_name
}

output "ec2_public_ip" {
  value = module.compute.public_ip
}
output "db_endpoint" {
  value = module.database.db_endpoint
}
output "bucket_name" {
  value = module.storage.bucket_name
}