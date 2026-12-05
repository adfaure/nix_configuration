nixos:
    # obsdidian from unstable needs unfree
    NIXPKGS_ALLOW_UNFREE=1 nixos-rebuild switch --flake .#$(hostname) --use-remote-sudo --impure

hm:
    home-manager --flake .#$(whoami) switch -b backup

update-nixvim:
    nix flake update nixvim-config
