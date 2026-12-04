output "iam_role_name" {
  value = aws_iam_role.balerica.name
}

output "launch_template_id" {
  value = aws_launch_template.baked.id
}

output "launch_template_version" {
  value = aws_launch_template.baked.latest_version
}

output "baked_instance_id" {
  value = aws_instance.baked.id
}

output "baked_ssh" {
  value = "ssh -i ~/Downloads/${var.key_name}.pem ec2-user@${aws_instance.baked.public_dns}"
}

output "golden_ami_id" {
  value = try(aws_ami_from_instance.golden[0].id, null)
}

output "golden_snapshot_ids" {
  value = try([for d in aws_ami_from_instance.golden[0].ebs_block_device : d.snapshot_id], null)
}

output "golden_instance_id" {
  value = try(aws_instance.golden[0].id, null)
}

output "golden_ssh" {
  value = try("ssh -i ~/Downloads/${var.key_name}.pem ec2-user@${aws_instance.golden[0].public_dns}", null)
}