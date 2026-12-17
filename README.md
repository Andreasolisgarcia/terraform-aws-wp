# terraform-aws-wp

WordPress on AWS, deployed with Terraform and split into reusable modules.

> **Status: work in progress.** The architecture is designed and documented.
> No infrastructure is deployed yet and the Terraform code is not written yet.

## What it builds

- **Region:** Paris (`eu-west-3`)
- **Network:** a VPC `10.16.0.0/21` with IPv6, split into `/24` subnets over two
  Availability Zones. One public subnet (web server) and two private subnets
  (database)
- **Web server:** an EC2 `t3.micro` running WordPress on Ubuntu LTS, reachable
  over HTTP (port 80)
- **Database:** an RDS `db.t3.micro` with multi-AZ, in the two private subnets
- **Storage:** an extra 10 GB EBS volume attached to the web server, in the same
  AZ as the instance
- **Bonus (planned):** HTTPS (port 443, TLS)

## Planned structure

```
terraform-aws-wp/
├── README.md
├── docs/
│   └── adr/            architecture decision records
├── modules/
│   ├── networking/
│   ├── ec2/
│   ├── ebs/
│   └── rds/
├── main.tf
├── variables.tf
└── install_wordpress.sh
```

## Requirements

- [Terraform](https://developer.hashicorp.com/terraform/install)
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html), configured with credentials
- An AWS account

No credentials or passwords are stored in this repository.

## Cost

The resources created by this project can generate costs on your AWS account.
Destroy them when you no longer need them:

```
terraform destroy
```

## Documentation

The architecture is described in [`docs/design.md`](docs/design.md).
Design decisions are recorded in [`docs/adr/`](docs/adr/):

- [0001: VPC sized as a /21, split into eight /24 subnets](docs/adr/0001-vpc-cidr-size.md)



