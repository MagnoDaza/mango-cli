package utils

import "strings"

// FormatHostnameBaseURL returns the hostname formatted as a base URL (with protocol, without /api/v1).
// This is useful for constructing URLs to the web interface.
func FormatHostnameBaseURL(hostname string) string {
	hostname = strings.TrimSpace(hostname)
	if hostname == "" {
		return ""
	}

	// Ensure hostname has protocol
	if !strings.HasPrefix(hostname, "http://") && !strings.HasPrefix(hostname, "https://") {
		hostname = "https://" + hostname
	}

	// Remove /api/v1 suffix if present
	hostname = strings.TrimSuffix(hostname, "/api/v1")
	hostname = strings.TrimSuffix(hostname, "/")

	return hostname
}
