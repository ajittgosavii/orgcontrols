package cobalt.policies.sizing

# RULE: EC2/EKS instance types must be from approved list
approved_instance_types := [
    "t3.small", "t3.medium", "t3.large", "t3.xlarge",
    "m5.large", "m5.xlarge", "m5.2xlarge",
    "r5.large", "r5.xlarge", "r5.2xlarge",
    "c5.large", "c5.xlarge", "c5.2xlarge"
]

deny[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_eks_node_group"
    instance_type := resource.change.after.instance_types[0]
    not instance_type in approved_instance_types
    msg := sprintf("Instance type '%s' is not approved. Use one of: %v", [instance_type, approved_instance_types])
}

# RULE: RDS instance class must be from approved list
approved_db_instances := [
    "db.t3.medium", "db.t3.large",
    "db.r5.large", "db.r5.xlarge",
    "db.r6g.large", "db.r6g.xlarge", "db.r6g.2xlarge"
]

deny[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_rds_cluster_instance"
    not resource.change.after.instance_class in approved_db_instances
    msg := sprintf("DB instance class '%s' is not approved. Use one of: %v", [resource.change.after.instance_class, approved_db_instances])
}

# RULE: Aurora must have Multi-AZ for production
deny[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_rds_cluster"
    resource.change.after.tags.Environment == "Production"
    # Check if only 1 instance (no Multi-AZ)
    count([r | r := input.resource_changes[_]; r.type == "aws_rds_cluster_instance"; contains(r.address, resource.change.after.cluster_identifier)]) < 2
    msg := sprintf("Production Aurora cluster '%s' must have at least 2 instances (Multi-AZ)", [resource.address])
}

# RULE: Backup retention minimum 7 days
deny[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_rds_cluster"
    resource.change.after.backup_retention_period < 7
    msg := sprintf("Aurora cluster '%s' backup retention must be at least 7 days (currently %d)", [resource.address, resource.change.after.backup_retention_period])
}
