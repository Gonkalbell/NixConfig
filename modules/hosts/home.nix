{ self, inputs, ... }:
{
  flake.homeModules.gonkalModule =
    { pkgs, config, ... }:
    {
      imports = [
        self.homeModules.neovim
        self.homeModules.noctalia
        inputs.nix-index-database.homeModules.default
      ];

      home = {
        stateVersion = "24.11";
        packages = with pkgs; [
          aseprite
          curl
          discord
          freerdp
          godot_4
          ldtk
          nil
          nixfmt
          openvpn
          slack
          tiled
          wget
        ];

        sessionVariables = {
          EDITOR = "nvim";
        };
      };

      programs = {
        home-manager.enable = true;

        claude-code.enable = true;

        direnv = {
          enable = true;
          enableFishIntegration = true;
        };

        firefox = {
          enable = true;
          configPath = "${config.xdg.configHome}/mozilla/firefox";
        };

        fish.enable = true;

        git = {
          enable = true;
          lfs.enable = true;
          settings.user.email = "johnmichaelbell@gmail.com";
          settings.user.name = "John Michael Bell";
        };

        kitty.enable = true;

        nix-index = {
          enable = true;
          enableBashIntegration = true;
          enableFishIntegration = true;
        };

        nix-index-database.comma.enable = true;

        ripgrep.enable = true;

        starship.enable = true;

        vscode.enable = true;
      };

      services.remmina.enable = true;

      targets.genericLinux = {
        enable = true;
        gpu.enable = true;
      };
    };
}
