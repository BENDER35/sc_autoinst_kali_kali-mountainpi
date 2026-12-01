# Guía didáctica — sc_autoinst_kali_kali-mountainpi

Esta guía explica, paso a paso, cómo usar y adaptar el paquete generado para el equipo **kali-mountainpi** (`192.168.1.26`, Kali Linux aarch64).

## 1. Qué es este paquete

Es una copia estructural de `sc_autoinst_win_C20` adaptada al destino `kali/kali-mountainpi`. Sirve como:

- Inventario de aplicaciones y equivalencias (`app-catalog.json`).
- Base de scripts de despliegue remoto (`remote/`).
- Base de documentación y automatización de espejo (`docs/`, `scripts/`, workflows CI).

> **Importante**: el script `Install-Apps.ps1` es para Windows/PowerShell. En Kali no se ejecuta tal cual; se usa como referencia o se adapta.

## 2. Estructura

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

## 3. Requisitos

- Acceso a la red local y al equipo `192.168.1.26`.
- Cliente SSH (para administración de Kali).
- `jq` para validar JSON.
- `git`, `gh`, `glab` para publicar y verificar espejos.

## 4. Validación local

```bash
jq -e '.schemaVersion == 1 and (.apps | length > 0)' app-catalog.json
jq -e '([.apps[].id] | length) == ([.apps[].id] | unique | length)' app-catalog.json
```

## 5. Conexión al equipo objetivo

El equipo identificado es Kali Linux con SSH en puerto 2250:

```bash
ssh -p 2250 kali@192.168.1.26
```

La contraseña/credenciales las introduces tú en el momento de la conexión. No las guardes en el repositorio.

## 6. Adaptar instalación a Kali

El catálogo original está orientado a equivalencias Windows (winget/choco/scoop). Para Kali, adapta por capas:

1. **APT**: paquetes nativos Debian/Kali (`sudo apt install ...`).
2. **Flatpak/Snap**: solo si aplica y está configurado.
3. **Script manual**: binarios, releases oficiales, o herramientas de Kali.

Recomendación: crea un script `install-kali.sh` con idempotencia, logs y `--dry-run`.

## 7. Despliegue remoto

Para Kali, usa `method: ssh` y puerto 2250 en el inventario. El proyecto base trae `remote/Deploy-Remote.ps1`; si el controlador es Linux, puedes ejecutar la lógica equivalente por SSH/scp o adaptar el script.

## 8. Espejo GitHub ↔ GitLab

- GitHub: repo principal y Actions.
- GitLab: espejo con CI.
- Secretos/variables: `GITLAB_TOKEN` en GitHub; `GH_TOKEN` en GitLab.

Verifica que los workflows terminen en verde y que los commits aparezcan en ambos remotos.

## 9. Releases

Genera un ZIP por release con el contenido del paquete, por ejemplo:

```bash
zip -r sc_autoinst_kali_kali-mountainpi-v1.0.0.zip . -x '.git/*'
```

Publica la release en GitHub y comprueba el asset.

## 10. Seguridad

- No subas contraseñas, tokens ni `remote-inventory.json` real.
- Usa `passwordEnv` o claves SSH.
- Prueba con `--dry-run`/simulación antes de instalar.
- Revisa el alcance de red: esta IP es una LAN privada.
