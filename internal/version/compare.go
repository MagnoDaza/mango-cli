package version

import (
	"fmt"
	"strings"

	"github.com/Masterminds/semver/v3"
)

// normalizeVersion removes a leading "v" from a version string.
func normalizeVersion(v string) string {
	return strings.TrimPrefix(v, "v")
}

// CompareVersions compares two versions, returning -1, 0, or 1.
func CompareVersions(current, latest string) (int, error) {
	currentVer, err := semver.NewVersion(normalizeVersion(current))
	if err != nil {
		return 0, fmt.Errorf("failed to parse current version %s: %w", current, err)
	}

	latestVer, err := semver.NewVersion(normalizeVersion(latest))
	if err != nil {
		return 0, fmt.Errorf("failed to parse latest version %s: %w", latest, err)
	}

	return currentVer.Compare(latestVer), nil
}
