# Directory where the gobgp/gobgpd binaries are linked (passed to the ark resource)
default['gobgp']['prefix_bin'] = '/usr/local/bin'
default['gobgp']['user'] = 'gobgpd'
default['gobgp']['group'] = 'gobgpd'
default['gobgp']['config_file'] = '/etc/gobgpd.conf'
default['gobgp']['environment_file'] = '/etc/sysconfig/gobgpd'

default['gobgp']['options'] = '--api-hosts=localhost:50051'
default['gobgp']['config'] = ::Mash.new(
  "global":             {
    "config": {
      "as":        64_501,
      "router-id": node['ipaddress'],
      "port":      1790,
    },
  },
  "neighbors":          [],
  "defined-sets":       {
    "prefix-sets": [],
  },
  "policy-definitions": [],
)
