terraform {
  required_providers {
    snowflake = {
      source = "snowflakedb/snowflake"
    }
  }
}

locals {
  organization_name = "npvpebd"
  account_name      = "awsore"
  private_key_path  = "~/.ssh/snowform.p8"
}

provider "snowflake" {
  organization_name = local.organization_name
  account_name      = local.account_name
  user              = "SVC_TERRAFORM"
  role              = "SYSADMIN"
  authenticator     = "SNOWFLAKE_JWT"
  private_key       = file(local.private_key_path)
}

resource "snowflake_database" "tf_db" {
  name          = "TF_DEMO"
  is_transient  = false 
}

resource "snowflake_warehouse" "tf_wh" {
  name                        = "TF_DEMO_WH"
  warehouse_type              = "STANDARD"
  warehouse_size              = "XSMALL"
  max_cluster_count           = 1
  min_cluster_count           = 1
  auto_suspend                = 60
  auto_resume                 = true
  enable_query_acceleration   = false 
  initially_suspended         = true
}