{
  description = "triggers jellyfin library scan";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system:
        let pkgs = import nixpkgs { inherit system; }; in
        {
          default = pkgs.writeShellApplication {
            name = "jfscan";
            runtimeInputs = [ pkgs.python3 ];
            text = ''
              exec python3 ${./jfscan} "$@"
            '';
          };
        });
    };
}
