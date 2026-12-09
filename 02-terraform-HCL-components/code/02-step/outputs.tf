output "aws_instance_arn" {
  description = "ARN of the launched EC2 instance"
  value       = aws_instance.hello_world.arn
}
