module "sg" {
    count = length(var.sg_name)
    source = "git::https://github.com/AIOPS-Prudhvi/terraform-aws-sg.git?ref=main"
    #sg_name = var.sg_names[count.index]
    environment = var.environment
    project = var.project
    vpc_id = local.vpc_id
    sg_name = replace(var.sg_name[count.index], "_", "-")
    #sg_tags = var.sg_tags[count.index]
}    