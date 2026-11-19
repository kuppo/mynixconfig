{
  self,
  inputs,
  ...
}:
{
  flake.wrappers.cpptools =
    {
      pkgs,
      wlib,
      config,
      lib,
      ...
    }:
    {
      imports = [ wlib.modules.default ];
      config = {
        package = lib.mkDefault pkgs.vscode-extensions.ms-vscode.cpptools;
        exePath = "share/vscode/extensions/ms-vscode.cpptools/debugAdapters/bin/OpenDebugAD7";
        binName = "OpenDebugAD7";
        constructFiles."myfile-copy" = {
          relPath = "share/vscode/extensions/ms-vscode.cpptools/debugAdapters/bin/nvim-dap.ad7Engine.json";
          builder = ''cp ${config.package}/share/vscode/extensions/ms-vscode.cpptools/debugAdapters/bin/cppdbg.ad7Engine.json "$2"'';
        };
      };
    };
}
