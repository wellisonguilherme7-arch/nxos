#!/usr/bin/env bash
# Gera a ISO do nx OS. Rode em Debian/Ubuntu (ou numa VM) com internet.
set -euo pipefail
cd "$(dirname "$0")"

SUDO=""
if [ "$(id -u)" != "0" ]; then SUDO="sudo"; fi

$SUDO apt-get update
$SUDO apt-get install -y live-build debian-archive-keyring

$SUDO lb clean --purge 2>/dev/null || true

# Mantém o config/ que já existe (listas de pacotes, hooks, arquivos do sistema)
lb config \
  --distribution trixie \
  --architectures amd64 \
  --archive-areas "main contrib non-free non-free-firmware" \
  --apt-recommends false \
  --debian-installer none \
  --binary-images iso-hybrid \
  --bootloaders "grub-efi,syslinux" \
  --iso-application "nx OS" \
  --iso-volume "nxOS" \
  --bootappend-live "boot=live components quiet splash locales=pt_BR.UTF-8 keyboard-layouts=br timezone=America/Sao_Paulo"

$SUDO lb build 2>&1 | tee build.log
echo "Pronto! Procure o arquivo .iso nesta pasta."
