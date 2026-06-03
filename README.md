# class-manager-infra

Infraestrutura AWS do MVP da plataforma `class-manager`.

## Objetivos

- Custos mínimos para um MVP
- Um único ambiente `prod`
- Terraform para recursos
- Terragrunt para orquestração e estado remoto

## Recursos provisionados

- Cognito User Pool + App Client + Hosted UI Domain
- DynamoDB single-table em `PAY_PER_REQUEST`
- Lambda única para a API
- API Gateway HTTP API com authorizer JWT
- S3 + CloudFront para frontend
- Alarmes básicos no CloudWatch

## Custo e decisões

- DynamoDB com `PAY_PER_REQUEST`
- Lambda única em `arm64`
- API Gateway HTTP API em vez de REST API
- Sem NAT, VPC ou RDS
- S3 + CloudFront sem domínio customizado no MVP
- Retenção curta de logs para reduzir custo

## Estrutura

```txt
modules/app
live/prod
```

## Uso local

```bash
terragrunt hclfmt
cd live/prod
terragrunt init
terragrunt plan
```

## Variáveis relevantes

- `AWS_REGION`
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`

## CI/CD

- Pull requests: `fmt` e `validate`
- `main`: `terragrunt apply` automático em `prod`

