# Mirror Status
- GitHub: https://github.com/BENDER35/sc_autoinst_kali_kali-mountainpi
- GitLab: https://gitlab.com/BENDER_5000/sc_autoinst_kali_kali-mountainpi

This project is mirrored between GitHub and GitLab for backup and accessibility.


> **Destino**: Kali GNU/Linux Rolling 2026.3 (`aarch64`)  
> **Equipo**: `kali-mountainpi`  
> **IP**: `192.168.1.26` (SSH puerto `2250`, usuario `kali`)  
> **Origen de estructura**: clon adaptado de `sc_autoinst_win_C20`

Autoinstalador y paquete de despliegue para el equipo **kali-mountainpi** (Kali Linux). Esta carpeta mantiene la **misma estructura** que `sc_autoinst_win_C20`, pero con nombres/rutas adaptados a `kali` / `kali-mountainpi`.

## Idiomas

- Español: [README.md](README.md) · [Guía didáctica](docs/GUIA-DIDACTICA-ES.md)
- English: [README_EN.md](README_EN.md) · [Didactic guide](docs/GUIDE-EN.md)
- Asturianu/Bable: [README_AST.md](README_AST.md) · [Guía didáctica](docs/GUIA-DIDACTICA-AST.md)

## Contenido

| Ruta | Descripción |
|---|---|
| `Install-Apps.ps1` | Instalador original (PowerShell/Windows) heredado de la estructura base; **no es el instalador nativo de Kali**. |
| `app-catalog.json` | Catálogo de aplicaciones/equivalencias heredado. |
| `remote/` | Scripts de despliegue remoto (WinRM/SSH/pull) heredados. |
| `scripts/` | Scripts de espejo GitHub/GitLab. |
| `docs/` | Documentación y guías. |
| `target-info.json` | Metadatos del destino generado. |

## Uso rápido (Kali / Linux)

> Nota: el instalador PowerShell está pensado para Windows. En Kali, usa este paquete como inventario/estructura y adapta la instalación a `apt`, `flatpak` o scripts propios.

```bash
# Ver metadatos del destino
cat target-info.json

# Validar JSON del catálogo
jq -e '.schemaVersion == 1 and (.apps | length > 0)' app-catalog.json

# Conectarse al equipo objetivo (credenciales las introduces tú)
ssh -p 2250 kali@192.168.1.26
```

## Despliegue remoto

La carpeta `remote/` conserva la lógica del proyecto base. Para Kali, el método más natural es **SSH** (puerto 2250). Ajusta el inventario antes de usarlo:

```json
{
  "name": "kali-mountainpi",
  "host": "192.168.1.26",
  "method": "ssh",
  "sshUser": "kali",
  "sshPort": 2250
}
```

Revisa [docs/REMOTE-DEPLOYMENT.md](docs/REMOTE-DEPLOYMENT.md) antes de ejecutar despliegues.

## Espejo automático

- GitHub: `https://github.com/BENDER35/sc_autoinst_kali_kali-mountainpi`
- GitLab: `https://gitlab.com/BENDER_5000/sc_autoinst_kali_kali-mountainpi`

El espejo se configura con GitHub Actions y GitLab CI usando tokens en secretos/variables CI. Ver [docs/MIRROR.md](docs/MIRROR.md).

## Release

Las releases incluyen un ZIP con el contenido del paquete (excluyendo `.git` y artefactos temporales).

## Licencia

MIT. Ver [LICENSE](LICENSE).


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.


## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`Install-Apps.ps1`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/sc-autoinst-kali-kali-mountainpi.cmd` / `windows/sc-autoinst-kali-kali-mountainpi.ps1`, o el lanzador de raíz: `Install-Apps.ps1` | `powershell -ExecutionPolicy Bypass -File windows\sc-autoinst-kali-kali-mountainpi.ps1 --list` · `windows\sc-autoinst-kali-kali-mountainpi.cmd` |
| Android (APK) | `android/sc-autoinst-kali-kali-mountainpi.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/sc-autoinst-kali-kali-mountainpi.sh` | `bash termux/sc-autoinst-kali-kali-mountainpi.sh --install` · `bash termux/sc-autoinst-kali-kali-mountainpi.sh --list` · `bash termux/sc-autoinst-kali-kali-mountainpi.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/sc_autoinst_kali_kali-mountainpi · GitLab: https://gitlab.com/BENDER_5000/sc_autoinst_kali_kali-mountainpi
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
