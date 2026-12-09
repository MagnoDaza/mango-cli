package cmd

import "testing"

func TestRootCommandHasNoUpdateSubcommand(t *testing.T) {
	root, err := RootCommand(false)
	if err != nil {
		t.Fatal(err)
	}
	if command, _, err := root.Find([]string{"update"}); err == nil && command != root {
		t.Fatalf("update resolved to %q", command.CommandPath())
	}
}
