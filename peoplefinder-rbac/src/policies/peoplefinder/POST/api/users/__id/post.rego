package peoplefinder.POST.api.users.__id # regal ignore:prefer-snake-case

# Policy for updating an employee's deparment and title in PeopleFinder
#
# The user is Allowed if:
# - User is an admin
#
# The "Update" button is Visible if:
# - True
#
# The "Update" button is enabled if:
# - Allowed is true

# Iterate over all the user's roles and return "true" if "admin" is present
default allowed := false

allowed if {
	user_roles := input.user.properties.roles
	"admin" in user_roles
}

# Enabled is set to the result of the Allowed decision
default enabled := false

enabled if {
	allowed
}

default visible := true
