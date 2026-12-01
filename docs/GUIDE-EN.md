# Didactic Guide — sc_autoinst_kali_kali-mountainpi

This guide explains, step by step, how to use and adapt the package generated for **kali-mountainpi** (`192.168.1.26`, Kali Linux aarch64).

## 1. What this package is

It is a structural copy of `sc_autoinst_win_C20` adapted to the `kali/kali-mountainpi` target. It provides:

- Application/equivalence inventory (`app-catalog.json`).
- Remote deployment script base (`remote/`).
- Documentation and mirror automation base (`docs/`, `scripts/`, CI workflows).

> **Important**: `Install-Apps.ps1` is for Windows/PowerShell. On Kali, do not run it as-is; use it as reference or adapt it.

## 2. Structure

```text
sc_autoinst_kali_kali-mountainpi/
├── app-catalog.json
├── Install-Apps.ps1
├── target-info.json
├── README*.md
├── GUIA_DIDACTICA*.md
├── docs/
├── remote/
├── scripts/
└── .github/workflows/
```

## 3. Requirements

- Local network access to `192.168.1.26`.
- SSH client (for Kali administration).
- `jq` for JSON validation.
- `git`, `gh`, `glab` for publishing and mirror verification.

## 4. Local validation

```bash
jq -e '.schemaVersion == 1 and (.apps | length > 0)' app-catalog.json
jq -e '([.apps[].id] | length) == ([.apps[].id] | unique | length)' app-catalog.json
```

## 5. Connecting to the target host

The identified host is Kali Linux with SSH on port 2250:

```bash
ssh -p 2250 kali@192.168.1.26
```

Enter credentials yourself at connection time. Never commit them to the repository.

## 6. Adapting installation to Kali

The original catalog targets Windows equivalences (winget/choco/scoop). For Kali, adapt by layers:

1. **APT**: native Debian/Kali packages (`sudo apt install ...`).
2. **Flatpak/Snap**: only where applicable/configured.
3. **Manual script**: binaries, official releases, or Kali tools.

Recommendation: create an idempotent `install-kali.sh` with logs and `--dry-run`.

## 7. Remote deployment

For Kali, use `method: ssh` and port 2250 in inventory. The base project includes `remote/Deploy-Remote.ps1`; from a Linux controller, use equivalent SSH/scp logic or adapt the script.

## 8. GitHub ↔ GitLab mirror

- GitHub: primary repo and Actions.
- GitLab: mirror with CI.
- Secrets/variables: `GITLAB_TOKEN` in GitHub; `GH_TOKEN` in GitLab.

Verify workflows finish green and commits appear on both remotes.

## 9. Releases

Create a ZIP per release with package contents, for example:

```bash
zip -r sc_autoinst_kali_kali-mountainpi-v1.0.0.zip . -x '.git/*'
```

Publish the release on GitHub and check the asset.

## 10. Security

- Do not commit passwords, tokens, or real `remote-inventory.json`.
- Use `passwordEnv` or SSH keys.
- Test with `--dry-run`/simulation before installing.
- Review network scope: this IP is on a private LAN.
