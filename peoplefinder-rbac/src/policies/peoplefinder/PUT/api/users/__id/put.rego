package peoplefinder.PUT.api.users.__id # regal ignore:prefer-snake-case

# Policy for updating an employee's phone number in PeopleFinder
#
# The user is Allowed if:
# - User is an admin
# - OR The logged-in user is the same as the employee being updated
#
# The "Edit" button is Visible if:
# - True
#
# The "Edit" button is Enabled if:
# - True

# Iterate over all the user's roles and return "true" if "admin" is present
default allowed := false

allowed if {
	user_roles := input.user.properties.roles
	"admin" in user_roles
}

# Check if the logged-in user is the same as the employee being updated
allowed if {
	input.user.id == input.resource.id
}

default visible := true

default enabled := true
