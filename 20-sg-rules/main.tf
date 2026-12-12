### MongoDB ###
# MongoDB is accepting connections from catalogue on port number 27017
resource "aws_vpc_security_group_ingress_rule" "mongodb_catalogue" {
  security_group_id = local.mongodb_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.catalogue_sg_id # source, where is traffic is coming from
  from_port                    = 27017
  ip_protocol                  = "tcp"
  to_port                      = 27017
}
# MongoDB is accepting connections from user on port number 27017
resource "aws_vpc_security_group_ingress_rule" "mongodb_user" {
  security_group_id = local.mongodb_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.user_sg_id # source, where is traffic is coming from
  from_port                    = 27017
  ip_protocol                  = "tcp"
  to_port                      = 27017
}
# MongoDB is accepting connections from bastion on port number 22
resource "aws_vpc_security_group_ingress_rule" "mongodb_bastion" {
  security_group_id = local.mongodb_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

### Redis ###
# Redis is accepting connections from user on port number 6379
resource "aws_vpc_security_group_ingress_rule" "redis_user" {
  security_group_id = local.redis_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.user_sg_id # source, where is traffic is coming from
  from_port                    = 6379
  ip_protocol                  = "tcp"
  to_port                      = 6379
}
# Redis is accepting connections from cart on port number 6379
resource "aws_vpc_security_group_ingress_rule" "redis_cart" {
  security_group_id = local.redis_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.cart_sg_id # source, where is traffic is coming from
  from_port                    = 6379
  ip_protocol                  = "tcp"
  to_port                      = 6379
}
# Redis is accepting connections from bastion on port number 22
resource "aws_vpc_security_group_ingress_rule" "redis_bastion" {
  security_group_id = local.redis_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

### MySQL ###
# MySQL is accepting connections from shipping on port number 3306
resource "aws_vpc_security_group_ingress_rule" "mysql_shipping" {
  security_group_id = local.mysql_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.shipping_sg_id # source, where is traffic is coming from
  from_port                    = 3306
  ip_protocol                  = "tcp"
  to_port                      = 3306
}
# MySQl is accepting connections from bastion on port number 22
resource "aws_vpc_security_group_ingress_rule" "mysql_bastion" {
  security_group_id = local.mysql_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

### RabbitMQ ###
# RabbitMQ is accepting connections from paymet on port number 5672
resource "aws_vpc_security_group_ingress_rule" "rabbitmq_payment" {
  security_group_id = local.rabbitmq_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.payment_sg_id # source, where is traffic is coming from
  from_port                    = 5672
  ip_protocol                  = "tcp"
  to_port                      = 5672
}
# RabbitMQ is accepting connections from bastion on port number 22
resource "aws_vpc_security_group_ingress_rule" "rabbitmq_bastion" {
  security_group_id = local.rabbitmq_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}


### Catalogue ###
# Catalogue is accepting connections from backend_alb on port number 8080
resource "aws_vpc_security_group_ingress_rule" "catalogue_backend_alb" {
  security_group_id = local.catalogue_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.backend_alb_sg_id # source, where is traffic is coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}
# Catalogue is accepting connections from cart on port number 8080
resource "aws_vpc_security_group_ingress_rule" "catalogue_cart" {
  security_group_id = local.catalogue_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.cart_sg_id # source, where is traffic is coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}
# Catalogue is accepting connections from bastion on port number 22
resource "aws_vpc_security_group_ingress_rule" "catalogue_bastion" {
  security_group_id = local.catalogue_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

### User ###
# User is accepting connections from backend_alb on port number 8080
resource "aws_vpc_security_group_ingress_rule" "user_backend_alb" {
  security_group_id = local.user_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.backend_alb_sg_id # source, where is traffic is coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}
# User is accepting connections from payment on port number 8080
resource "aws_vpc_security_group_ingress_rule" "user_payment" {
  security_group_id = local.user_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.payment_sg_id # source, where is traffic is coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}
# User is accepting connections from bastion on port number 22
resource "aws_vpc_security_group_ingress_rule" "user_bastion" {
  security_group_id = local.user_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

### Cart ###
# Cart is accepting connections from backend_alb on port number 8080
resource "aws_vpc_security_group_ingress_rule" "cart_backend_alb" {
  security_group_id = local.cart_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.backend_alb_sg_id # source, where is traffic is coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}
# Cart is accepting connections from shipping on port number 8080
resource "aws_vpc_security_group_ingress_rule" "cart_shipping" {
  security_group_id = local.cart_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.shipping_sg_id # source, where is traffic is coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}
# Cart is accepting connections from payment on port number 8080
resource "aws_vpc_security_group_ingress_rule" "cart_payment" {
  security_group_id = local.cart_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.payment_sg_id # source, where is traffic is coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}
# Cart is accepting connections from bastion on port number 22
resource "aws_vpc_security_group_ingress_rule" "cart_bastion" {
  security_group_id = local.cart_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

### shipping ###
# Shipping is accepting connections from backend_alb on port number 8080
resource "aws_vpc_security_group_ingress_rule" "shipping_backend_alb" {
  security_group_id = local.shipping_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.backend_alb_sg_id # source, where is traffic is coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}
# shipping is accepting connections from bastion on port number 22
resource "aws_vpc_security_group_ingress_rule" "shipping_bastion" {
  security_group_id = local.shipping_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

### Payment ###
# Payment is accepting connections from backend_alb on port number 8080
resource "aws_vpc_security_group_ingress_rule" "payment_backend_alb" {
  security_group_id = local.payment_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.backend_alb_sg_id # source, where is traffic is coming from
  from_port                    = 8080
  ip_protocol                  = "tcp"
  to_port                      = 8080
}
# Payment is accepting connections from bastion on port number 22
resource "aws_vpc_security_group_ingress_rule" "payment_bastion" {
  security_group_id = local.payment_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

### Backend ALB ###
# Backend_alb is accepting connections from frontend on port number 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_frontend" {
  security_group_id = local.backend_alb_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.frontend_sg_id # source, where is traffic is coming from
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}
# Backend_alb is accepting connections from bastion on port number 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_bastion" {
  security_group_id = local.backend_alb_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}
# Backend_alb is accepting connections from VPN on port number 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_vpn" {
  security_group_id = local.backend_alb_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.vpn_sg_id # source, where is traffic is coming from
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

### Frontend ###
# Frontend is accepting connections from frontend_alb on port number 80
resource "aws_vpc_security_group_ingress_rule" "frontend_frontend_alb" {
  security_group_id = local.frontend_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.frontend_alb_sg_id # source, where is traffic is coming from
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}
# Frontend is accepting connections from bastion on port number 22
resource "aws_vpc_security_group_ingress_rule" "frontend_bastion" {
  security_group_id = local.frontend_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}
# Frontend is accepting connections from vpn on port number 22
resource "aws_vpc_security_group_ingress_rule" "frontend_vpn" {
  security_group_id = local.frontend_sg_id # Destination where you are creating the rule

  referenced_security_group_id = local.vpn_sg_id # source, where is traffic is coming from
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}


### Frontend_ALB ###
# Frontend_alb is accepting connections from public_http on port number 80
resource "aws_vpc_security_group_ingress_rule" "frontend_alb_public_http" {
  security_group_id = local.frontend_alb_sg_id # Destination where you are creating the rule

  cidr_ipv4   = "0.0.0.0/0" # source, where is traffic is coming from
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}
# Frontend_alb is accepting connections from public_https on port number 443
resource "aws_vpc_security_group_ingress_rule" "frontend_alb_public_https" {
  security_group_id = local.frontend_alb_sg_id # Destination where you are creating the rule

  cidr_ipv4   = "0.0.0.0/0" # source, where is traffic is coming from
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}


### Bastion ###

# Bastion is accepting connections from mylaptop 
resource "aws_vpc_security_group_ingress_rule" "bastion_mylaptop" {
  security_group_id = local.bastion_sg_id # Destination where you are creating the rule

  cidr_ipv4   = "${local.my_ipv4}/32" # source, where is traffic is coming from
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}
