# Chef Recipe to Configure Firewall Rules
#
# This recipe configures firewall rules using iptables or ufw depending on the platform

# Configure UFW (Uncomplicated Firewall) for Ubuntu/Debian systems
case node['platform_family']
when 'debian'
  # Enable UFW
  execute 'enable-ufw' do
    command 'ufw --force enable'
    not_if 'ufw status | grep -q "Status: active"'
    action :run
  end

  # Allow SSH
  execute 'allow-ssh' do
    command 'ufw allow ssh'
    action :run
  end

  # Allow HTTP
  execute 'allow-http' do
    command 'ufw allow http'
    action :run
  end

  # Allow HTTPS
  execute 'allow-https' do
    command 'ufw allow https'
    action :run
  end

  # Allow custom ports if specified in attributes
  node['firewall']['allow_ports'].each do |port|
    execute "allow-port-#{port}" do
      command "ufw allow #{port}"
      action :run
      not_if "ufw status | grep -q '#{port}'"
    end
  end if node['firewall'] && node['firewall']['allow_ports']

when 'rhel', 'fedora'
  # For RHEL/CentOS/Fedora systems, configure iptables
  package 'iptables-services' do
    action :install
  end

  # Enable and start iptables service
  service 'iptables' do
    action [:enable, :start]
  end

  # Allow SSH port (22)
  execute 'allow-ssh-iptables' do
    command "iptables -A INPUT -p tcp --dport 22 -j ACCEPT"
    not_if "iptables -C INPUT -p tcp --dport 22 -j ACCEPT 2>/dev/null"
    notifies :restart, 'service[iptables]', :delayed
  end

  # Allow HTTP port (80)
  execute 'allow-http-iptables' do
    command "iptables -A INPUT -p tcp --dport 80 -j ACCEPT"
    not_if "iptables -C INPUT -p tcp --dport 80 -j ACCEPT 2>/dev/null"
    notifies :restart, 'service[iptables]', :delayed
  end

  # Allow HTTPS port (443)
  execute 'allow-https-iptables' do
    command "iptables -A INPUT -p tcp --dport 443 -j ACCEPT"
    not_if "iptables -C INPUT -p tcp --dport 443 -j ACCEPT 2>/dev/null"
    notifies :restart, 'service[iptables]', :delayed
  end

  # Allow loopback traffic
  execute 'allow-loopback-iptables' do
    command "iptables -A INPUT -i lo -j ACCEPT"
    not_if "iptables -C INPUT -i lo -j ACCEPT 2>/dev/null"
    notifies :restart, 'service[iptables]', :delayed
  end

  # Allow established connections
  execute 'allow-established-connections' do
    command "iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT"
    not_if "iptables -C INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT 2>/dev/null"
    notifies :restart, 'service[iptables]', :delayed
  end
end

# Default attributes for firewall configuration
# These can be overridden in a role or environment
default['firewall']['allow_ports'] = []
default['firewall']['deny_ports'] = []

# Example: To allow additional ports, you can set attributes like:
# node.default['firewall']['allow_ports'] = ['8080', '9000']