#!/bin/bash

set -e

terraform init

terraform validate

terraform plan \
-var-file=terraform.tfvars \
-out=tfplan

terraform apply -auto-approve tfplan