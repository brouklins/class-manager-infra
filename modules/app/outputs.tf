output "api_base_url" {
  value = aws_apigatewayv2_api.http.api_endpoint
}

output "api_lambda_function_name" {
  value = aws_lambda_function.api.function_name
}

output "cloudfront_distribution_domain_name" {
  value = aws_cloudfront_distribution.web.domain_name
}

output "cloudfront_distribution_id" {
  value = aws_cloudfront_distribution.web.id
}

output "cognito_domain" {
  value = aws_cognito_user_pool_domain.hosted_ui.domain
}

output "cognito_user_pool_client_id" {
  value = aws_cognito_user_pool_client.web.id
}

output "cognito_user_pool_id" {
  value = aws_cognito_user_pool.app.id
}

output "dynamodb_table_name" {
  value = aws_dynamodb_table.app.name
}

output "web_bucket_name" {
  value = aws_s3_bucket.web.bucket
}

