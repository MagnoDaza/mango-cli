package api

import "testing"

func TestInitClientWithoutHostnameLeavesBaseURLEmpty(t *testing.T) {
	client, err := InitClient("", "", "")
	if err != nil {
		t.Fatalf("InitClient returned error: %v", err)
	}
	if client.BaseURL != "" {
		t.Errorf("BaseURL = %q, want empty", client.BaseURL)
	}
}
