# sc_autoinst_kali_kali-mountainpi

> **Destín**: Kali GNU/Linux Rolling 2026.3 (`aarch64`)  
> **Equipu**: `kali-mountainpi`  
> **IP**: `192.168.1.26` (SSH puertu `2250`, usuariu `kali`)  
> **Orixe de la estructura**: clon adautáu de `sc_autoinst_win_C20`

Autoinstalador y paquete de despliegue pal equipu **kali-mountainpi** (Kali Linux). Esta carpeta caltién la **mesma estructura** que `sc_autoinst_win_C20`, pero con nomes/rutes adautaos a `kali` / `kali-mountainpi`.

## Llingües

- Español: [README.md](README.md) · [Guía didáctica](docs/GUIA-DIDACTICA-ES.md)
- English: [README_EN.md](README_EN.md) · [Didactic guide](docs/GUIDE-EN.md)
- Asturianu/Bable: [README_AST.md](README_AST.md) · [Guía didáctica](docs/GUIA-DIDACTICA-AST.md)

## Conteníu

| Ruta | Descripción |
|---|---|
| `Install-Apps.ps1` | Instalador orixinal (PowerShell/Windows) heredáu de la estructura base; **nun ye l'instalador nativu de Kali**. |
| `app-catalog.json` | Catálogu d'aplicaciones/equivalencies heredáu. |
| `remote/` | Scripts de despliegue remotu (WinRM/SSH/pull) heredaos. |
| `scripts/` | Scripts d'espeyu GitHub/GitLab. |
| `docs/` | Documentación y guíes. |
| `target-info.json` | Metadatos del destín xeneráu. |

## Usu rápidu (Kali / Linux)

> Nota: l'instalador PowerShell ta pensáu pa Windows. En Kali, usa esti paquete como inventariu/estructura y adauta la instalación a `apt`, `flatpak` o scripts propios.

```bash
# Ver metadatos del destín
cat target-info.json

# Validar JSON del catálogu
jq -e '.schemaVersion == 1 and (.apps | length > 0)' app-catalog.json

# Coneutase al equipu oxetivu (les credenciales introdúzles tu)
ssh -p 2250 kali@192.168.1.26
```

## Despliegue remotu

La carpeta `remote/` caltién la lóxica del proyeutu base. Pa Kali, el métodu más natural ye **SSH** (puertu 2250). Axusta l'inventariu enantes d'usalu:

```json
{
  "name": "kali-mountainpi",
  "host": "192.168.1.26",
  "method": "ssh",
  "sshUser": "kali",
  "sshPort": 2250
}
```

Revisa [docs/REMOTE-DEPLOYMENT.md](docs/REMOTE-DEPLOYMENT.md) enantes d'executar despliegues.

## Espeyu automáticu

- GitHub: `https://github.com/BENDER35/sc_autoinst_kali_kali-mountainpi`
- GitLab: `https://gitlab.com/BENDER_5000/sc_autoinst_kali_kali-mountainpi`

L'espeyu configúrase con GitHub Actions y GitLab CI usando tokens en secretos/variables CI. Ver [docs/MIRROR.md](docs/MIRROR.md).

## Release

Les releases inclúin un ZIP col conteníu del paquete (escluyendo `.git` y artefactos temporales).

## Llicencia

MIT. Ver [LICENSE](LICENSE).


## Versión de Windows (.NET)

L’espeyu tamién ta implementáu en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "el-to-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "el-to-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino vienen configuraos en `mirror.json`; tamién puedes indicar `--repo=owner/name.git`.


## Usu en Windows

- **WSL2 (recomendáu):** executar `wsl --install`, abrir Ubuntu y executar los scripts `.sh` como en Linux.
- **PowerShell nativu:** los scripts d’espeyu tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "el-to-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "el-to-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si’l script principal ye solo Bash, executalu dende WSL o Git Bash.


## Usu n'Android

- **Termux (recomendáu):** instala Termux dende F-Droid y executa `pkg update && pkg install git openssh`; dempués clona’l repositoriu con `git clone <url>`.
- **Scripts d’espeyu pa Termux:** tan en `scripts/` col sufixu `.termux.sh`:

```bash
export GITLAB_TOKEN="el-to-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="el-to-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` orixinales tamién funcionen en Termux. Si una ferramienta rique escritoriu, usa `proot-distro install ubuntu`.
