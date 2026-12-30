# automatio

Installs the [Automatio](https://automatio.ai) command line client on Linux nodes (x86_64 and arm64).

Automatio is one AI agent for automation, coding and research, in one chat. The command line client runs a task, gets a task, searches the web, reads a page and takes a screenshot.

## Usage

```puppet
include automatio
```

```puppet
class { 'automatio':
  version     => '1.1.0',
  install_dir => '/usr/local/bin',
}
```

The class downloads the release, checks its SHA-256 and installs one file. It does nothing when that version is already there. The node needs `bash`, `curl`, `tar` and `sha256sum`.

## API key

The class does not handle keys. Make one at <https://automatio.ai/integrations?tab=api-keys> and give it to the user or job that runs the command, in the `AUTOMATIO_API_KEY` environment variable.

## Links

- Docs: <https://automatio.ai/docs>
- Privacy: <https://automatio.ai/privacy>
- Terms: <https://automatio.ai/terms-of-service>
- Support: support@automatio.ai
