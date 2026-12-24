mock_provider "aws" {}

variables {
  vpc_id = "vpc-0example"
}

run "allows_only_the_office_range" {
  command = plan

  variables {
    admin_cidrs = ["203.0.113.0/24"]
  }

  assert {
    condition     = length(aws_vpc_security_group_ingress_rule.ssh) == 1
    error_message = "Expected exactly one SSH rule."
  }
}

run "rejects_the_whole_internet" {
  command = plan

  variables {
    admin_cidrs = ["0.0.0.0/0"]
  }

  expect_failures = [var.admin_cidrs]
}
