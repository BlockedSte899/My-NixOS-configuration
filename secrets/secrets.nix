let
  system = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFZz5PTpKuozO9jHbB+7KRwyX0b/N/hUm4cMVN1vQuzn root@nixos";
  nikita = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO7vqsJauxFUyZI6csYi8EYrqeBAWP86fj3ri8NfUlR8";

  laptop-system = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMPalSsUekW+eRASB8JTJTGB1ueBLNhxLD/v13/f6jyA root@nixos";
  users = [ system nikita laptop-system ];
in
{
  "github-token.age".publicKeys = users;
  "gemini-api-key.age".publicKeys = users;
  "curseforge-api-key.age".publicKeys = users;
  "exa-api-key.age".publicKeys = users;
  "nvidia-api-key.age".publicKeys = users;
  "caldav-password.age".publicKeys = users;
  "caldav-username.age".publicKeys = users;
}
