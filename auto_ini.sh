#!/usr/bin/env bash

set -Eeuo pipefail

if [[ "${EUID}" -eq 0 ]]; then
    printf 'Ejecuta este script con tu usuario normal; solicitará sudo cuando haga falta.\n' >&2
    exit 1
fi

if [[ ! -r /etc/os-release ]]; then
    printf 'No se pudo identificar la distribución: falta /etc/os-release.\n' >&2
    exit 1
fi

# shellcheck disable=SC1091
source /etc/os-release
if [[ "${ID:-}" != "ubuntu" ]]; then
    printf 'Este script solo está destinado a Ubuntu (detectado: %s).\n' "${PRETTY_NAME:-desconocido}" >&2
    exit 1
fi

if ! command -v apt-get >/dev/null 2>&1; then
    printf 'No se encontró apt-get; no se puede continuar.\n' >&2
    exit 1
fi

printf 'Distribución detectada: %s\n' "${PRETTY_NAME:-Ubuntu}"
printf 'Se actualizarán los índices y se instalarán actualizaciones disponibles.\n'
sudo -v
sudo apt-get update
sudo apt-get upgrade

printf 'Actualización terminada. Reinicia si el sistema lo solicita.\n'
