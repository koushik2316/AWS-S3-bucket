## Terraform config to provision an AWS S3 bucket 

This repository contains Terraform configuration files to create and manage an AWS S3 bucket. The configuration includes setting up the bucket with specific properties and access permissions.

### Prerequisites
- Terraform installed on your local machine.
- An AWS account with appropriate permissions to create S3 buckets.
- AWS CLI configured with your credentials.
### Usage
1. Clone the repository to your local machine.
    ```
    git clone https://github.com/koushik2316/AWS-S3-bucket
    cd AWS-S3-bucket/Infra
    ```
2. Initialize the Terraform configuration.
    ```
    terrafrom init
    ```
3. Review the Terraform plan to see the changes that will be made.
    ``` 
    terrafrom plan
    ```
4. Apply the configuration to create resources.
    ```
    terrafrom apply
    ```
*** You’ll be prompted to confirm (```yes```) — after that, the bucket will be provisioned, and you’ll see the ```bucket_name``` output.***

