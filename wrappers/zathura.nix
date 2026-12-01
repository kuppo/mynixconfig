{ self, ... }:
{
  flake.wrappers.zathura =
    {
      pkgs,
      wlib,
      lib,
      config,
      options,
      ...
    }:
    {
      imports = [ wlib.wrapperModules.zathura ];
      config = {
        # overrides = [
        #   (pkg: pkg.override { useMupdf = false; })
        # ];
        settings = {
          font = "Sans normal 12";
          recolor = true;
          recolor-lightcolor = "#111111";
          recolor-darkcolor = "#aaaaaa";
          recolor-keephue = true;
          selection-clipboard = "clipboard";
        };
        mappings = {
          "[normal] bb" = "feedkeys :bmark<Space>";
          "[normal] bd" = "feedkeys :bdelete<Space> ";
          "[normal] bl" = "feedkeys :blist<Return>";
          "[normal] bj" = "feedkeys :bjump<Space>";
          "[normal] O" = "file_chooser";
          "[normal] =" = "zoom in";
          "[normal] -" = "zoom out";
        };
      };
    };
}
