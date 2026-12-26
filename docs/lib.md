# Standalone library

The flake exposes the palette builder on its own, so a palette can be built
without importing the NixOS module. The output is the same `hex` and `rgb`
tree the module produces (see [Output shape](./options.md#output-shape)).

```nix
{
  inputs.palette-nix.url = "git+https://tangled.org/uprph.dev/palette.nix";

  outputs = { nixpkgs, palette-nix, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      palette = palette-nix.lib.buildPalette {
        colors = ./catppuccin.json;
        defaultOpacity = 0.9;
      };
    in
    {
      packages.${system}.default = pkgs.writeText "palette.txt" ''
        background = ${palette.hex.base00.normal}
        foreground = ${palette.rgb.base05.normal}
      '';
    };
}
```

`palette-nix.lib` works on JSON, TOML and attribute sets. It does not need
`pkgs`.

## Building from a scheme

`buildPalette { colors, defaultOpacity ? 1.0 }` loads a scheme and returns
`{ hex, rgb }`. `colors` is either an attribute set or a path:

```nix
let
  palette = palette-nix.lib.buildPalette {
    colors = {
      base00 = "#1e1e2e";
      base0D = "#89b4fa";
    };
  };
in
palette.hex.base0d.normal   # "89b4fa"
palette.rgb.base0d.normal   # "rgb(137, 180, 250)"
```

Each color carries `normal`, `withOpacity`, `opacity`, `r`, `g` and `b`, as
described in [Output shape](./options.md#output-shape).

## Color helpers

The same helpers the module exposes under `config.lib.palette` are available
directly:

- `convertToColorFormat "hex" color` / `convertToColorFormat "rgb" color`
- `hexStringToRGB`, `rgbValueToHex`, `hexValueToRGB`
- `intToHexByte`, `hexOpacityToFloat`, `floatOpacityToHex`
- `generateRGB`, `generateHex`
- `linearMixRatio`, `evenMix`, `tint`, `shade`, `multiplyMix`, `screenMix`,
  `dodge`, `burn`

See [Named colors](./colors.md) and [Color mixing](./color-mixing.md) for how
they behave. `getBase` is the exception: it reads `config.palette`, so it is
only available inside the NixOS module.
