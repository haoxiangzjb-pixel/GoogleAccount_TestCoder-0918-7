# Chef recipe to create a user

# Define a user resource to create a new user account
user 'demo_user' do
  comment 'Demo User Account'
  uid 12345
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$hashed_password$example'  # This is a placeholder hash
  action :create
end

# Create the user's home directory
directory '/home/demo_user' do
  owner 'demo_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Add the user to additional groups if needed
group 'demo_user_additional' do
  action :create
  members ['demo_user']
  append true
end