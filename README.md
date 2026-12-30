# nixfiles

## Hosts

| Output                                 | Type          |
|----------------------------------------|---------------|
| `.#homeConfigurations."st4nson@linux"` | standalone HM |
| `.#nixosConfigurations.shodan`         | NixOS         |

## Quick start

### Linux (standalone Home Manager)

```bash
home-manager switch --flake '.#st4nson@linux'
```

### NixOS (shodan)

```bash
# Build only
sudo nixos-rebuild build --flake '.#shodan'

# Build + activate
sudo nixos-rebuild switch --flake '.#shodan'
```

### Sanity checks

```bash
nix flake check                                                       # validate flake
nix eval '.#homeConfigurations."st4nson@linux".config.home.username'  # eval-only
sudo nixos-rebuild build --flake '.#shodan' --show-trace              # debug builds
```
