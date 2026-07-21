.PHONY: fmt init validate plan apply destroy

fmt:
	terraform fmt -recursive

init:
	terraform init

validate: fmt
	terraform validate

plan: validate
	terraform plan -out=tfplan

apply:
	terraform apply tfplan

destroy:
	terraform destroy
