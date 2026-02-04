# POC: API Gateway with OpenAPI Specification

This project demonstrates how to use the OpenAPI Specification pattern to define an AWS API Gateway using Terraform.

## Purpose

Showcase the OpenAPI Specification pattern for API Gateway, separating API logic (routes, methods, integrations) from infrastructure code. This approach provides better maintainability, automatic documentation, and follows industry standards.

## Architecture

- **API Gateway REST**: Configured via OpenAPI Specification
- **2 Routes**:
  - `GET /users` - List users (mock response)
  - `GET /products` - List products (mock response)
  - `POST /products` - Create product (mock response)

## Project Structure

```
├── environments/              # Environment-specific configurations
│   └── dev/                   # Development environment
│       ├── config.tf          # Provider and backend configuration
│       ├── main.tf            # Environment-specific variables and module calls
│       └── backend.hcl.example # Backend configuration template
├── infrastructure/            # Reusable infrastructure modules
│   ├── aws_api_gateway.tf     # API Gateway resources
│   ├── openapi.yaml           # OpenAPI specification with route definitions
│   ├── outputs.tf             # Output values
│   └── variables.tf           # Input variables
└── README.md
```

## Deployment

### Backend Configuration

1. Copy the backend configuration example:
```bash
cd environments/dev
cp backend.hcl.example backend.hcl
```

2. Edit `backend.hcl` with your S3 bucket details:
```hcl
bucket = "your-terraform-state-bucket"
key    = "api-gateway-openapi/dev/terraform.tfstate"
region = "us-east-1"
```

**Note**: The `backend.hcl` file is ignored by git for security.

### Deploy Steps

1. Navigate to the environment:
```bash
cd environments/dev
```

2. Initialize Terraform with backend configuration:
```bash
terraform init -backend-config=backend.hcl
```

3. Review the plan:
```bash
terraform plan -out=tfplan
```

4. Apply changes:
```bash
terraform apply "tfplan"
```

5. After deployment, the API endpoint will be displayed in the output.

## Testing the API

Get the API URL:
```bash
terraform output api_url
```

Test the endpoints:
```bash
# List users
curl https://<api-id>.execute-api.us-east-1.amazonaws.com/dev/users

# List products
curl https://<api-id>.execute-api.us-east-1.amazonaws.com/dev/products

# Create product
curl -X POST https://<api-id>.execute-api.us-east-1.amazonaws.com/dev/products
```

## OpenAPI Pattern Benefits

1. **Separation of Concerns**: API logic (routes, methods, integrations) stays in the OpenAPI file, separated from Terraform infrastructure
2. **Automatic Documentation**: OpenAPI serves as API documentation
3. **Version Control**: Changes to OpenAPI trigger automatic redeployment via SHA1 trigger
4. **Industry Standard**: OpenAPI is widely supported by development tools
5. **Maintainability**: Easier to understand and modify API structure

## Cleanup

```bash
terraform destroy
```
