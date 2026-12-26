## VPC structure

- Region: Paris (`eu-west-3`)
- AZs: Paris has 3 (`eu-west-3a/b/c`). I use 2 (a and b).
- VPC CIDR: `10.16.0.0/21` → `10.16.0.0 – 10.16.7.255`
- VPC IPv6 CIDR: a `/56` assigned by AWS (the exact range is known once the VPC exists)
- Split in 8 subnets `/24` (IPv4) and 8 subnets `/64` (IPv6), grouped by AZ: number 0-3 = AZ-a, 4-7 = AZ-b. The number is the 3rd octet of the IPv4 subnet, and also the subnet number inside the IPv6 range (see "IPv6" below)

| Subnet         | Range                     |
| -------------- | ------------------------- |
| `10.16.0.0/24` | `10.16.0.0 – 10.16.0.255` |
| `10.16.1.0/24` | `10.16.1.0 – 10.16.1.255` |
| `10.16.2.0/24` | `10.16.2.0 – 10.16.2.255` |
| `10.16.3.0/24` | `10.16.3.0 – 10.16.3.255` |
| `10.16.4.0/24` | `10.16.4.0 – 10.16.4.255` |
| `10.16.5.0/24` | `10.16.5.0 – 10.16.5.255` |
| `10.16.6.0/24` | `10.16.6.0 – 10.16.6.255` |
| `10.16.7.0/24` | `10.16.7.0 – 10.16.7.255` |

## Current architecture (created now)

| Name       | AZ   | Subnet         | IPv6 # | Type    | Content         |
| ---------- | ---- | -------------- | ------ | ------- | --------------- |
| `sn-web-A` | AZ-a | `10.16.0.0/24` | 0      | public  | EC2 (WordPress) |
| `sn-db-A`  | AZ-a | `10.16.2.0/24` | 2      | private | RDS             |
| `sn-db-B`  | AZ-b | `10.16.6.0/24` | 6      | private | RDS             |

## Future architecture (secure WooCommerce)

|Name|AZ|Subnet|IPv6 #|Type|Content|
|---|---|---|---|---|---|
|`sn-web-A`|AZ-a|`10.16.0.0/24`|0|public|load balancer|
|`sn-app-A`|AZ-a|`10.16.1.0/24`|1|private|EC2|
|`sn-db-A`|AZ-a|`10.16.2.0/24`|2|private|RDS|
|`sn-reserved-A`|AZ-a|`10.16.3.0/24`|3|spare|—|
|`sn-web-B`|AZ-b|`10.16.4.0/24`|4|public|load balancer|
|`sn-app-B`|AZ-b|`10.16.5.0/24`|5|private|EC2|
|`sn-db-B`|AZ-b|`10.16.6.0/24`|6|private|RDS|
|`sn-reserved-B`|AZ-b|`10.16.7.0/24`|7|spare|—|

## IPv6

- The VPC requests an IPv6 range from AWS (a `/56`)
- Only public subnets receive an IPv6 /64 (today sn-web-A; sn-web-B in the future architecture), because the database only needs private IPv4 to communicate with the WordPress server (EC2). Since IPv6 is not used internally, there is no point in allocating it, and leaving it out reduces the attack surface.
- IPv6 # of a subnet = third octet of its IPv4 subnet (`10.16.2.0/24` → `2`), see the tables above
- The public route table carries `::/0` → internet gateway, next to `0.0.0.0/0`. It needs an IPv6 range on both the VPC and the public subnet

In the subnet resource, for example for `sn-web-A`:

```hcl
ipv6_cidr_block = cidrsubnet(aws_vpc.main.ipv6_cidr_block, 8, 0)
```

## RDS

- `multi_az = true`
- DB subnet group = the 2 private subnets (AZ-a and AZ-b)
- AWS places primary and standby, I don't choose the AZ
- Never in a public subnet

## EBS

- Not a network resource: AZ-scoped, attached to the EC2
- Same AZ as the EC2 (AZ-a)

## Summary

- Monolithic app (WordPress) on a single instance in a single AZ → single point of failure for compute
- Database resilient across 2 AZs
- EC2 and RDS primary may or may not share an AZ (AWS decides)

## Decisions

- `/21` sized for the future secure architecture (6 subnets + 2 spare), avoiding unnecessary use of address space
- Current plan is a subset of the future plan: subnets never change AZ or role, the evolution only adds subnets
- Public + private in AZ-a, 2nd private in AZ-b: the site depends on only 2 AZs
- Today's EC2 sits in the future load balancer subnet, and will be retired when the private EC2s arrive

## Terraform inputs

Values already decided, to be exposed as variables (no hardcoded values in the modules):

| Variable            | Value                        | Used in    |
| ------------------- | ---------------------------- | ---------- |
| `region`            | `eu-west-3`                  | provider   |
| `vpc_cidr`          | `10.16.0.0/21`               | networking |
| `instance_type`     | `t3.micro`                   | ec2        |
| `ebs_size`          | `10` (GB)                    | ebs        |
| `db_instance_class` | `db.t3.micro`                | rds        |
| `db_multi_az`       | `true`                       | rds        |
| `db_password`       | no default, marked sensitive | rds        |
| `tags`              | common tags for every resource | all      |

Not variables, fetched automatically with data sources (required by the brief):

- AMI of the EC2 instance
- Availability Zone names

Outputs already decided:

- `ec2` exposes the instance's AZ and ID, which the `ebs` module receives through the root module

## In production I would add

- A load balancer in the 2 public subnets, and 2 EC2 in the private subnets (one per AZ)
- A NAT Gateway, so the private EC2 can reach the internet for updates
- Shared storage across AZs (EFS) instead of EBS for WordPress files

## Notes

- The VPC has no entry point: traffic goes straight to the IP of the machine

## Naming convention

Two different names, two rules:

- **Terraform local name:** descriptive noun, `_` separated, without repeating the resource type ([HashiCorp style guide](https://developer.hashicorp.com/terraform/language/style)). `main` when there is only one of a type.
- **AWS `Name` tag:** `project-type-role-az`, so resources are easy to find in the console.

| Local name                          | `Name` tag     |
| ----------------------------------- | -------------- |
| `aws_vpc.main`                      | `wp-vpc`       |
| `aws_internet_gateway.main`         | `wp-igw`       |
| `aws_route_table.public`            | `wp-rt-public` |
| `aws_route_table_association.web_a` | (no tags)      |
| `aws_subnet.web_a`                  | `wp-sn-web-a`  |
| `aws_subnet.db_a`                   | `wp-sn-db-a`   |
| `aws_subnet.db_b`                   | `wp-sn-db-b`   |
