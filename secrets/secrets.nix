let
  system = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFZz5PTpKuozO9jHbB+7KRwyX0b/N/hUm4cMVN1vQuzn root@nixos";
  nikita = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO7vqsJauxFUyZI6csYi8EYrqeBAWP86fj3ri8NfUlR8";
  users = [ system nikita ];
in
{
  "github-token.age".publicKeys = users;
  "gemini-api-key.age".publicKeys = users;
  "curseforge-api-key.age".publicKeys = users;
  "dahl-api-key.age".publicKeys = users;
  "exa-api-key.age".publicKeys = users;
  "nvidia-api-key.age".publicKeys = users;
  "caldav-password.age".publicKeys = users;
  "caldav-username.age".publicKeys = users;
}
