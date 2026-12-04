# NixOS konfiguracija (flake)

Host: `nixos` · grana: `nixos-unstable` · repozitorij: `borko17/nixos-config`

## Clean install: koraci

1. **Instaliraj osnovni NixOS** (bez Secure Boota za početak).

2. **Privremeni shell sa gitom:**
   ```bash
   nix-shell -p git
   ```

3. **SSH ključ za GitHub** (novi ključ na novom sistemu):
   ```bash
   ssh-keygen -t ed25519
   cat ~/.ssh/id_ed25519.pub     # dodaj na GitHub: Settings → SSH and GPG keys
   ssh -T git@github.com
   ```

4. **Kloniraj konfiguraciju:**
   ```bash
   git clone git@github.com:borko17/nixos-config.git ~/.nixos-config
   ```

5. **Zamijeni hardversku konfiguraciju** (UUID-ovi particija su novi):
   ```bash
   cp /etc/nixos/hardware-configuration.nix ~/.nixos-config/hardware-configuration.nix
   ```

6. **Privremeno isključi Lanzaboote** (zakomentariraj `./modules/lanzaboote.nix` u `configuration.nix`) i primijeni:
   ```bash
   cd ~/.nixos-config
   git add -A
   sudo nixos-rebuild switch --flake .#nixos
   ```

7. **Secure Boot ključevi** (nisu u repozitoriju, `/var/lib/sbctl`):
   ```bash
   sudo sbctl create-keys
   ```
   Vrati modul za Lanzaboote u `configuration.nix`, pa ponovo `switch`.
   U firmware-u uključi Setup Mode, zatim:
   ```bash
   sudo sbctl enroll-keys --microsoft
   sudo sbctl verify
   ```
   Pa uključi Secure Boot.

8. **Provjera:**
   ```bash
   nixos-version
   bootctl status
   ```

## Redovno održavanje

```bash
switch      # nix flake update + rebuild + bilježi datum upgradea
push        # commit sa datumom + push na GitHub
```

Povratak na prethodnu generaciju:

```bash
sudo nixos-rebuild switch --rollback
```

## Napomene

- Novi fajl mora u git (`git add`), inače ga flake ne vidi.
- Git komande pokretati bez `sudo` (inače `.git` dobije root vlasništvo).
- Ključeve iz `/var/lib/sbctl` i privatni SSH ključ nikad ne stavljati u repozitorij.
