# nx OS

Distro Linux leve (base Debian 13 + XFCE) com visual simples estilo Android, dock inferior,
atalhos iguais aos do Windows e uma central própria de configurações.

## Como gerar a ISO
1. Use uma máquina Debian/Ubuntu (pode ser uma VM) com internet e ~15 GB livres.
2. `./build.sh`  (demora de 20 a 60 minutos)
3. A ISO `.iso` aparece nesta pasta. Teste primeiro no VirtualBox/QEMU, depois grave num pendrive (Ventoy, Rufus ou balenaEtcher).

## O que tem
- Configurações do nx OS (`nxos-settings`, atalho Super+I): Wi-Fi, Som, Data e hora,
  Personalização (modo escuro, cor de destaque, cantos, ícones, fonte, papel de parede, dock, efeitos),
  Desempenho (perfil de energia, zram, swappiness, earlyoom, Modo Jogo, programas de inicialização).
- Atalhos: Super+E arquivos, Super+D área de trabalho, Super+L bloquear, Super+R executar,
  Super+setas encaixar janelas, Alt+Tab, Alt+F4, Ctrl+Shift+Esc gerenciador de tarefas, Print captura.
- Apps: Firefox, LibreOffice, Steam, mpv. Idioma e teclado pt-BR, fuso de São Paulo.

## Estrutura
- `build.sh` configura e gera a ISO (live-build)
- `config/package-lists/` pacotes instalados
- `config/hooks/` passos extras (Steam, serviços)
- `config/includes.chroot/` arquivos copiados para dentro do sistema (app de configurações, atalhos, tema)

## Gerar a ISO sem PC Linux (GitHub Actions)
1. Crie um repositório no GitHub e envie o conteúdo desta pasta (inclusive `.github/`).
2. Aba **Actions** > **Gerar ISO do nx OS** > **Run workflow**.
3. Quando terminar (30 a 60 min), baixe a ISO em **Artifacts** > `nxos-iso`.
