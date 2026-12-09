## mango service install client

Install and start the client background service

### Synopsis

Install a background service for this machine client, then start it
immediately.

Intended for machine clients (--id/--secret), which don't have an
interactively logged-in user to restart them. The service runs
'mango up client --attach' on every platform (on Windows inside the
service process itself).

```
mango service install client [flags]
```

### Options

```
      --endpoint string   Mango server endpoint
  -h, --help              help for client
      --id string         Client ID
      --org string        Organization ID
      --secret string     Client secret
```

### SEE ALSO

* [mango service install](mango_service_install.md)	 - Install and start a background service

