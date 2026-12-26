# NOTE: This is a mirror

This repository is mirrored from
[tangled.org/@uprph.dev/palette.nix](https://tangled.org/@uprph.dev/palette.nix).
Send issues and pull requests there. Pushes to this mirror are overwritten.

<img src="./assets/banner.png" alt="palette.nix banner" width="100%">

# palette.nix

palette.nix is a small NixOS module that turns a [Base16](https://github.com/tinted-theming/home)
(or any `base00`…`baseFF` / 0 to 255) colorscheme into a ready-to-use palette.

Load a scheme from an attribute set or a JSON / TOML file and get every
color back in **hex** and **RGB**: plain, translucent and per channel (more formats will be implemented).

It gives you:
- **Named colors** of your own (`text`, `border`, …), grouped and nested in attribute sets.
- **Color mixing** helpers: `tint`, `shade`, `multiplyMix`, `dodge`, `burn`, …
- **Assets**: fonts, cursors and icon themes, kept next to the scheme with respective sizes

## Documentation

| Section | Contents |
| --- | --- |
| [Options and output shape](./docs/options.md) | Every option and the shape of a color. |
| [Colorschemes](./docs/colorscheme.md) | Creation of colorscheme and standalone color scheme. |
| [Named colors](./docs/colors.md) | Meaning-based colors, groups and retrieval functions. |
| [Color mixing](./docs/color-mixing.md) | Functions for `tint`, `shade`, blend modes and chaining these. |
| [Assets](./docs/assets.md) | Store Fonts, cursors and icons for your theme. |
| [Standalone library](./docs/lib.md) | Build a palette without the NixOS module. |
| [Examples](./example) | Examples of configurations and different format colorscheme files. |

## Install

```nix
{
  inputs.palette-nix.url = "git+https://tangled.org/uprph.dev/palette.nix";

  outputs = { nixpkgs, palette-nix, ... }: {
    nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
      modules = [
        palette-nix.nixosModules.default
        ./configuration.nix
      ];
    };
  };
}
```

## Standalone library

The same palette builder is available as a flake output, without the NixOS
module:

```nix
  palette = input.palette-nix.lib.buildPalette {
    colors = ./catppuccin.json;
  };
```

See [Standalone library](./docs/lib.md) for `buildPalette` and the
color helpers.

## Wide range of adaptability
This is a basic example how it can be used.
```nix
{ config, pkgs, ... }:
{
  palette = {
    # Load the scheme
    enable = true;

    # A scheme file (.json, .toml) or an attribute set of `baseNN` colors
    colorscheme = ./catppuccin.json;

    # Opacity used for the `withOpacity` values
    opacity = 0.9;

    # Your own names for the colors, grouped as deep as you like
    colors = {
      text = "#cdd6f4";
      background = "#1e112e";
      programming = {
        something = "#00001144";
        editor = { 
            foreground = "#00000011";
            background = "#1e1e2e";
        };
      };
    };
  };
}
```

## License
See the repository for license information.
