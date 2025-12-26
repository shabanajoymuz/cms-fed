# CMS Federation Infrastructure
 
This repository contains the Terraform Infrastructure as Code (IaC) for the CMS Federation platform, implementing a secure, scalable Azure cloud architecture following enterprise best practices.
 
## 🏗️ Architecture Overview
 
The CMS Federation platform implements a hub-and-spoke network architecture with the following components:
 
```mermaid
graph TB
    subgraph "Azure Subscription"
        subgraph "Hub Network"
            FW[Azure Firewall]
            DNS[Private DNS Zones]
            GW[VPN Gateway]
        end
       
        subgraph "CMS Federation Spoke"
            VNET[VNet - cms-fed]
            subgraph "Core Services"
                KV[Key Vault]
                ACR[Container Registry]
                PSQL[PostgreSQL Flexible]
                STORAGE[Storage Account]
            end
            subgraph "Compute"
                AKS[AKS Cluster]
                APPGW[Application Gateway]
            end
        end
    end
   
    FW --> VNET
    DNS --> VNET
```
 
## 📁 Project Structure
 
```
cms-fed/
├── 📂 foundation/          # Base infrastructure (VNet, Subnets, NSGs)
│   ├── vnet.tf
│   ├── subnet.tf
│   ├── rg.tf
│   ├── appgateway-waf.tf
│   └── network-watcher.tf
├── 📂 basecluster/         # AKS cluster configuration
├── 📂 cmscore/             # Core platform services
│   ├── acr.tf              # Azure Container Registry
│   ├── keyvault.tf         # Key Vault with secrets
│   ├── postgresql.tf       # PostgreSQL Flexible Server
│   ├── storage.tf          # Storage Account
│   └── providers.tf        # Terraform providers
├── 📂 envs/                # Environment-specific configurations
│   ├── 📂 dev/
│   └── 📂 sandbox/
└── azurepipeline.yml       # CI/CD pipeline configuration
```
 
## 🔧 Infrastructure Components
 
### Foundation Layer
- **Virtual Network**: Isolated network with multiple subnets
- **Resource Groups**: Logical grouping of resources
- **Network Security Groups**: Traffic filtering and security rules
- **Application Gateway**: Web application firewall and load balancer
- **Network Watcher**: Network monitoring and diagnostics
 
### Core Services Layer
- **Azure Container Registry (ACR)**: Container image repository with private endpoint
- **Azure Key Vault**: Secrets management with RBAC authorization
- **PostgreSQL Flexible Server**: Managed database with VNet integration
- **Storage Account**: Blob storage with private endpoint
- **Diagnostic Settings**: Centralized logging to Log Analytics
 
### Security Features
- 🔐 **Private Endpoints**: All services accessible only via private network
- 🔐 **Key Vault Integration**: Centralized secrets management
- 🔐 **RBAC Authorization**: Role-based access control
- 🔐 **Network Isolation**: VNet integration for all services
- 🔐 **Random Password Generation**: Secure database credentials
 
## 🚀 Quick Start
 
### Prerequisites
 
- Azure CLI installed and authenticated
- Terraform >= 1.5.0
- Access to Azure subscription with appropriate permissions
- Terraform backend storage account configured
 
### Deployment Steps
 
