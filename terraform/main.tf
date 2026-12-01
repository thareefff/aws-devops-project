data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "devops_bucket" {
  bucket = "aws-devops-lab-${data.aws_caller_identity.current.account_id}-ap-southeast-1"

  tags = {
    Name        = "AWS DevOps Project"
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}
