# Guía didáctica — sc_autoinst_kali_kali-mountainpi

Esta guía esplica, pasu a pasu, cómo usar y adautar el paquete xeneráu pal equipu **kali-mountainpi** (`192.168.1.26`, Kali Linux aarch64).

## 1. Qué ye esti paquete

Ye una copia estructural de `sc_autoinst_win_C20` adautada al destín `kali/kali-mountainpi`. Sirve como:

- Inventariu d'aplicaciones y equivalencies (`app-catalog.json`).
- Base de scripts de despliegue remotu (`remote/`).
- Base de documentación y automatización d'espeyu (`docs/`, `scripts/`, workflows CI).

> **Importante**: el script `Install-Apps.ps1` ye pa Windows/PowerShell. En Kali nun s'executa tal cual; úsase como referencia o adáutase.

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

- Accesu a la rede llocal y al equipu `192.168.1.26`.
- Veceru SSH (p'alministración de Kali).
- `jq` pa validar JSON.
- `git`, `gh`, `glab` pa publicar y verificar espeyos.

## 4. Validación llocal

```bash
jq -e '.schemaVersion == 1 and (.apps | length > 0)' app-catalog.json
jq -e '([.apps[].id] | length) == ([.apps[].id] | unique | length)' app-catalog.json
```

## 5. Conexón al equipu oxetivu

L'equipu identificáu ye Kali Linux con SSH nel puertu 2250:

```bash
ssh -p 2250 kali@192.168.1.26
```

La contraseña/credenciales introdúzles tu nel momentu de la conexón. Nun les guardes nel repositoriu.

## 6. Adautar instalación a Kali

El catálogu orixinal ta orientáu a equivalencies Windows (winget/choco/scoop). Pa Kali, adauta per capes:

1. **APT**: paquetes nativos Debian/Kali (`sudo apt install ...`).
2. **Flatpak/Snap**: solo si aplica y ta configuráu.
3. **Script manual**: binarios, releases oficiales, o ferramientes de Kali.

Recomendación: crea un script `install-kali.sh` idempotente, con logs y `--dry-run`.

## 7. Despliegue remotu

Pa Kali, usa `method: ssh` y puertu 2250 nel inventariu. El proyeutu base trai `remote/Deploy-Remote.ps1`; si'l controlador ye Linux, puedes executar la lóxica equivalente per SSH/scp o adautar el script.

## 8. Espeyu GitHub ↔ GitLab

- GitHub: repo principal y Actions.
- GitLab: espeyu con CI.
- Secretos/variables: `GITLAB_TOKEN` en GitHub; `GH_TOKEN` en GitLab.

Verifica que los workflows acaben en verde y que los commits apaezan nos dos remotos.

## 9. Releases

Xenera un ZIP por release col conteníu del paquete, por exemplu:

```bash
zip -r sc_autoinst_kali_kali-mountainpi-v1.0.0.zip . -x '.git/*'
```

Publica la release en GitHub y comprueba l'asset.

## 10. Seguridá

- Nun xubas contraseñes, tokens nin `remote-inventory.json` real.
- Usa `passwordEnv` o claves SSH.
- Prueba con `--dry-run`/simulación enantes d'instalar.
- Revisa l'algame de rede: esta IP ye una LAN privada.
