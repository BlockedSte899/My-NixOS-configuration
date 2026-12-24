# blockedste899/nix-config-generator — AUTO-GENERATED from `noctalia config export merged`; do not edit.
# Credentials recognized by Noctalia are omitted. Manage excluded paths separately.
#
{
  bar.default = {
    capsule_group = [
      {
        border = "";
        enabled = true;
        fill = "surface";
        id = "g1";
        members = [ "cpu" "ram" "network_rx" ];
        opacity = 1.0;
        padding = 8.0;
        radius = 12.0;
      }
    ];
    capsule_radius = 8;
    capsule_thickness = 1.0;
    center = [ "group:g1" ];
    color = "secondary";
    dead_zone.actions = {
      left = "exec niri msg action toogle-overview; umbriel msg overview-toggle";
      middle = "none";
    };
    end = [ "tray" "widget_2" "notifications" "clock" "session" ];
    font_family = "Monocraft";
    font_weight = 600;
    icon_color = "primary";
    margin_edge = 2;
    margin_ends = 68;
    padding = 12;
    panel_overlap = 0;
    radius = 6;
    start = [ "launcher" "workspaces" "volume" "brightness" "battery" ];
    thickness = 25;
    widget_spacing = 15;
  };
  battery.warning_threshold = 20;
  calendar = {
    account.nixos = {
      credential_source = "file";
      name = "CalDAV";
      provider = "custom";
      type = "caldav";
    };
    enabled = true;
    refresh_minutes = 30;
  };
  control_center = {
    calendar.show_events_card = true;
    shortcuts = [
      {
        type = "wifi";
      }
      {
        type = "bluetooth";
      }
      {
        type = "caffeine";
      }
      {
        type = "power_profile";
      }
      {
        type = "blockedste899/clearvoice:mic-filter";
      }
      {
        type = "blockedste899/clearvoice:output-filter";
      }
    ];
    sidebar = "full";
    width = 750;
  };
  desktop_widgets = {
    enabled = false;
    grid = {
      cell_size = 16;
      major_interval = 4;
      visible = true;
    };
    schema_version = 2;
    widget = { };
    widget_order = [ ];
  };
  idle = {
    behavior = {
      lock = {
        action = "lock";
        enabled = false;
        timeout = 600.0;
      };
      lock-and-suspend = {
        action = "lock_and_suspend";
        enabled = false;
        timeout = 900.0;
      };
      screen-off = {
        action = "screen_off";
        enabled = true;
        timeout = 1200.0;
      };
    };
    behavior_order = [ "screen-off" "lock" "lock-and-suspend" ];
  };
  location.auto_locate = true;
  lockscreen_widgets = {
    enabled = true;
    grid = {
      cell_size = 16;
      major_interval = 4;
      visible = true;
    };
    schema_version = 2;
    widget = {
      "lockscreen-login-box@DP-1" = {
        box_height = 128.0;
        box_width = 720.0;
        cx = 960.0;
        cy = 860.0;
        output = "DP-1";
        placement_height = 1080.0;
        placement_width = 1920.0;
        rotation = 0.0;
        settings = {
          background_color = "surface_container";
          background_opacity = 0.88;
          background_radius = 12.0;
          center_password_text = false;
          input_opacity = 1.0;
          input_radius = 6.0;
          layout = "regular";
          show_caps_lock = true;
          show_keyboard_layout = true;
          show_login_button = true;
          show_media = false;
          show_media_controls = true;
          show_password_reveal = true;
          show_session_buttons = true;
          show_unlock_hint = false;
          show_weather = false;
        };
        type = "login_box";
      };
      "lockscreen-login-box@HDMI-A-1" = {
        box_height = 196.0;
        box_width = 810.0;
        cx = 960.0;
        cy = 898.0;
        output = "HDMI-A-1";
        placement_height = 1080.0;
        placement_width = 1920.0;
        rotation = 0.0;
        settings = {
          background_color = "surface_container";
          background_opacity = 0.88;
          background_radius = 12.0;
          center_password_text = false;
          input_opacity = 1.0;
          input_radius = 6.0;
          layout = "regular";
          show_caps_lock = true;
          show_keyboard_layout = true;
          show_login_button = true;
          show_media = true;
          show_media_controls = true;
          show_password_reveal = true;
          show_session_buttons = true;
          show_unlock_hint = true;
          show_weather = true;
        };
        type = "login_box";
      };
      "lockscreen-login-box@eDP-1" = {
        box_height = 128.0;
        box_width = 720.0;
        cx = 960.0;
        cy = 860.0;
        output = "eDP-1";
        placement_height = 1080.0;
        placement_width = 1920.0;
        rotation = 0.0;
        settings = {
          background_color = "surface_container";
          background_opacity = 0.88;
          background_radius = 12.0;
          center_password_text = false;
          input_opacity = 1.0;
          input_radius = 6.0;
          layout = "regular";
          show_caps_lock = true;
          show_keyboard_layout = true;
          show_login_button = true;
          show_media = false;
          show_media_controls = true;
          show_password_reveal = true;
          show_session_buttons = true;
          show_unlock_hint = false;
          show_weather = false;
        };
        type = "login_box";
      };
      lockscreen-widget-0000000000000001 = {
        box_height = 224.0;
        box_width = 416.0;
        cx = 960.0;
        cy = 300.0;
        output = "eDP-1";
        placement_height = 1080.0;
        placement_width = 1920.0;
        rotation = 0.0;
        type = "clock";
      };
      lockscreen-widget-0000000000000003 = {
        box_height = 224.0;
        box_width = 416.0;
        cx = 960.0;
        cy = 300.0;
        output = "DP-1";
        placement_height = 1080.0;
        placement_width = 1920.0;
        rotation = 0.0;
        type = "clock";
      };
    };
    widget_order = [
      "lockscreen-login-box@DP-1"
      "lockscreen-login-box@eDP-1"
      "lockscreen-widget-0000000000000001"
      "lockscreen-widget-0000000000000003"
      "lockscreen-login-box@HDMI-A-1"
    ];
  };
  notification = {
    filter_order = [ "filter" ];
    layer = "overlay";
  };
  plugin_settings = {
    "aabidk20/yt-music" = {
      debug_logging = true;
      mini_open_near_click = true;
      mini_placement = "attached";
    };
    "blockedste899/caldav-tasks" = {
      agenda_open_near_click = true;
      agenda_placement = "attached";
      password_file = "/run/agenix/caldav-password";
      server_url = "https://ivo.lv.tab.digital/remote.php/dav";
    };
    "blockedste899/caldav-tasks.username" = "/run/agenix/caldav-username";
    "blockedste899/clearvoice" = {
      block = 100;
      device = "openvino";
      microphone = "builtin";
      notifications = false;
      speakers_backup = "builtin";
      threads = 2;
    };
    "blockedste899/nix-config-generator" = {
      exclude_paths = [
        "plugin_settings.blockedste899/caldav-tasks.username"
        "calendar.account.*.username"
        "calendar.account.*.password_file"
      ];
      path_prefix_from = "/home/nikita";
      rewrite_paths = true;
      target_path = "~/nixos-config/home-manager/modules/noctalia/generated.nix";
    };
    "gustav0ar/drive-health".system_collector_enabled = true;
    "noctalia/timer".alarm_duration = 15;
    "radimous/prismlauncher-instances".prism_path = "~/.local/share/PrismLauncher";
  };
  plugins = {
    enabled = [
      "radimous/prismlauncher-instances"
      "aabidk20/yt-music"
      "noctalia/bitwarden"
      "noctalia/timer"
      "nightwatch75/file-search"
      "blockedste899/clearvoice"
      "blockedste899/nix-config-generator"
      "blockedste899/caldav-tasks"
    ];
    source = [
      {
        kind = "git";
        name = "official";
      }
      {
        kind = "git";
        name = "community";
      }
      {
        kind = "git";
        name = "my-plugins";
      }
    ];
  };
  shell = {
    clipboard_enabled = true;
    font_family = "JetBrainsMono Nerd Font";
    keyboard_layout.custom_labels = {
      "English (US)" = "US";
      Georgian = "GE";
      Russian = "RU";
    };
    launcher = {
      app_grid = true;
      categories = false;
      pinned = [
        "zen-beta"
        "obsidian"
        "ferdium"
        "com.usebottles.bottles"
        "org.prismlauncher.PrismLauncher"
      ];
      providers = {
        calculator.prefix = "";
        emoji.global = true;
        session.global = false;
        wallpaper.global = true;
      };
    };
    panel.open_near_click_control_center = true;
    password_style = "random";
    polkit_agent = true;
    screen_time_enabled = true;
    screenshot = {
      confirm_region = true;
      directory = "~/Pictures/Screenshots";
      region_modifier = "super";
      remember_last_region = true;
    };
    settings_show_advanced = false;
  };
  system.monitor.disk_poll_seconds = 0;
  theme = {
    builtin = "Eldritch";
    community_palette = "Kanagawa Paper";
    mode = "dark";
    source = "community";
    templates = {
      builtin_ids = [ "luciole" ];
      enable_community_templates = false;
    };
    wallpaper_scheme = "m3-content";
  };
  wallpaper = {
    default.path = "~/nixos-config/Wallpapers/kanagawa-paper/brown_city_planet.png";
    directory = "~/nixos-config/Wallpapers";
    last.path = "~/nixos-config/Wallpapers/kanagawa-paper/brown_city_planet.png";
    monitors = {
      DP-1.path = "~/nixos-config/Wallpapers/kanagawa-paper/brown_city_planet.png";
      eDP-1.path = "~/nixos-config/Wallpapers/kanagawa-paper/brown_city_planet.png";
    };
    transition = [
      "crt"
      "diamond"
      "disc"
      "fade"
      "golden"
      "honeycomb"
      "melt"
      "pixel"
      "stripes"
      "vortex"
      "wipe"
      "zoom"
    ];
    transition_on_startup = true;
  };
  widget = {
    battery = {
      color = "secondary";
      device = "/org/freedesktop/UPower/devices/battery_BAT0";
      display_mode = "graphic";
      hide_when_full = true;
      show_label = false;
    };
    brightness.show_label = false;
    clock = {
      actions = {
        left = "panel-toggle blockedste899/caldav-tasks:agenda";
        right = "panel-toggle noctalia/timer:panel";
      };
      color = "secondary";
      tooltip_format = "{:%a, %d/%m/%Y %H:%M:%S}";
    };
    cpu = {
      display = "text";
      visualization = "none";
    };
    launcher = {
      capsule_radius = "auto";
      icon_color = "primary";
      scale = 1.2;
    };
    network = {
      enabled = true;
      show_label = false;
    };
    network_rx = {
      display = "text";
      network_speed_compact = true;
      network_speed_unit = "mb";
      show_label = false;
      visualization = "none";
    };
    ram = {
      display = "text";
      visualization = "none";
    };
    sysmon.stat = "ram_pct";
    todo = {
      show_label = false;
      type = "nightwatch75/todo:todo";
    };
    widget = {
      scale = 1.1500000000000001;
      type = "aabidk20/yt-music:widget";
    };
    widget_2 = {
      scale = 1.25;
      type = "aabidk20/yt-music:widget";
    };
  };
}
