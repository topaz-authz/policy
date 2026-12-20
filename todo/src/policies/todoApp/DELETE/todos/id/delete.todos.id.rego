package todoApp.DELETE.todos.id # regal ignore:prefer-snake-case

# This policy determines whether the user can delete the todo identified by input.resource.object_id

import data.todoApp.common

# check if the user has the can_delete permission on the resource
# (example of evaluating a permission on a specific resource)
default allowed := false

allowed if {
	user := input.user
	object_id := input.resource.object_id

	common.check(user, "can_delete", object_id)
}

# check if the user is a member of the admin group
# (example of group-based RBAC)
allowed if {
	user := input.user
	common.is_member_of(user, "admin")
}
