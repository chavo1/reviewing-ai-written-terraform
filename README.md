# Reviewing AI-written Terraform

[![check](https://github.com/chavo1/reviewing-ai-written-terraform/actions/workflows/check.yml/badge.svg)](https://github.com/chavo1/reviewing-ai-written-terraform/actions/workflows/check.yml)

Example for the article [The model wrote the Terraform. Who reads the plan?](https://chavo.eu/2026/12/24/reviewing-ai-written-terraform/).

You need [OpenTofu](https://opentofu.org/docs/intro/install/) 1.11 or later (tested with 1.13.13). The tests use a mock AWS provider, so they need no credentials and create nothing.

```bash
git clone https://github.com/chavo1/reviewing-ai-written-terraform.git
cd reviewing-ai-written-terraform
tofu init
tofu test
```

`main.tf` defines a bastion security group. `tests/bastion.tftest.hcl` proves that it accepts an office range and rejects `0.0.0.0/0`.

## Try closing the gap

The rule blocks one exact range. Two halves of the internet, `0.0.0.0/1` and `128.0.0.0/1`, still get through. Write a failing test for them first, then fix the validation.

## How this repo is checked

`make check` runs the same steps as the pipeline: formatting, validation and tests. Tool versions and GitHub Actions are pinned, provider checksums are locked, and the pipeline has read-only permissions and no cloud credentials.

This is a teaching example, not a production module. Never commit state files, plans or passphrases.

## License

MIT
