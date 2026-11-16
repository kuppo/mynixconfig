{
  self,
  cursor,
  ...
}:
{
  flake.wrappers.niri =
    {
      pkgs,
      wlib,
      lib,
      config,
      ...
    }:
    {
      imports = [ wlib.wrapperModules.niri ];
      options = {
        setCursor = lib.mkEnableOption {
          description = "Whether to set the cursor theme.";
          default = false;
        };
      };
      config = {
        runtimePkgs = [
          pkgs.wl-clipboard-rs
          pkgs.wl-clipboard-x11
          pkgs.xwayland-satellite
        ];
        settings = {
          outputs = {
            # Legion laptop
            "California Institute of Technology 0x1600 Unknown" = {
              mode = "2560x1600@60.008";
              scale = 1.25;
              hot-corners = {
                top-left = _: { };
              };

            };
          };
          binds = {
            "Super+Shift+Slash".show-hotkey-overlay = _: { };

            "Super+Alt+S" = _: {
              props.allow-when-locked = true;
              props.hotkey-overlay-title = null;
              content.spawn-sh = "pkill orca || exec orca";
            };

            "Super+O" = _: {
              props.repeat = false;
              content.toggle-overview = _: { };
            };

            "Super+Q" = _: {
              props.repeat = false;
              content.close-window = _: { };
            };

            "Super+Left".focus-column-left = _: { };
            "Super+Down".focus-window-or-workspace-down = _: { };
            "Super+Up".focus-window-or-workspace-up = _: { };
            "Super+Right".focus-column-right = _: { };
            "Super+H".focus-column-left = _: { };
            "Super+J".focus-window-or-workspace-down = _: { };
            "Super+K".focus-window-or-workspace-up = _: { };
            "Super+L".focus-column-right = _: { };

            "Super+Ctrl+Left".move-column-left = _: { };
            "Super+Ctrl+Down".move-window-down-or-to-workspace-down = _: { };
            "Super+Ctrl+Up".move-window-up-or-to-workspace-up = _: { };
            "Super+Ctrl+Right".move-column-right = _: { };
            "Super+Ctrl+H".move-column-left = _: { };
            "Super+Ctrl+J".move-window-down-or-to-workspace-down = _: { };
            "Super+Ctrl+K".move-window-up-or-to-workspace-up = _: { };
            "Super+Ctrl+L".move-column-right = _: { };

            "Super+Home".focus-column-first = _: { };
            "Super+End".focus-column-last = _: { };
            "Super+Ctrl+Home".move-column-to-first = _: { };
            "Super+Ctrl+End".move-column-to-last = _: { };

            "Super+Shift+Left".focus-monitor-left = _: { };
            "Super+Shift+Down".focus-monitor-down = _: { };
            "Super+Shift+Up".focus-monitor-up = _: { };
            "Super+Shift+Right".focus-monitor-right = _: { };
            "Super+Shift+H".focus-monitor-left = _: { };
            "Super+Shift+J".focus-monitor-down = _: { };
            "Super+Shift+K".focus-monitor-up = _: { };
            "Super+Shift+L".focus-monitor-right = _: { };

            "Super+Shift+Ctrl+Left".move-column-to-monitor-left = _: { };
            "Super+Shift+Ctrl+Down".move-column-to-monitor-down = _: { };
            "Super+Shift+Ctrl+Up".move-column-to-monitor-up = _: { };
            "Super+Shift+Ctrl+Right".move-column-to-monitor-right = _: { };
            "Super+Shift+Ctrl+H".move-column-to-monitor-left = _: { };
            "Super+Shift+Ctrl+J".move-column-to-monitor-down = _: { };
            "Super+Shift+Ctrl+K".move-column-to-monitor-up = _: { };
            "Super+Shift+Ctrl+L".move-column-to-monitor-right = _: { };

            "Super+Page_Down".focus-workspace-down = _: { };
            "Super+Page_Up".focus-workspace-up = _: { };
            "Super+U".focus-workspace-down = _: { };
            "Super+I".focus-workspace-up = _: { };
            "Super+Ctrl+Page_Down".move-column-to-workspace-down = _: { };
            "Super+Ctrl+Page_Up".move-column-to-workspace-up = _: { };
            "Super+Ctrl+U".move-column-to-workspace-down = _: { };
            "Super+Ctrl+I".move-column-to-workspace-up = _: { };

            "Super+Shift+Page_Down".move-workspace-down = _: { };
            "Super+Shift+Page_Up".move-workspace-up = _: { };
            "Super+Shift+U".move-workspace-down = _: { };
            "Super+Shift+I".move-workspace-up = _: { };

            "Super+WheelScrollDown" = _: {
              props.cooldown-ms = 150;
              content.focus-workspace-down = _: { };
            };
            "Super+WheelScrollUp" = _: {
              props.cooldown-ms = 150;
              content.focus-workspace-up = _: { };
            };
            "Super+Ctrl+WheelScrollDown" = _: {
              props.cooldown-ms = 150;
              content.move-column-to-workspace-down = _: { };
            };
            "Super+Ctrl+WheelScrollUp" = _: {
              props.cooldown-ms = 150;
              content.move-column-to-workspace-up = _: { };
            };

            "Super+WheelScrollRight".focus-column-right = _: { };
            "Super+WheelScrollLeft".focus-column-left = _: { };
            "Super+Ctrl+WheelScrollRight".move-column-right = _: { };
            "Super+Ctrl+WheelScrollLeft".move-column-left = _: { };

            "Super+Shift+WheelScrollDown".focus-column-right = _: { };
            "Super+Shift+WheelScrollUp".focus-column-left = _: { };
            "Super+Ctrl+Shift+WheelScrollDown".move-column-right = _: { };
            "Super+Ctrl+Shift+WheelScrollUp".move-column-left = _: { };

            "Super+1".focus-workspace = 1;
            "Super+2".focus-workspace = 2;
            "Super+3".focus-workspace = 3;
            "Super+4".focus-workspace = 4;
            "Super+5".focus-workspace = 5;
            "Super+6".focus-workspace = 6;
            "Super+7".focus-workspace = 7;
            "Super+8".focus-workspace = 8;
            "Super+9".focus-workspace = 9;
            "Super+Ctrl+1".move-column-to-workspace = 1;
            "Super+Ctrl+2".move-column-to-workspace = 2;
            "Super+Ctrl+3".move-column-to-workspace = 3;
            "Super+Ctrl+4".move-column-to-workspace = 4;
            "Super+Ctrl+5".move-column-to-workspace = 5;
            "Super+Ctrl+6".move-column-to-workspace = 6;
            "Super+Ctrl+7".move-column-to-workspace = 7;
            "Super+Ctrl+8".move-column-to-workspace = 8;
            "Super+Ctrl+9".move-column-to-workspace = 9;

            "Super+BracketLeft".consume-or-expel-window-left = _: { };
            "Super+BracketRight".consume-or-expel-window-right = _: { };

            "Super+Comma".consume-window-into-column = _: { };
            "Super+Period".expel-window-from-column = _: { };

            "Super+R".switch-preset-column-width = _: { };
            "Super+Shift+R".switch-preset-column-width-back = _: { };

            "Super+Ctrl+Shift+R".switch-preset-window-height = _: { };
            "Super+Ctrl+R".reset-window-height = _: { };

            "Super+F".maximize-column = _: { };
            "Super+Shift+F".fullscreen-window = _: { };

            "Super+M".maximize-window-to-edges = _: { };

            "Super+Ctrl+F".expand-column-to-available-width = _: { };

            "Super+C".center-column = _: { };

            "Super+Ctrl+C".center-visible-columns = _: { };

            "Super+Minus".set-column-width = "-10%";
            "Super+Equal".set-column-width = "+10%";

            "Super+Shift+Minus".set-window-height = "-10%";
            "Super+Shift+Equal".set-window-height = "+10%";

            "Super+V".toggle-window-floating = _: { };
            "Super+Shift+V".switch-focus-between-floating-and-tiling = _: { };

            "Super+W".toggle-column-tabbed-display = _: { };

            "Super+Shift+S".screenshot = _: { };
            "Print".screenshot-screen = _: { };
            "Ctrl+Print".screenshot-window = _: { };

            "Super+Escape" = _: {
              props.allow-inhibiting = false;
              content.toggle-keyboard-shortcuts-inhibit = _: { };
            };

            "Super+Shift+E".quit = _: { };

            "Super+Shift+P".power-off-monitors = _: { };
          };
          window-rules = [
            {
              matches = [
                { app-id = "org.wezfurlong.wezterm"; }
                { app-id = "kitty"; }
                { app-id = "ghostty"; }
              ];
              open-maximized-to-edges = true;
            }
            {
              matches = [
                { app-id = ''r#"^org\.wezfurlong\.wezterm$"#''; }
              ];
              default-column-width = _: { };
            }
            {
              matches = [
                { app-id = "r#\"firefox$\"#"; }
                { app-id = "flameshot"; }
                { title = "Brave"; }
                { title = "r#\"flameshot\"#"; }
                { title = "^Picture-in-Picture$"; }
              ];
              open-floating = true;
              open-fullscreen = false;
            }
            {
              matches = [
                { app-id = "vlc"; }
              ];
              open-maximized = true;
            }
          ];
          extraConfig = ''
            prefer-no-csd
            hotkey-overlay {
              skip-at-startup
              hide-not-bound
            }
            screenshot-path "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png"
            input {
              workspace-auto-back-and-forth
              touchpad {
                tap
                dwt
                dwtp
                // disabled-on-external-mouse
              }
            }
          '';
          layout = {
            gaps = 1;
            focus-ring.off = _: { };
            border.width = 1;
          };
        };
        extraSettings = [
          (lib.mkIf config.setCursor {
            cursor = {
              xcursor-theme = cursor.theme;
              xcursor-size = cursor.size;
            };
          })
        ];
      };
    };
}
