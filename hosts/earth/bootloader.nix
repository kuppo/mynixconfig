{ self, ... }:
{
  flake.nixosModules.earthBootloader = {
    config = {
      boot = {
        extraModprobeConfig = ''
          options hid_apple fnmode=2
        '';
        plymouth = {
          enable = false;
          extraConfig = ''
            DeviceScale=2
          '';
          # theme = "breeze";
        };
        resumeDevice = "/dev/vg1/swap";
        consoleLogLevel = 0;
        kernelParams = [
          "quiet"
          "udev.log_level=3"
        ];
        loader = {
          systemd-boot = {
            enable = true;
            configurationLimit = 3;
            edk2-uefi-shell.enable = true;
            windows.windowsHome = {
              title = "Windows 11 Home Edition (For RuiRui)";
              efiDeviceHandle = "HD0b";
            };
          };
          efi.canTouchEfiVariables = true;
        };
      };
    };
  };
}
