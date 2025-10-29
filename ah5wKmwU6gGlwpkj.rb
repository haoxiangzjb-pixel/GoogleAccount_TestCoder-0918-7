# Chef recipe to create a user

# Define a user resource to create a new user account
user 'chef_user' do
  comment 'Chef Created User'
  uid 2000
  gid 'users'
  home '/home/chef_user'
  shell '/bin/bash'
  manage_home true
  action :create
end

# Ensure the user's group exists
group 'chef_user' do
  action :create
end