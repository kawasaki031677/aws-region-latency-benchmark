# AWS Region Latency Benchmark

A Terraform project for comparing HTTP latency across AWS regions.
It deploys an ALB (Application Load Balancer) and CloudFront distribution in each region,
and provides a script to measure latency.

## Features

- Infrastructure deployment across multiple AWS regions (Tokyo, Osaka, Singapore, Virginia, São Paulo)
- Simple HTTP endpoints using ALB and CloudFront
- Latency measurement script (calculates average/min/max time over 20 measurements)

## Prerequisites

- AWS CLI installed with appropriate credentials configured
- Terraform v1.15.1 or higher installed
- Bash environment (for running scripts)

## Installation and Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/aws-region-latency-benchmark.git
   cd aws-region-latency-benchmark
   ```

2. Manually create an S3 bucket and DynamoDB table (for Terraform backend):
   - S3 bucket: stores Terraform state files
   - DynamoDB table: for locking (primary key: LockID)

3. Edit `backend.tf` with the names of the S3 bucket and DynamoDB table you created.

4. Initialize Terraform:
   ```bash
   terraform init
   ```

5. Review the plan:
   ```bash
   terraform plan
   ```

6. Deploy the infrastructure:
   ```bash
   terraform apply
   ```

## Usage

### Deploying Infrastructure

Follow the installation steps above to deploy.
After deployment, run `terraform output` to view the ALB and CloudFront URLs.

### Measuring Latency

Measure latency against a deployed URL:

```bash
./script/measure_latency.sh <target URL>
```

Example:
```bash
./script/measure_latency.sh http://your-alb-url
```

The script sends 20 HTTP requests and displays the average/min/max response time in milliseconds.

## Directory Structure

```
/
├── backend.tf              # Terraform backend configuration
├── main.tf                 # Main Terraform configuration
├── output.tf               # Output definitions
├── providers.tf            # AWS provider configuration
├── variables.tf            # Variable definitions
├── README.md               # This file
├── LICENSE                 # License file
├── modules/
│   └── alb_fixed_response/ # ALB and CloudFront module
│       ├── main.tf
│       ├── output.tf
│       ├── variables.tf
│       └── versions.tf
└── script/
    └── measure_latency.sh  # Latency measurement script
```

## Notes

- This project is intended for testing purposes only. Use in production environments is not recommended.
- Deploying AWS resources will incur costs. Run `terraform destroy` to remove them when no longer needed.
- Update the S3 bucket name and DynamoDB table name in `backend.tf` with appropriate names before deploying.
