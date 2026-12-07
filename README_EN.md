# sc_autoinst_kali_kali-mountainpi

> **Target**: Kali GNU/Linux Rolling 2026.3 (`aarch64`)  
> **Host**: `kali-mountainpi`  
> **IP**: `192.168.1.26` (SSH port `2250`, user `kali`)  
> **Structure origin**: adapted clone of `sc_autoinst_win_C20`

Auto-installer/deployment package for **kali-mountainpi** (Kali Linux). This folder keeps the **same structure** as `sc_autoinst_win_C20`, with names/paths adapted to `kali` / `kali-mountainpi`.

## Languages

- Español: [README.md](README.md) · [Guía didáctica](docs/GUIA-DIDACTICA-ES.md)
- English: [README_EN.md](README_EN.md) · [Didactic guide](docs/GUIDE-EN.md)
- Asturianu/Bable: [README_AST.md](README_AST.md) · [Guía didáctica](docs/GUIA-DIDACTICA-AST.md)

## Contents

| Path | Description |
|---|---|
| `Install-Apps.ps1` | Original PowerShell/Windows installer inherited from the base structure; **not a native Kali installer**. |
| `app-catalog.json` | Inherited application/equivalence catalog. |
| `remote/` | Inherited remote deployment scripts (WinRM/SSH/pull). |
| `scripts/` | GitHub/GitLab mirror scripts. |
| `docs/` | Documentation and guides. |
| `target-info.json` | Generated target metadata. |

## Quick usage (Kali / Linux)

> Note: the PowerShell installer targets Windows. On Kali, use this package as inventory/structure and adapt installation to `apt`, `flatpak`, or custom scripts.

```bash
# Inspect target metadata
cat target-info.json

# Validate catalog JSON
jq -e '.schemaVersion == 1 and (.apps | length > 0)' app-catalog.json

# Connect to target host (enter credentials yourself)
ssh -p 2250 kali@192.168.1.26
```

## Remote deployment

The `remote/` folder keeps the base project logic. For Kali, **SSH** (port 2250) is the natural method. Adjust the inventory before use:

```json
{
  "name": "kali-mountainpi",
  "host": "192.168.1.26",
  "method": "ssh",
  "sshUser": "kali",
  "sshPort": 2250
}
```

Review [docs/REMOTE-DEPLOYMENT.md](docs/REMOTE-DEPLOYMENT.md) before running deployments.

## Automatic mirror

- GitHub: `https://github.com/BENDER35/sc_autoinst_kali_kali-mountainpi`
- GitLab: `https://gitlab.com/BENDER_5000/sc_autoinst_kali_kali-mountainpi`

Mirroring is configured with GitHub Actions and GitLab CI using tokens in CI secrets/variables. See [docs/MIRROR.md](docs/MIRROR.md).

## Release

Releases include a ZIP with the package contents (excluding `.git` and temporary artifacts).

## License

MIT. See [LICENSE](LICENSE).


## Windows (.NET) version

The mirror is also implemented in C#/.NET 10 under `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "your-gitlab-token"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "your-github-token"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Target repositories are preconfigured in `mirror.json`; you can also pass `--repo=owner/name.git`.


## Windows usage

- **WSL2 (recommended):** run `wsl --install`, open Ubuntu and use the `.sh` scripts as on Linux.
- **Native PowerShell:** the mirror scripts have `.ps1` versions in `scripts/`:

```powershell
$env:GITLAB_TOKEN = "your-gitlab-token"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "your-github-token"
.\scripts\mirror-to-github.ps1
```

- If the main script is Bash-only, run it from WSL or Git Bash.


## Android usage

- **Termux (recommended):** install Termux from F-Droid, run `pkg update && pkg install git openssh`, then clone the repository with `git clone <url>`.
- **Termux mirror scripts:** available in `scripts/` with the `.termux.sh` suffix:

```bash
export GITLAB_TOKEN="your-gitlab-token"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="your-github-token"
./scripts/mirror-to-github.termux.sh
```

- The original `.sh` scripts also work in Termux. If a tool needs a desktop environment, use `proot-distro install ubuntu`.