1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd cms-fed
   ```
 
2. **Configure Terraform Backend**
   ```bash
   # Update backend configuration in providers.tf
   # Ensure your storage account and container exist
   ```
 
3. **Initialize Terraform**
   ```bash
   terraform init
   ```
 
4. **Deploy Foundation Infrastructure**
   ```bash
   cd foundation
   terraform plan -var-file="../envs/dev/foundation.dev.tfvars"
   terraform apply -var-file="../envs/dev/foundation.dev.tfvars"
   ```
 
5. **Deploy Core Services**
   ```bash
   cd ../cmscore
   terraform plan -var-file="../envs/dev/cmscore.dev.tfvars"
   terraform apply -var-file="../envs/dev/cmscore.dev.tfvars"
   ```
 
6. **Deploy AKS Cluster (Optional)**
   ```bash
   cd ../basecluster
   terraform plan -var-file="../envs/dev/basecluster.dev.tfvars"
   terraform apply -var-file="../envs/dev/basecluster.dev.tfvars"
   ```
 
## ⚙️ Configuration
 
### Environment Variables
 
Create environment-specific tfvars files in the `envs/<environment>/` directory:
 
- `foundation.{env}.tfvars` - Foundation infrastructure settings
- `cmscore.{env}.tfvars` - Core services configuration
- `basecluster.{env}.tfvars` - AKS cluster settings
 
### Key Configuration Areas
 
1. **Network Configuration**
   - VNet address spaces
   - Subnet configurations
   - Private DNS zones
 
2. **Database Configuration**
   - PostgreSQL version and SKU
   - Storage configuration
   - Backup settings
   - Performance tuning parameters
 
3. **Container Registry**
   - SKU selection
   - Public access settings
   - Retention policies
 
4. **Key Vault Settings**
   - RBAC authorization
   - Soft delete configuration
   - Access policies
 
## 🔐 Security Configuration
 
### Key Vault Secrets
 
The following secrets are automatically created:
 
- `postgres-username`: PostgreSQL administrator username
- `postgres-password`: Randomly generated PostgreSQL password
- `kubeconfig`: Kubernetes cluster configuration
 
### Access Control
 
- **Service Principal**: Automatically assigned Key Vault Administrator role
- **RBAC**: Role-based access control enabled for all services
- **Private Endpoints**: All services accessible only via private network
 
### Password Management
 
PostgreSQL passwords are:
- Randomly generated using Terraform `random_password` resource
- 32 characters with mixed complexity
- Stored securely in Key Vault
- Referenced by PostgreSQL server configuration
 
## 📊 Monitoring & Diagnostics
 
- **Log Analytics Integration**: All services send logs to centralized workspace
- **Diagnostic Settings**: Configured for all major services
- **Network Watcher**: Network topology and connection monitoring
- **Key Vault Auditing**: All access attempts logged
 
## 🔄 CI/CD Pipeline
 
The project includes Azure DevOps pipeline configuration (`azurepipeline.yml`) for:
 
- Terraform validation and planning
- Security scanning
- Automated deployments to multiple environments
- Infrastructure drift detection
 
## 🛠️ Maintenance
 
### Password Rotation
 
To rotate the PostgreSQL password:
 
```bash
terraform taint random_password.postgres_password
terraform apply
```
 
### Scaling
 
- Modify SKU settings in environment tfvars files
- Update database parameters for performance tuning
- Adjust storage sizes as needed
 
### Backup
 
- PostgreSQL: Automated backups with configurable retention
- Storage Account: Enable versioning and soft delete
- Key Vault: Soft delete and purge protection enabled
 
## 🐛 Troubleshooting
 
### Common Issues
 
1. **Provider Authentication**
   ```bash
   az login
   az account set --subscription <subscription-id>
   ```
 
2. **Backend Configuration**
   - Ensure storage account exists
   - Verify container permissions
   - Check backend key uniqueness
 
3. **Network Connectivity**
   - Verify VNet peering to hub
   - Check private DNS zone configuration
   - Validate subnet delegations
 
### Useful Commands
 
```bash
# Check Terraform state
terraform state list
 
# Import existing resources
terraform import azurerm_resource_group.example /subscriptions/.../resourceGroups/example
 
# Refresh state
terraform refresh
 
# Validate configuration
terraform validate
```
 
## 📋 Environment Support
 
- **Development**: Full feature set with relaxed security for testing
- **Sandbox**: Production-like with additional development tools
- **Production**: Maximum security and performance settings
 
## 🤝 Contributing
 
1. Create feature branch
2. Make changes with proper documentation
3. Test in sandbox environment
4. Submit pull request with detailed description
5. Ensure all pipeline checks pass
 
## 📞 Support
 
For infrastructure issues or questions:
- Review troubleshooting section
- Check Azure Monitor logs
- Contact the platform team
- Create GitHub issue with detailed information
 
## 📝 License
 
This project is proprietary and confidential. All rights reserved.
 
---
 
**Last Updated**: August 2025  
**Terraform Version**: >= 1.5.0  
**Azure Provider Version**: ~> 4.0
 