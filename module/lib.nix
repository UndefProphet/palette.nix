{
  lib,
  ...
}:
let
  palette-lib = import ./lib { inherit lib; };
  formatConversion = import ./lib/color-conversion.nix { inherit lib; };
  formats = import ./lib/color-formats.nix { inherit lib; };
  mixing = import ./lib/color-mixing.nix { inherit lib; };
in
lib.makeExtensible (self: {

  inherit (palette-lib)
    buildPalette
    ;

  inherit (formatConversion)
    hexStringToRGB
    rgbValueToHex
    hexValueToRGB
    intToHexByte
    hexOpacityToFloat
    floatOpacityToHex
    convertToColorFormat
    ;

  inherit (formats)
    generateRGB
    generateHex
    ;

  inherit (mixing)
    linearMixRatio
    evenMix
    tint
    shade
    multiplyMix
    screenMix
    dodge
    burn
    ;

})
