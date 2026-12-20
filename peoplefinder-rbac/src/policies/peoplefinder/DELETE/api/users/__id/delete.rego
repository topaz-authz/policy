package peoplefinder.DELETE.api.users.__id # regal ignore:prefer-snake-case

# Policy for deleting an employee in PeopleFinder
#
# The user is Allowed if:
# - User is an admin
#
# The "Delete" button is Visible if:
# - User is an editor or an admin
#
# The "Delete" button is Enabled if:
# - Allowed is true

# Iterate over all the user's roles and return "true" if "admin" is present
default allowed := false

allowed if {
	user_roles := input.user.properties.roles
	"admin" in user_roles
}

# Iterate over all the user's roles and return true if "admin" or "editor" is present
default visible := false

visible if {
	user_roles := input.user.properties.roles
	allowed_roles := {"editor", "admin"}
	some x in allowed_roles
	x in user_roles
}

# Enabled is set to the result of the Allowed decision
default enabled := false

enabled if {
	allowed
}
