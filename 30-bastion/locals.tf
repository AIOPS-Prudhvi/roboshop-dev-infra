locals {
  bastion_sg_id = data.aws_ssm_parameter.bastion_sg_id.value
  public_subnet_ids = split(",",  data.aws_ssm_parameter.public_subnet_ids.value)[0]
  common_name = "${var.project}-${var.environment}"
  ami_id = data.aws_ami.joindevops.id
  common_tags = {
    Project     = "${var.project}"
    Environment = "${var.environment}"
    Terraform   = "true"
  }
}
