# Recipe to install curl package
#
# This recipe installs the curl package using the package resource

package 'curl' do
  action :install
end

# Print a message after installation
ruby_block 'print_message' do
  block do
    puts "Curl package has been installed successfully!"
  end
  action :run
end