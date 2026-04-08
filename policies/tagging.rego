package cobalt.policies.tagging

# RULE: All resources must have mandatory tags
required_tags := ["Environment", "Owner", "CostCenter", "Application"]

deny[msg] {
    resource := input.resource_changes[_]
    resource.change.after.tags != null
    tag := required_tags[_]
    not resource.change.after.tags[tag]
    msg := sprintf("Resource '%s' is missing required tag: '%s'", [resource.address, tag])
}

deny[msg] {
    resource := input.resource_changes[_]
    resource.change.after.tags == null
    msg := sprintf("Resource '%s' has no tags. Required: %v", [resource.address, required_tags])
}

# RULE: Environment tag must be from approved values
deny[msg] {
    resource := input.resource_changes[_]
    env := resource.change.after.tags.Environment
    not env in ["Production", "Staging", "Development", "DR", "Sandbox"]
    msg := sprintf("Resource '%s' has invalid Environment tag '%s'. Must be one of: Production, Staging, Development, DR, Sandbox", [resource.address, env])
}
