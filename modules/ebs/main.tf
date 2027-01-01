resource "aws_ebs_volume" "wp_data" {
  availability_zone = var.ec2_az
  size              = var.size

  tags = {
    Name = "wp-data"
  }
}

resource "aws_volume_attachment" "ebs_att" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.wp_data.id
  instance_id = var.ec2_id
}

