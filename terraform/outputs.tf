output "master_ip" {
  value = aws_instance.ansible_node[0].public_ip
}

output "worker_ips" {
  value = [
    aws_instance.ansible_node[1].public_ip,
    aws_instance.ansible_node[2].public_ip
  ]
}