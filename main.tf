terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "6.44.0"
        }
    }
    backend "s3" {
        bucket = "my-first-mk-bucket-0001"
        key    = "terraform.tfstate"
        region = "ap-northeast-1"
        
    } 
  
}

provider "aws" {
    region = "ap-northeast-1" 
}

resource "aws_s3_bucket" "my_bucket" {
    bucket = "my-first-mk-bucket-0001"
    
}

module "ec2" {
    source = "./modules/ec2"
    AMI_ID =  "ami-0555235cac92fff3f"
}
 