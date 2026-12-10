
locals {
    backend_alb_sg_id = data.aws_ssm_parameter.backend_alb_sg_id.value

    common_name = "${var.project}-${var.environment}"
    
   # ami_id = data.aws_ami.joindevops.id
    private_subnet_ids = split(",", data.aws_ssm_parameter.private_subnet_ids.value) # roboshop-dev-public-1a
    common_tags = {
        Project = "${var.project}"
        Environment = "${var.environment}"
        Terraform = "true"
    }
}

