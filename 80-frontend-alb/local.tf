
locals {
    frontend_alb_sg_id = data.aws_ssm_parameter.frontend_alb_sg_id.value
    certificate_arn = data.aws_ssm_parameter.certificate_arn.value


    common_name = "${var.project}-${var.environment}"
    
   # ami_id = data.aws_ami.joindevops.id
    public_subnet_ids = split(",", data.aws_ssm_parameter.public_subnet_ids.value) # roboshop-dev-public-1a
    common_tags = {
        Project = "${var.project}"
        Environment = "${var.environment}"
        Terraform = "true"
    }
}

