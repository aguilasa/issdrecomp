**Baixe o `iss-deluxe-recomp.zip` abaixo**, extraia e abra o instalador: `Install.bat` no
Windows, `Install.command` no Mac e `bash install.sh` no Linux. Não precisa de Git, Python
nem de instalar nada: as ferramentas de compilação são baixadas sozinhas. O passo a passo
está no [README](https://github.com/issdrecomp/issdrecomp#readme).

**Download `iss-deluxe-recomp.zip` below**, extract it and open the installer: `Install.bat`
on Windows, `Install.command` on macOS and `bash install.sh` on Linux. No Git, Python or
anything else to install: the build tools are downloaded automatically.

**Descarga `iss-deluxe-recomp.zip` abajo**, extráelo y abre el instalador: `Install.bat` en
Windows, `Install.command` en macOS y `bash install.sh` en Linux. No necesitas Git, Python
ni instalar nada: las herramientas de compilación se descargan solas.

> ⚠️ O jogo não vem junto: é preciso o seu próprio *International Superstar Soccer Deluxe*
> (versão europeia, SLES-00511). / The game is not included: you need your own copy (European
> version, SLES-00511). / El juego no está incluido: necesitas tu propia copia (versión
> europea, SLES-00511).

## O que mudou na v0.1.3

Instalação bem mais simples: **basta ter o jogo, escolher o arquivo ou a pasta e clicar em
Instalar.**

- **Nada para instalar antes.** cmake, compilador (clang) e Python vêm num pacote de
  ferramentas que o instalador baixa na primeira vez (uns 200 MB no Windows, 830 MB no
  Linux, 100 MB no Mac). Fim dos erros de Python ausente ou antigo, Python da Microsoft
  Store, PATH e winget.
- **Windows:** a janela tem os botões **Escolher arquivo...** e **Escolher pasta...**. Se
  a pasta atrapalhar a instalação (caminho longo, OneDrive, colchetes `[ ]`, instalador
  aberto de dentro do `.zip`, sem permissão de gravação ou protegida pelo *Acesso controlado
  a pastas*), o instalador oferece copiar tudo para `C:\Jogos\iss-deluxe` e continuar de
  lá. Erros inesperados aparecem numa mensagem, em vez de "nada acontecer" ao abrir o
  `Install.bat`.
- **Linux:** não pede mais senha nem instala pacotes no sistema. Funciona também em
  Ubuntu 22.04, Mint, Steam Deck e outros sistemas sem Python 3.11 ou SDL3. As ferramentas
  ficam em `iss-deluxe/.ferramentas` e um download interrompido continua de onde parou.
- **Mac** (ainda não testado num Mac real; conte para nós se funcionou): não precisa mais do Homebrew. Abra o `Install.command` com clique duplo; se
  faltar o compilador da Apple, a janela de instalação dela abre e o jogo continua sozinho
  depois.
- Correções: saída do Python em UTF-8 no Windows (acentos não quebram mais a instalação),
  variáveis de outro Python instalado não interferem, `ModKit.bat` usa o Python das
  ferramentas, e o espaço livre é conferido no disco certo.

**Já instalou uma versão anterior?** Extraia o pacote novo por cima da mesma pasta e abra o
instalador de novo: ele reaproveita o que já foi feito.

## What's new in v0.1.3

Much simpler installation: **you only need the game; choose the file or folder and click
Install.** Build tools (cmake, clang, Python) are downloaded automatically; nothing has to
be installed first (no Python, Git, winget, Homebrew or Linux packages, and no password on
Linux). On Windows the installer detects problem folders (long path, OneDrive, `[ ]`,
opened from inside the `.zip`, Controlled folder access) and offers to move to
`C:\Jogos\iss-deluxe`. macOS gets a double-clickable `Install.command` (not yet tested on a real Mac).

## Novedades de la v0.1.3

Instalación mucho más simple: **solo necesitas el juego; elige el archivo o la carpeta y
haz clic en Instalar.** Las herramientas de compilación (cmake, clang, Python) se descargan
solas; no hay que instalar nada antes (ni Python, Git, winget, Homebrew ni paquetes de
Linux, y sin contraseña en Linux). En Windows el instalador detecta carpetas problemáticas
y ofrece moverlo a `C:\Jogos\iss-deluxe`. En macOS hay un `Install.command` para abrir con
doble clic (todavía sin probar en un Mac real).
