output "web_public_ips" {
  value = aws_instance.web[*].public_ip
}

output "lb_public_ip" {
  value = aws_instance.lb.public_ip
}

output "inventory" {
  value = <<-EOT
    [web]
    %{for i, s in aws_instance.web~}
    web${i + 1} ansible_host=${s.private_ip}
    %{endfor~}

    [loadbalancer]
    lb ansible_connection=local

    [all:vars]
    ansible_user=ubuntu
  EOT
}
