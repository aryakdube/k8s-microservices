# This is the root backend template. In practice, backend configurations are placed in 
# the environment directories (e.g. environments/dev/) to keep states separate.
#
# To migrate to S3:
# terraform {
#   backend "s3" {
#     bucket         = "my-terraform-state-bucket"
#     key            = "dev/terraform.tfstate"
#     region         = "ap-south-1"
#     dynamodb_table = "terraform-lock-table"
#   }
# }

terraform {
  backend "local" {
    path = "terraform.tfstate"
  }
}
