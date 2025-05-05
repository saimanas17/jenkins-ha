output "efs_dns" {
  value = aws_efs_file_system.jenkins.dns_name
}
