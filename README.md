# sc_autoinst_kali_kali-mountainpi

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
