output "alb_urls" {
  value = {
    tokyo     = module.tokyo.alb_dns_name
    osaka     = module.osaka.alb_dns_name
    singapore = module.singapore.alb_dns_name
    virginia  = module.virginia.alb_dns_name
    saopaulo  = module.saopaulo.alb_dns_name
  }
}

output "cloudfront_urls" {
  value = {
    tokyo     = module.tokyo.cloudfront_domain_name
    osaka     = module.osaka.cloudfront_domain_name
    singapore = module.singapore.cloudfront_domain_name
    virginia  = module.virginia.cloudfront_domain_name
    saopaulo  = module.saopaulo.cloudfront_domain_name
  }
}