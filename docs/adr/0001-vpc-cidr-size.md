# ADR 0001: VPC sized as a /21, split into eight /24 subnets

- **Status:** Accepted
- **Date:** 2026-12-15

## Context

The project deploys WordPress on AWS in the Paris region (`eu-west-3`).
The current architecture needs one public subnet (EC2) and two private
subnets in two different AZs (RDS multi-AZ requires a DB subnet group
spanning two AZs).

The design must also leave room for a future secure WooCommerce
architecture: load balancers in public subnets, EC2 instances in private
subnets, and the database in private subnets, across two AZs. That is
six subnets, plus two spare.

## Decision

- VPC CIDR: `10.16.0.0/21` (`10.16.0.0` to `10.16.7.255`).
- Split into eight `/24` subnets, grouped by AZ using the third octet:
  `0-3` for AZ-a and `4-7` for AZ-b.
- Only three subnets are created now: `sn-web-A` (`10.16.0.0/24`,
  public), `sn-db-A` (`10.16.2.0/24`, private) and `sn-db-B`
  (`10.16.6.0/24`, private). The other five are reserved in the plan.
- The current plan is a subset of the future plan: a subnet never
  changes AZ or role, the evolution only adds subnets.

## Consequences

- The future architecture fits in the same VPC without renumbering and
  without recreating existing subnets.
- Today's EC2 sits in the subnet reserved for the future load balancer,
  and will be retired when the private EC2 instances arrive.
- The reserved subnets are documented but not created, so they cost
  nothing and add no resources to manage.
- The site depends on only two of the three AZs available in Paris.

## Alternatives considered

- **A /16 VPC.** Far larger than the project needs, and an unnecessary
  use of address space.
- **A /22 VPC.** Holds only four `/24` subnets, not enough for the six
  subnets plus two spare of the future architecture.
