# Mirror GitHub ↔ GitLab

Este repositorio se publica en:

- **GitHub**: https://github.com/BENDER35/sc_autoinst_kali_kali-mountainpi
- **GitLab**: https://gitlab.com/BENDER_5000/sc_autoinst_kali_kali-mountainpi

## Estrategia

- GitHub Actions: `.github/workflows/mirror-to-gitlab.yml` y `mirror-estandar.yml`.
- GitLab CI: `.gitlab-ci.yml` job `mirror-to-github` / `espejo_a_github_bidirectional`.
- Marcadores anti-bucle: `[skip mirror]` / `[mirror-skip]`.

## Secretos / variables requeridos

### En GitHub (repo settings > Secrets and variables > Actions)

- `GITLAB_TOKEN`: token con permiso para escribir en el repo de GitLab.

### En GitLab (Settings > CI/CD > Variables)

- `GH_TOKEN`: token con permiso para escribir en el repo de GitHub.

## Verificación

1. Hacer un push a `main` en GitHub.
2. Comprobar Action de mirror en verde.
3. Confirmar que el commit llega a GitLab.
4. Hacer un cambio en GitLab (o pipeline manual) y confirmar retorno a GitHub.

## Resolución de problemas

- **403/permission denied**: token sin scope o repo incorrecto.
- **Bucle de mirrors**: comprobar que los commits de sync incluyan `[skip mirror]`.
- **Conflictos**: sincronizar manualmente, resolver y volver a empujar.
