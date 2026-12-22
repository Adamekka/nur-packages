# Selects the packages that CI builds and uploads to the public binary cache.
{
  pkgs ? import <nixpkgs> { },
}:

let
  packages = builtins.attrValues (import ./default.nix { inherit pkgs; });
in
{
  cacheOutputs = builtins.concatMap (package: map (output: package.${output}) package.outputs) (
    # Unfree packages must not be redistributed, even where the local Nix config allows them.
    builtins.filter (package: !package.meta.broken && !package.meta.unfree) packages
  );
}
