{ lib }:
lib.makeExtensible (self: {

  # Parsers
  fromJson = path: builtins.fromJSON (builtins.readFile path);
  fromToml = path: builtins.fromTOML (builtins.readFile path);

  fileParsers = {
    json = self.fromJson;
    toml = self.fromToml;
  };

  #
  fileExtensionFromPath =
    path:
    lib.pipe path [
      toString
      baseNameOf
      (lib.splitString ".")
      lib.last
      lib.toLower
    ];

  parseFromFile =
    filePath:
    lib.pipe filePath [
      self.fileExtensionFromPath
      (
        fileExtension:
        self.fileParsers.${fileExtension}
          or (throw "palette.nix: unsupported filetype '.${fileExtension}' in ${toString filePath}")
      )
      (parser: parser filePath)
    ];

})
