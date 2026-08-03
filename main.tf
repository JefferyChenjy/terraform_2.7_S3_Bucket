# Task Options
# Practical Task:
# Using terraform attach a 1 GB EBS volume onto a EC2 instance.
# The EBS volume must be in the same AZ as your EC2’s subnet
# You don’t have to format / mount the EBS volume
# Submission is the url to your public git repository with the working code.


module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  name = "${var.name_prefix}-ec2-instance"

  instance_type = "t3.micro"
  key_name      = "${var.key_name}"
  monitoring    = true
  subnet_id     = "${data.aws_subnet.public.id}"

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }

}


resource "aws_ebs_volume" "jeffery_ebs_volume" {
  availability_zone = "us-east-1a"
  size              = 1 # GB in size

  tags = {
    Name = "${var.name_prefix}-ebs-volume"
  }
}

resource "aws_volume_attachment" "ebs_attachment" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.jeffery_ebs_volume.id
  instance_id = module.ec2_instance.id
}

