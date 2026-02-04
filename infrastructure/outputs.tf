output "api_gateway_url" {
  description = "API Gateway base URL"
  value       = aws_api_gateway_stage.stage.invoke_url
}

output "api_gateway_id" {
  description = "API Gateway ID"
  value       = aws_api_gateway_rest_api.api.id
}
