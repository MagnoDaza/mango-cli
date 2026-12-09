# Mango CLI

`mango` es la herramienta de línea de comandos de Mango. Permite gestionar cuentas y recursos, y abrir conexiones como cliente o desde un sitio.

Es una bifurcación independiente de [fosrl/cli](https://github.com/fosrl/cli), desarrollado por Fossorial, Inc. El código se distribuye conforme a la licencia [AGPL-3.0](LICENSE). Mango no está afiliado a Fossorial.

## Compilar e instalar

Con Go y Make instalados, ejecuta `make build`. El ejecutable queda en `bin/mango` (`bin/mango.exe` en Windows). Ejecuta `./bin/mango --help` para ver los comandos.

Las [publicaciones de Mango CLI](https://github.com/MagnoDaza/mango-cli/releases) incluyen los binarios y el instalador MSI para Windows. También puedes ejecutar `sh ./get-cli.sh` o usar la imagen `ghcr.io/magnodaza/mango-cli`.

Se conserva el directorio de configuración `~/.config/pangolin` para reutilizar las cuentas y preferencias existentes.
