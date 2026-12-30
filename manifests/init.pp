# @summary Installs the Automatio command line client.
#
# @param version
#   Release of the client to install.
# @param install_dir
#   Existing folder the `automatio` command is put in.
# @param download_base_url
#   Where the release files are. Point it at a mirror that holds `v<version>/<file>`
#   if the node cannot reach GitHub.
class automatio (
  Pattern[/\A\d+\.\d+\.\d+\z/] $version = '1.1.0',
  Stdlib::Absolutepath $install_dir = '/usr/local/bin',
  Stdlib::HTTPSUrl $download_base_url = 'https://github.com/automatio-co/cli/releases/download',
) {
  if $facts['kernel'] != 'Linux' {
    fail('The automatio class supports Linux only.')
  }

  $binary = "${install_dir}/automatio"

  exec { 'install automatio':
    command => ['/usr/bin/env', 'bash', '-c', file('automatio/install.sh'), 'install-automatio', $version, $download_base_url, $install_dir],
    unless  => [['/usr/bin/env', 'bash', '-c', '"$0" --version 2>/dev/null | grep -qF "$1"', $binary, $version]],
    path    => ['/usr/local/bin', '/usr/bin', '/bin'],
  }
}
