# Adopt the resources that already exist. State is local and not committed,
# so keep these blocks: they let a fresh clone rebuild it.
# Remove this file to create everything from scratch in another account.
import {
  to = aws_lambda_function.lambda_func
  id = "go-lambda-example"
}

import {
  to = aws_iam_role.lambda_exec
  id = "go-lambda-example-exec-role"
}

import {
  to = aws_iam_role_policy_attachment.basic_execution
  id = "go-lambda-example-exec-role/arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

import {
  to = aws_lambda_permission.lambda_permission
  id = "go-lambda-example/AllowAPIGatewayInvoke"
}

import {
  to = aws_api_gateway_rest_api.api
  id = "kawfs2676e"
}

import {
  to = aws_api_gateway_method.root
  id = "kawfs2676e/qw6tey5q70/GET"
}

import {
  to = aws_api_gateway_integration.root
  id = "kawfs2676e/qw6tey5q70/GET"
}

import {
  to = aws_api_gateway_deployment.api
  id = "kawfs2676e/2bg39v"
}

import {
  to = aws_api_gateway_stage.prod
  id = "kawfs2676e/prod"
}

import {
  to = aws_api_gateway_domain_name.domain
  id = "lambda.compile-error.net"
}

import {
  to = aws_api_gateway_base_path_mapping.domain
  id = "lambda.compile-error.net/"
}
