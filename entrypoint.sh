#!/bin/sh

set -e

# Call this as the first thing so that if the user has added custom certificates
# to /usr/local/share/ca-certificates/ they will be used by mango.
update-ca-certificates

# Check if Mango environment variables are set
if [ -n "$PANGOLIN_ENDPOINT" ] && [ -n "$CLIENT_ID" ] && [ -n "$CLIENT_SECRET" ]; then
    # Run mango up --attach with the provided credentials
    exec mango up client --attach --id "$CLIENT_ID" --secret "$CLIENT_SECRET" --endpoint "$PANGOLIN_ENDPOINT" "$@"
fi

# Check if site (Newt) environment variables are set. SITE_ID/SITE_SECRET
# (along with PANGOLIN_ENDPOINT and any other newt flags/env vars) are read
# directly by `up site`, so nothing needs to be translated into flags here.
if [ -n "$SITE_ID" ] && [ -n "$SITE_SECRET" ]; then
    exec mango up site "$@"
fi

# If no arguments provided, run mango with default behavior
if [ $# -eq 0 ]; then
    exec mango
fi

# If first arg is a flag (starts with -), prepend mango
if [ "${1#-}" != "$1" ]; then
    exec mango "$@"
fi

# If first arg is a shell or absolute path, execute as-is
case "$1" in
    sh|bash|/*)
        exec "$@"
        ;;
    *)
        # Otherwise, treat as a mango subcommand
        exec mango "$@"
        ;;
esac