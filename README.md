
# Terraform Infrastructure – Mini Project

## Overview
This project demonstrates a modular Terraform setup for provisioning cloud infrastructure on AWS.
The goal is to show understanding of structure, modularity, and best practices rather than a fully production-ready implementation.

## Architecture
The infrastructure is divided into independent modules:
- **Network module** – VPC and public/private subnets
- **EKS module** – Managed Kubernetes cluster with a single node group
- **S3 module** – Encrypted S3 bucket

This separation improves readability, reuse, and long-term maintainability.

## Modules Description

### Network Module
Responsible for creating the VPC and subnets.
Keeping networking isolated allows reuse across multiple services and environments.

### EKS Module
Creates an EKS cluster using private subnets from the Network module.
The module is intentionally simplified to focus on structure rather than IAM complexity.

### S3 Module
Creates an S3 bucket with server-side encryption enabled.
The bucket can be used for artifacts, backups, or logs.

## Variables and Outputs
- Variables are used to avoid hardcoding values and allow environment flexibility.
- Outputs are used to pass shared resources (such as subnet IDs) between modules.

## Design Considerations
- Modular structure following Terraform best practices
- Clear separation of concerns
- Focus on readability and maintainability
- Not intended to be fully production-hardened

## Tooling
The project was written and edited using VS Code.

