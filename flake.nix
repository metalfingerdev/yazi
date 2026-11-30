{
  # yazi, with the one program its config opens files with (yazi.toml: nvim). Optional: without Nix,
  # install yazi and neovim. The config is still ~/.config/yazi.
  description = "yazi with the programs its config calls";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      mkPackage = pkgs: pkgs.symlinkJoin {
        name = "yazi-with-tools";
        paths = [ pkgs.yazi ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        # last on PATH: the system's own nvim (the wrapped one) wins
        postBuild = ''
          wrapProgram $out/bin/yazi --suffix PATH : ${pkgs.lib.makeBinPath [ pkgs.neovim ]}
        '';
        meta.mainProgram = "yazi";
      };
    in
    {
      lib.mkPackage = mkPackage;
      packages = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ]
        (system: { default = mkPackage nixpkgs.legacyPackages.${system}; });
    };
}
