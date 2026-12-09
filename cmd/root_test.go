package cmd

import "testing"

func TestRootCommandName(t *testing.T) {
	root, err := RootCommand(false)
	if err != nil {
		t.Fatal(err)
	}
	if got := root.Name(); got != "mango" {
		t.Fatalf("root command name = %q, want mango", got)
	}
}

func TestRootCommandHasNoUpdateSubcommand(t *testing.T) {
	root, err := RootCommand(false)
	if err != nil {
		t.Fatal(err)
	}
	if command, _, err := root.Find([]string{"update"}); err == nil && command != root {
		t.Fatalf("update resolved to %q", command.CommandPath())
	}
}
