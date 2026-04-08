package cobalt.policies.networking

# RULE: Databases must not be in public subnets
deny[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_rds_cluster"
    resource.change.after.publicly_accessible == true
    msg := sprintf("Aurora cluster '%s' must not be publicly accessible", [resource.address])
}

# RULE: EKS API endpoint should be private in production
warn[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_eks_cluster"
    resource.change.after.vpc_config[0].endpoint_public_access == true
    msg := sprintf("EKS cluster '%s' has public API endpoint. Consider disabling for production.", [resource.address])
}

# RULE: Security groups must not allow 0.0.0.0/0 to database ports
deny[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_security_group_rule"
    resource.change.after.from_port <= 5432
    resource.change.after.to_port >= 5432
    cidr := resource.change.after.cidr_blocks[_]
    cidr == "0.0.0.0/0"
    msg := sprintf("Security group rule '%s' allows public access to PostgreSQL port", [resource.address])
}
