package todoApp.PUT.todos.__id # regal ignore: prefer-snake-case

# This policy determines whether the user can complete a specific todo identified by input.resource.object_id

import data.todoApp.common

default allowed := false

# check if the user has the can_write permission on the resource
# (example of evaluating a permission on a specific resource)
allowed if {
	user := input.user
	resource := input.resource
	common.check(user, "can_write", resource.object_id)
}

# check if the user is a member of the allowed groups
# (example of group-based RBAC)
allowed if {
	user := input.user

	allowed_groups := {"admin", "evil_genius"}

	some group in allowed_groups
	common.is_member_of(user, group)
}
