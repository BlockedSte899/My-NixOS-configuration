{ lib, vars, osConfig, ... }:

{
  plugin_settings = {
    "blockedste899/nix-config-generator".target_path = "${vars.configPath}/home-manager/modules/noctalia/generated.nix";
    "blockedste899/caldav-tasks.username" = "${osConfig.age.secrets."caldav-username".path}";
  };
  calendar.account.nixos = {
    server_url = "https://ivo.lv.tab.digital/remote.php/dav";
    username = "${osConfig.age.secrets."caldav-username".path}";
  };
}


