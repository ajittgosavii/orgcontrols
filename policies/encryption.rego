package cobalt.policies.encryption

# RULE: All databases must have encryption at rest enabled
deny[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_rds_cluster"
    not resource.change.after.storage_encrypted
    msg := sprintf("Aurora cluster '%s' must have encryption at rest enabled", [resource.address])
}

deny[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_rds_cluster"
    resource.change.after.kms_key_id == null
    msg := sprintf("Aurora cluster '%s' must use a KMS key for encryption", [resource.address])
}

# RULE: EKS secrets must be encrypted
deny[msg] {
    resource := input.resource_changes[_]
    resource.type == "aws_eks_cluster"
    count(resource.change.after.encryption_config) == 0
    msg := sprintf("EKS cluster '%s' must have secrets encryption enabled", [resource.address])
}
