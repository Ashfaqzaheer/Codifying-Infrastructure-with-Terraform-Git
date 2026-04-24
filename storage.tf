resource "aws_ebs_volume" "extra" {
  availability_zone = aws_instance.web.availability_zone
  size              = 10
  tags = {
    Name = "Extravolume"
  }
}
resource "aws_volume_attachment" "attach" {
  device_name = "/dev/xvdf"
  volume_id   = aws_ebs_volume.extra.id
  instance_id = aws_instance.web.id 
}