<p align="center">
  <img src="docs/banner.svg" alt="Minezada" width="720">
</p>

<p align="center">
  <a href="https://github.com/EnzoFerroni/minezada/blob/status/status.json"><img src="https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FEnzoFerroni%2Fminezada%2Fstatus%2Fstatus.json&cacheSeconds=60&style=for-the-badge" alt="Servidor"></a>
  <a href="https://enzoferroni.github.io/minezada/"><img src="https://img.shields.io/badge/p%C3%A1gina-mapa%20e%20placar-5d9b3a?style=for-the-badge" alt="Página"></a>
  <a href="https://enzoferroni.github.io/minezada/#mods"><img src="https://img.shields.io/badge/mods-ver%20a%20lista-79553a?style=for-the-badge" alt="Mods"></a>
</p>

<p align="center">
  Minecraft com cerca de 400 mods, em português, pronto para jogar com os amigos.<br>
  Um comando instala tudo. Selo verde: o servidor está ligado agora.
</p>

<p align="center">
  <a href="#como-jogar">Como jogar</a> · <a href="#o-que-tem-no-jogo">O que tem no jogo</a> · <a href="#primeiros-minutos">Primeiros minutos</a> · <a href="#deu-problema">Deu problema?</a>
</p>

## Como jogar

Faça uma vez só. Leva alguns minutos.

**1. Abra o programa de comandos.**
- **Windows:** aperte a tecla do Windows, digite `PowerShell` e aperte Enter.
- **Mac:** aperte `Cmd + Espaço`, digite `Terminal` e aperte Enter.

**2. Copie o comando do seu computador, cole na janela e aperte Enter.**
Para copiar, clique no botão que aparece no canto direito do comando.

Windows:

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/jogar.ps1 | iex
```

Mac (ou Linux):

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/jogar.sh | bash
```

**3. Responda as perguntas.**
- Tem Minecraft original? Responda a verdade.
- Criar o atalho? **Responda sim.** O atalho atualiza o jogo sozinho toda vez que você abre.

**4. Entre na sua conta quando o jogo abrir.**
- Com original: entre com a conta Microsoft.
- Sem original: escolha um nick, o mesmo que você mandou no grupo.

**5. Jogue.** No menu, clique em **Multijogador** e depois em **Minezada**.

## Da próxima vez

Abra pelo atalho **Minezada** na Área de Trabalho (no Mac, na Mesa). Não precisa rodar o comando de novo.

## O que tem no jogo

| | |
|---|---|
| **Livro de missões** | Ensina o jogo e cada mod, do zero ao avançado, com prêmios |
| **Máquinas** | Engrenagens, esteiras e trens do Create; energia e minério multiplicado do Mekanism |
| **Novos mundos** | Aether, Twilight Forest, Undergarden e planetas com foguete |
| **Animais** | Dragões para montar, hamsters, gorilas e centenas de outros |
| **Cozinha e fazenda** | Mais de 500 comidas. Cada comida nova conta para ganhar corações extras |
| **Casa bonita** | Móveis, telhados, janelas e luzes para construir |

