# CIP-001 Infrastructure (Azure)

---

Terraform-based Infrastructure As Code (IaC) repository for the **CIP-001 Cloud Infrastructure Portfolio Project**, migrated from AWS to Azure. The goal is to provision and manage Azure resources required to securely host a static website and provide a backend for the contact form using Terraform, while keeping DNS in Amazon Route 53.

This repository contains:
- Terraform code to create the Azure infrastructure used by the website.
- Example Docker/Docker Compose files to run Terraform in a reproducible container.
- Outputs that surface the Storage/Front Door and Function App endpoints for deployment pipelines.

## Overview

The infrastructure provisions the following services:

- **Azure Storage (Static Website)**
- **Azure Front Door (Standard)**
- **Azure Functions**
- **Azure Communication Services (Email)**
- **Amazon Route 53** (DNS stays in AWS)

### Configuration

The infrastructure consists of three parts:
1. Terraform backend storage (Azure Storage account + container)
2. Static website hosting (Storage + Front Door + Route 53 records)
3. Contact form backend (Azure Functions + ACS Email + Route 53 DNS records)

#### 1. Terraform backend storage

The Terraform state is stored in Azure Storage using the `azurerm` backend. The backend storage account and container **must exist before** running `terraform init`.

#### 2. Static website hosting

- **Azure Storage Static Website**: Hosts the website content in the `$web` container.
- **Azure Front Door**: CDN + TLS termination with a managed certificate.
- **Route 53**: DNS records for the Front Door custom domain and validation token.

#### 3. Contact form backend

- **Azure Functions**: HTTP endpoint for the contact form.
- **Azure Communication Services Email**: Sends notification emails.
- **Route 53**: DNS records for ACS email domain verification (SPF/DKIM/DMARC).

The process of sending an email through the contact form is:

1. **User submits the contact form** on the website.
2. **Azure Function** receives the HTTP POST request, validates the payload, and formats the email.
3. **Azure Communication Services Email** sends the message to the sales address.
4. **Function** returns a response to the frontend indicating success or failure.

> The website source code is maintained separately at [github.com/MHooijberg/cip-001_website](https://github.com/MHooijberg/cip-001_website).

> The email function source code is maintained separately at [github.com/MHooijberg/cip-001_lambda-email-function](https://github.com/MHooijberg/cip-001_lambda-email-function) .

## Repository Structure

```
root/
├── src/
│   ├── environments/
│   │   ├── dev/
│   │   │   ├── backend.tf
│   │   │   ├── input.tfvars
│   │   │   ├── main.tf
│   │   │   ├── outputs.tf
│   │   │   └── variables.tf
│   │   └── prod/
│   │       ├── backend.tf
│   │       ├── input.tfvars
│   │       ├── main.tf
│   │       ├── outputs.tf
│   │       └── variables.tf
│   └── modules/
│       ├── function_notification/
│       └── static_website/
├── docker-compose.yml
├── Dockerfile
├── LICENSE
└── README.md
```

## Getting Started

1. **Clone this repository**
    ```sh
    git clone https://github.com/MHooijberg/cip-001_infrastructure-azure.git
    cd cip-001_infrastructure_azure
    ```

2. **Create Terraform backend storage (once)**

   You must create the backend storage account and container referenced in `src/environments/*/backend.tf` before running Terraform. For example:
    ```sh
    az group create -n rg-cip-001-tfstate -l westeurope
    az storage account create -n cip001tfstate -g rg-cip-001-tfstate -l westeurope --sku Standard_LRS
    az storage container create -n tfstate --account-name cip001tfstate
    ```

3. **Configure credentials**

   - **Azure**: Use a Service Principal or Azure CLI auth.
     - Service Principal environment variables:
       - `ARM_SUBSCRIPTION_ID`
       - `ARM_TENANT_ID`
       - `ARM_CLIENT_ID`
       - `ARM_CLIENT_SECRET`
   - **AWS Route 53**: Ensure your AWS credentials are available (profile or env vars).

4. **Configure variables**
   Update `src/environments/dev/input.tfvars` or `src/environments/prod/input.tfvars` with your domain, email, and Azure settings.

5. **Initialize Terraform**
    ```sh
    docker compose run --rm terraform -chdir=/workspace/environments/dev init
    ```

6. **Plan the configuration**
    ```sh
    docker compose run --rm terraform -chdir=/workspace/environments/dev plan -var-file=input.tfvars
    ```

7. **Apply the configuration**
    ```sh
    docker compose run --rm terraform -chdir=/workspace/environments/dev apply -var-file=input.tfvars
    ```

## Deployment Notes

- **Static website**: Upload your build artifacts to the Storage account’s `$web` container.
  Example:
  ```sh
  az storage blob upload-batch -s ./dist -d '$web' --account-name <storage-account>
  ```

- **Functions**: Deploy code separately using your CI/CD pipeline or by setting `function_zip_path` in `input.tfvars` to a zip package for Terraform to deploy.

- **DNS**: Terraform creates all required Route 53 records for Front Door validation and ACS email domain verification. DNS propagation and certificate issuance can take several minutes.

> Note: Route 53 does not support CNAME records at the zone apex. Use a subdomain (like `cip-001.mhooijberg.com`) for Front Door.

## Security & operational notes

- Front Door uses Azure-managed certificates and enforces HTTPS.
- Azure Communication Services email domains require DNS verification (SPF/DKIM/DMARC).
- Monitor usage and set budget alerts for ACS and Function App usage.
- Consider adding WAF on Front Door if the site expects higher security requirements or traffic.

## License

This project is licensed under the GPL-3.0 License.

## Further reading & references

- Terraform docs: https://www.terraform.io/docs
- Azure Front Door: https://learn.microsoft.com/azure/frontdoor
- Azure Functions: https://learn.microsoft.com/azure/azure-functions
- Azure Communication Services Email: https://learn.microsoft.com/azure/communication-services/concepts/email/overview
- Route 53 docs: https://docs.aws.amazon.com/route53

---

Feel free to open issues or pull requests for improvements or questions.
