output "bucket_name" {
  description = "The name of the S3 Bucket"
  value       = aws_s3_bucket.my_bucket.id
}

output "public_ip" {
  description = "The Public IP of the EC2 Web Server"
  value       = aws_instance.web_server.public_ip
}