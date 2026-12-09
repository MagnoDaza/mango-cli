## mango service

Manage background services that keep a site or client running persistently

### Synopsis

Install, remove, and monitor background services that run 'mango up site'
or 'mango up client' persistently, restarting them automatically if they
crash or the machine reboots.

Backed by systemd on Linux, launchd on macOS, and a Windows Service on
Windows. Must be run as root (Linux/macOS) or from an elevated prompt
(Windows). The client (machine client) service isn't available on Windows
yet, since 'mango up client' itself doesn't support Windows.

### Options

```
  -h, --help   help for service
```

### SEE ALSO

* [mango](mango.md)	 - Mango CLI
* [mango service install](mango_service_install.md)	 - Install and start a background service
* [mango service logs](mango_service_logs.md)	 - Follow a background service's logs
* [mango service status](mango_service_status.md)	 - Show a background service's status
* [mango service uninstall](mango_service_uninstall.md)	 - Stop and remove a background service

