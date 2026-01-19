# Home config for the Umbriel session. Registered by modules/graphical/umbriel.nix.
# Validate changes with `umbriel config validate` against the generated
# ~/.config/umbriel/config.toml.
{
  inputs,
  pkgs,
  ...
}: {
  imports = [inputs.umbriel.homeModules.default];

  home.packages = with pkgs; [
    glib # needed by the noctalia KDE Connect plugin
  ];

  programs.umbriel = {
    enable = true;
    settings = {
      appearance.blur.radius = 3;

      include = {
        files = [];
        optional.files = [];
      };

      input = {
        cursor = {
          hardware_cursor = true;
          size = 24;
          theme = "macOS";
        };

        focus = {
          follows_mouse = "sloppy";
          follows_mouse_max_scroll = 0.0;
        };

        keyboard.numlock_toggle = true;

        touchpad = {
          natural_scroll = true;
          scroll_factor = 0.6;
          tap = true;
        };
      };

      keybinds = {
        "Alt+Print" = "spawn noctalia msg screenshot-region";
        "Ctrl+Alt+Delete" = "session-quit";
        "Ctrl+Print" = "spawn noctalia msg screenshot-fullscreen all";
        "Mod+C" = "spawn noctalia msg panel-toggle control-center";
        "Mod+D" = "spawn noctalia msg panel-toggle launcher";
        "Mod+N" = "spawn noctalia msg panel-toggle noctalia/notes:panel";
        "Mod+S" = "spawn noctalia msg settings-toggle";
        "Mod+Shift+Slash" = "cheatsheet-toggle";
        "Mod+Slash" = {
          action = "spawn kitten quick-access-terminal";
          repeat = false;
        };
        "Mod+T" = {
          action = "spawn kitty";
          repeat = false;
        };
        "Mod+O" = {
          action = "overview-toggle";
          repeat = false;
        };
        "Super+Alt+L" = "spawn noctalia msg session lock";

        # Focus windows and columns.
        "Mod+Down" = "window-focus-down";
        "Mod+End" = "column-focus-last";
        "Mod+H" = "window-focus-left";
        "Mod+Home" = "column-focus-first";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";
        "Mod+L" = "window-focus-right";
        "Mod+Left" = "window-focus-left";
        "Mod+Right" = "window-focus-right";
        "Mod+Up" = "window-focus-up";

        # Move windows and columns.
        "Mod+Ctrl+Down" = "window-move-down";
        "Mod+Ctrl+End" = "column-move-to-last";
        "Mod+Ctrl+H" = "column-move-left";
        "Mod+Ctrl+Home" = "column-move-to-first";
        "Mod+Ctrl+J" = "window-move-down";
        "Mod+Ctrl+K" = "window-move-up";
        "Mod+Ctrl+L" = "column-move-right";
        "Mod+Ctrl+Left" = "column-move-left";
        "Mod+Ctrl+Right" = "column-move-right";
        "Mod+Ctrl+Up" = "window-move-up";

        # Focus and move between outputs.
        "Mod+Shift+Ctrl+Down" = "column-move-to-output-down";
        "Mod+Shift+Ctrl+H" = "column-move-to-output-left";
        "Mod+Shift+Ctrl+J" = "column-move-to-output-down";
        "Mod+Shift+Ctrl+K" = "column-move-to-output-up";
        "Mod+Shift+Ctrl+L" = "column-move-to-output-right";
        "Mod+Shift+Ctrl+Left" = "column-move-to-output-left";
        "Mod+Shift+Ctrl+Right" = "column-move-to-output-right";
        "Mod+Shift+Ctrl+Up" = "column-move-to-output-up";
        "Mod+Shift+Down" = "output-focus-down";
        "Mod+Shift+H" = "output-focus-left";
        "Mod+Shift+J" = "output-focus-down";
        "Mod+Shift+K" = "output-focus-up";
        "Mod+Shift+L" = "output-focus-right";
        "Mod+Shift+Left" = "output-focus-left";
        "Mod+Shift+Right" = "output-focus-right";
        "Mod+Shift+Up" = "output-focus-up";

        # Workspaces.
        "Mod+Ctrl+I" = "column-move-to-workspace-previous";
        "Mod+Ctrl+Page_Down" = "column-move-to-workspace-next";
        "Mod+Ctrl+Page_Up" = "column-move-to-workspace-previous";
        "Mod+Ctrl+U" = "column-move-to-workspace-next";
        "Mod+Ctrl+WheelDown" = "column-move-to-workspace-next";
        "Mod+Ctrl+WheelUp" = "column-move-to-workspace-previous";
        "Mod+I" = "workspace-previous";
        "Mod+Page_Down" = "workspace-next";
        "Mod+Page_Up" = "workspace-previous";
        "Mod+Shift+I" = "workspace-move-up";
        "Mod+Shift+Page_Down" = "workspace-move-down";
        "Mod+Shift+Page_Up" = "workspace-move-up";
        "Mod+Shift+U" = "workspace-move-down";
        "Mod+U" = "workspace-next";
        "Mod+WheelDown" = "workspace-next";
        "Mod+WheelUp" = "workspace-previous";

        # Scratchpad.
        "Mod+Ctrl+Space" = "window-restore-from-scratchpad pad";
        "Mod+Shift+Space" = "window-move-to-scratchpad pad";
        "Mod+Space" = "scratchpad-toggle pad";
        "Mod+Tab" = "scratchpad-focus-next pad";

        # Focus adjacent columns, or move the focused column horizontally.
        "Mod+Ctrl+Shift+WheelDown" = "column-move-right";
        "Mod+Ctrl+Shift+WheelUp" = "column-move-left";
        "Mod+Shift+WheelDown" = "window-focus-right";
        "Mod+Shift+WheelUp" = "window-focus-left";

        # Audio, media, brightness, and capture hotkeys.
        "Print" = "spawn noctalia msg screenshot-fullscreen";
        "XF86AudioLowerVolume" = "spawn noctalia msg volume-down";
        "XF86AudioMicMute" = "spawn noctalia msg mic-mute";
        "XF86AudioMute" = "spawn noctalia msg volume-mute";
        "XF86AudioNext" = "spawn playerctl next";
        "XF86AudioPlay" = "spawn playerctl play-pause";
        "XF86AudioPrev" = "spawn playerctl previous";
        "XF86AudioRaiseVolume" = "spawn noctalia msg volume-up";
        "XF86AudioStop" = "spawn playerctl stop";
        "XF86MonBrightnessDown" = "spawn noctalia msg brightness-down";
        "XF86MonBrightnessUp" = "spawn noctalia msg brightness-up";
        "Mod+Shift+P" = "spawn noctalia msg screenshot-annotate";

        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";
        "Mod+Ctrl+1" = "column-move-to-workspace 1";
        "Mod+Ctrl+2" = "column-move-to-workspace 2";
        "Mod+Ctrl+3" = "column-move-to-workspace 3";
        "Mod+Ctrl+4" = "column-move-to-workspace 4";
        "Mod+Ctrl+5" = "column-move-to-workspace 5";
        "Mod+Ctrl+6" = "column-move-to-workspace 6";
        "Mod+Ctrl+7" = "column-move-to-workspace 7";
        "Mod+Ctrl+8" = "column-move-to-workspace 8";
        "Mod+Ctrl+9" = "column-move-to-workspace 9";

        # Layout, size, and window state.
        "Mod+BracketLeft" = "window-consume-or-expel-left";
        "Mod+BracketRight" = "window-consume-or-expel-right";
        "Mod+Comma" = "window-consume-left";
        "Mod+Ctrl+F" = "window-set-primary-extent 1.0";
        "Mod+Ctrl+Shift+R" = "window-cycle-secondary-extent";
        "Mod+Equal" = "window-modify-primary-extent 0.1";
        "Mod+F" = {
          action = "window-toggle-maximize";
          repeat = false;
        };
        "Mod+M" = {
          action = "window-toggle-maximize-to-edges";
          repeat = false;
        };
        "Mod+Minus" = "window-modify-primary-extent -0.1";
        "Mod+Period" = "window-consume-right";
        "Mod+Q" = {
          action = "window-close";
          repeat = false;
        };
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+C" = "column-center";
        "Mod+Shift+Equal" = "window-modify-secondary-extent 0.1";
        "Mod+Shift+F" = {
          action = "window-toggle-fullscreen";
          repeat = false;
        };
        "Mod+Shift+Minus" = "window-modify-secondary-extent -0.1";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";
        "Mod+Shift+V" = {
          action = "window-focus-switch-floating";
          repeat = false;
        };
        "Mod+V" = {
          action = "window-toggle-floating";
          repeat = false;
        };

        # Niri's numeric workspace-move shortcuts move the focused column; keep
        # those semantics in Umbriel rather than moving only the focused window.
        "Mod+Escape" = {
          action = "shortcuts-inhibit-toggle";
          allow_when_inhibited = true;
          repeat = false;
        };
        "Mod+Shift+E" = "session-quit";
      };

      layout = {
        extent_presets = [0.333 0.5 0.667];
        scrolling.default_extent_fraction = 0.5;
      };

      output."eDP-1".scale = 1.5;

      # The implicit default scratchpad always uses the stacking layout, so the
      # pad is named to give it a scrolling layout of its own.
      scratchpad = [
        {
          name = "pad";
          layout.mode = "scrolling";
        }
      ];

      # Keep transient captions and meeting windows floating without stealing focus.
      window_rule = [
        {
          match.title = "^Live Caption$";
          default_floating = true;
          default_floating_size_px = {
            width = 640;
            height = 160;
          };
          default_focused = false;
        }
        {
          match.title = "^Meet – .+$";
          default_floating = true;
          default_floating_size_px = {
            width = 256;
            height = 512;
          };
          default_focused = false;
        }
      ];
    };
  };
}
