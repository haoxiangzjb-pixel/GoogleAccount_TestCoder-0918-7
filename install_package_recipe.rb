# A simple Chef recipe to install a package

# Install the curl package
package 'curl' do
  action :install
end

# You can add more packages as needed
# Example:
# package 'git' do
#   action :install
# end

# This recipe can be run with: chef-client --local-mode --runlist 'recipe[install_package_recipe]'