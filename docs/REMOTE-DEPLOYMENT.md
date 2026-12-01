# Despliegue remoto — kali-mountainpi

Destino: `kali-mountainpi` (`192.168.1.26`, Kali Linux aarch64), SSH puerto `2250`.

## Método recomendado: SSH

El paquete base incluye scripts de despliegue orientados a Windows/WinRM. Para este equipo Kali, el método recomendado es SSH.

Ejemplo de inventario:

```json
{
  "defaults": { "method": "ssh", "remoteWorkDir": "/opt/autoinstall" },
  "targets": [
    {
      "name": "kali-mountainpi",
      "host": "192.168.1.26",
      "method": "ssh",
      "sshUser": "kali",
      "sshPort": 2250,
      "sshKey": "~/.ssh/id_ed25519"
    }
  ]
}
```

> Nota: si usas contraseña, introdúcela tú en el momento de la ejecución; no la guardes en el repositorio. Ajusta los scripts de `remote/` si necesitas soporte explícito de `sshPort`.

## Comprobación manual

```bash
ssh -p 2250 kali@192.168.1.26 'uname -a && cat /etc/os-release'
```

## Seguridad

- No almacenar credenciales en git.
- Usar claves SSH o variables de entorno.
- Probar en modo simulación/dry-run antes de aplicar cambios.
