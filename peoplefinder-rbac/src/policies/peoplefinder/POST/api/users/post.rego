package peoplefinder.POST.api.users # regal ignore:prefer-snake-case

# Policy for creating an employee in PeopleFinder.
#
# The user is Allowed if:
# - User is an admin
#
# Visible
# - If Allowed
#
# Enabled
# - If Allowed

# Check if "admin" is one of the user's roles
default allowed := false

allowed if {
	user_roles := input.user.properties.roles
	"admin" in user_roles
}

# Visible if the policy is allowed
default visible := false

visible if {
	allowed
}

# Enabled if the policy is allowed
default enabled := false

enabled if {
	allowed
}
