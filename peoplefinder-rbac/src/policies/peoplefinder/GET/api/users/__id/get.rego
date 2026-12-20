package peoplefinder.GET.api.users.__id # regal ignore: prefer-snake-case

# Policy for retrieving an employee in PeopleFinder
#
# Getting the user is always Allowed
#
# The user is always Visible
#
# Getting the user is always Enabled

default allowed := true

default visible := true

default enabled := true
