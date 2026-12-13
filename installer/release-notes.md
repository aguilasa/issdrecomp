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

## O que mudou na v0.1.4

- **Compilação cerca de 2 vezes mais rápida.** A etapa [5/7] desligou um passo de otimização
  do compilador que, sozinho, tomava 3/4 do tempo nas funções enormes do código traduzido.
  Num PC de 16 threads ela caiu de 21 para 11 minutos. O jogo ficou cerca de 1,5% mais
  lento num teste sem tela, o que não aparece na prática: sobra bastante tempo em cada
  quadro.
- **Linux: partes do jogo carregadas do disco voltam a rodar como código nativo.** Numa pasta
  com espaço no nome (como `ISSD Recomp`), a instalação deixava de montar a ferramenta que
  compila essas partes, e elas rodavam o tempo todo num interpretador mais lento. Agora
  funciona com qualquer nome de pasta.
- **Linux: o compilador reserva (tcc) voltou a funcionar.** Ele só é usado quando o sistema
  não tem nenhum compilador. O que ele gerava era recusado pelo glibc 2.41 e mais novos.
- **Linux: a compilação não falha mais ao trocar de ferramentas.** Quem tinha instalado com
  as ferramentas do sistema e depois instalou com o pacote portátil via `SDL3/SDL.h file not
  found`.

**Já instalou uma versão anterior?** Extraia o pacote novo por cima da mesma pasta e abra o
instalador de novo. Desta vez o jogo é compilado inteiro de novo, uma única vez, porque as
opções de compilação mudaram.

## What's new in v0.1.4

- **Compiling is about twice as fast.** Step [5/7] turns off one compiler optimisation that
  alone took 3/4 of the time on the huge functions of the translated code: 21 → 11 minutes
  on a 16-thread PC. The game is about 1.5% slower in a headless test, which is not
  noticeable since each frame has plenty of time to spare.
- **Linux: game code loaded from the disc runs natively again.** In a folder with a space
  in its name, the installer failed to set up the tool that compiles that code, so it always
  ran in a slower interpreter. Any folder name works now.
- **Linux:** the fallback compiler (tcc) works again with glibc 2.41+, and switching between
  system and portable build tools no longer breaks the build (`SDL3/SDL.h file not found`).

Updating from an older version recompiles the whole game once, because the build options
changed.

## Novedades de la v0.1.4

- **Compilación unas 2 veces más rápida.** El paso [5/7] desactiva una optimización del
  compilador que por sí sola tomaba 3/4 del tiempo en las funciones enormes del código
  traducido: de 21 a 11 minutos en un PC de 16 hilos. El juego es un 1,5% más lento en una
  prueba sin pantalla, algo que no se nota.
- **Linux: el código del juego cargado desde el disco vuelve a ejecutarse de forma nativa.**
  En una carpeta con un espacio en el nombre, el instalador no preparaba la herramienta que
  compila ese código y se ejecutaba siempre en un intérprete más lento. Ahora funciona con
  cualquier nombre de carpeta.
- **Linux:** el compilador de reserva (tcc) vuelve a funcionar con glibc 2.41+, y cambiar
  entre las herramientas del sistema y las portátiles ya no rompe la compilación.

Al actualizar desde una versión anterior, el juego se compila entero una vez, porque
cambiaron las opciones de compilación.
