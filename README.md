# Mikuboot
A miku boot animation because she's living in my computer.

Inspired by [ooo.eeeee.ooo](https://ooo.eeeee.ooo) and the song Miku by Anamanaguchi.

![mikuboot boot animation](mikuboot/source.gif)

## Usage as a flake with nixosModule output

```nix
{
  inputs = {
    nixpkgs.url = "...";
    mikuboot = {
      url = "gitlab:evysgarden/mikuboot";
      inputs.nixpkgs.follows = ""; # only useful for the package output
    };
  };
  
  outputs = { nixpkgs, mikuboot, ...}: {
    nixosConfigurations.teto = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        # add mikuboot module
        mikuboot.nixosModules.default 

        # configuration.nix
        {
          plymouth = {
            enable = true;

            # add theme package and name
            themePackages = [ pkgs.mikuboot ];
            theme = "mikuboot";
          };
        }
      ];
    };
  }
}
```