Veja a [lista completa, com foto de cada mod](https://enzoferroni.github.io/minezada/#mods).

## Primeiros minutos

1. Aperte **E** para abrir o inventário e clique no botão do **livro de missões**. Comece pelo primeiro capítulo.
2. Não sabe fabricar um item? Passe o mouse nele e aperte **R**.
3. Guarde estas teclas:

| Tecla | O que faz |
|---|---|
| **M** | Mapa grande, com a posição dos amigos |
| **B** | Abre a mochila |
| **C** | Aproxima a visão |
| **Botão do meio do mouse** | Marca um lugar para os amigos verem |
| **Tecla ao lado do 1** (segurar) | Quebra o veio de minério inteiro |

Todas as teclas ficam em **Opções** > **Controles**.

## Página do servidor

Mapa do mundo, ranking com medalhas, progresso no livro e coleções de cada jogador: **[enzoferroni.github.io/minezada](https://enzoferroni.github.io/minezada/)**

<p align="center">
  <a href="https://enzoferroni.github.io/minezada/"><img src="docs/imagens/pagina.png" alt="Página com o quadro de medalhas e o ranking (nomes de exemplo)" width="640"></a>
</p>

Ao abrir, o jogo envia ao dono do servidor as peças do computador (processador, memória, vídeo, espaço livre, sistema, tela), o perfil de gráfico, a memória do jogo, a versão do pack e se a última partida travou, com um número aleatório e sem nick, nome ou pastas. Para desligar, crie um arquivo vazio chamado `sem-envio.txt` na pasta `.minecraft` da instância.

## Deu problema?

| O que aconteceu | O que fazer |
|---|---|
| Erro na instalação | Rode o comando de novo. Ele conserta e não apaga nada. |
| "You are not white-listed" | Mande o seu nick exato (com maiúsculas) no grupo. |
| Pede senha (sem original) | Na primeira vez digite `/register suasenha suasenha`. Depois, `/login suasenha`. |
| Jogo lento | **Opções** > **Perfis** > **1 - Minimo**. |
| O jogo fechou sozinho | Na janela que abrir, clique em **Enviar todos os logs e copiar uma mensagem para suporte** e cole no grupo. |
| Fecha sempre no Windows | Desligue a sobreposição do Discord, gravadores de tela e programas de luz RGB. Atualize o driver da placa de vídeo. |
| Outro problema | Rode o comando abaixo e mande no grupo o que ele mostrar. |

Windows:

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/logs.ps1 | iex
```

Mac (ou Linux):

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/logs.sh | bash
```

<details>
<summary><b>Do que o computador precisa</b></summary>

<!-- requisitos:inicio -->
| | Quanto |
|---|---|
| Download dos mods, pacotes de recursos e shaders | 893 MB (366 arquivos) |
| Espaço no disco depois de instalado | cerca de 3 GB (com Minecraft, Java e o Prism; medido em 28/11/2026) |
| RAM do computador | 8 GB no mínimo (apertado), 16 GB recomendado. Detalhes e testes em [docs/requisitos.md](docs/requisitos.md) |
| RAM que o jogo usa | 3 GB em computador com menos de 12 GB, 4 GB de 12 a 15 GB, 6 GB com 16 GB ou mais |
| Download do servidor (para quem hospeda) | 869 MB de mods |
<!-- requisitos:fim -->

PC de 8 GB fechando por falta de memória: em **Configurações avançadas do sistema** > **Desempenho** > **Memória virtual**, marque **Gerenciar automaticamente**.

</details>

<details>
<summary><b>Desinstalar</b></summary>

Remove a Minezada, o atalho e o launcher. Pergunta antes de apagar.

Windows:

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/desinstalar.ps1 | iex
```

Mac (ou Linux):

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/desinstalar.sh | bash
```

</details>

<details>
<summary><b>Usar outro launcher</b></summary>

Cada [versão](https://github.com/EnzoFerroni/minezada/releases/latest) traz um arquivo `.mrpack` para importar no Modrinth App ou ATLauncher. Por ele o pack não se atualiza sozinho. No Mac, deixe o Distant Horizons desligado.

</details>

---

<sub>[Mods](docs/mods.md) · [Hospedar o servidor](docs/hospedar.md) · [Comandos e whitelist](docs/comandos.md) · [Ideias e problemas](https://github.com/EnzoFerroni/minezada/issues/new/choose) · [Mapa do projeto](docs/README.md) · [Como mexer no projeto](.github/CONTRIBUTING.md) · [Versões](https://github.com/EnzoFerroni/minezada/releases) · [Decisões](docs/decisoes.md)</sub>

<sub>Código e documentação sob a [licença MIT](LICENSE). Os mods não ficam neste repositório: o jogo baixa cada um do Modrinth ou do CurseForge (só os que o autor libera), com a licença de cada autor. O zip do Prism traz o [packwiz-installer](https://github.com/packwiz/packwiz-installer) (MIT).</sub>
