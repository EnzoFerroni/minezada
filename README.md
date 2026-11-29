<p align="center">
  <img src="docs/banner.svg" alt="Minezada" width="720">
</p>

<p align="center">
  <a href="https://github.com/EnzoFerroni/minezada/blob/status/status.json"><img src="https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FEnzoFerroni%2Fminezada%2Fstatus%2Fstatus.json&cacheSeconds=60&style=for-the-badge" alt="Servidor"></a>
  <a href="https://enzoferroni.github.io/minezada/"><img src="https://img.shields.io/badge/p%C3%A1gina-mapa%20e%20placar-5d9b3a?style=for-the-badge" alt="Página"></a>
  <a href="https://enzoferroni.github.io/minezada/mods.html"><img src="https://img.shields.io/badge/mods-ver%20a%20lista-79553a?style=for-the-badge" alt="Mods"></a>
</p>

<p align="center">
  O selo verde diz se o servidor está ligado agora. A <a href="https://enzoferroni.github.io/minezada/">página</a> mostra o mapa, quem está online e as conquistas.
</p>

## Como jogar em 3 passos

| | O que fazer |
|:-:|---|
| **1** | **Abra o programa de comandos do seu computador.** No **Windows**, aperte a tecla do Windows, digite `PowerShell` e abra. No **Mac**, aperte `Cmd + Espaço`, digite `Terminal` e abra. |
| **2** | **Copie o comando do seu sistema** (logo abaixo), cole na janela que abriu e aperte **Enter**. Ele instala tudo sozinho. |
| **3** | **Responda as perguntas** que aparecerem: se tem Minecraft original e se quer o atalho. **Diga sim ao atalho**: ele é o jeito recomendado de abrir o jogo, porque atualiza mods, missões e configurações sozinho toda vez que você abre. O jogo abre no fim. |

**Windows** (no PowerShell):

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/jogar.ps1 | iex
```

**Mac** ou **Linux** (no Terminal; no Linux ainda não foi testado em um computador de verdade):

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/jogar.sh | bash
```

> Dica: para copiar, passe o mouse sobre o comando e clique no botão de copiar que aparece no canto direito.

Na primeira vez, o jogo pede a sua conta. **Tem Minecraft original?** Entre com a conta Microsoft. **Não tem?** Escolha um nick (o mesmo que você mandou no grupo). Depois espere os mods baixarem; da primeira vez demora alguns minutos.

## Do que precisa

<!-- requisitos:inicio -->
| | Quanto |
|---|---|
| Download dos mods, pacotes de recursos e shaders | 910 MB (277 arquivos) |
| Espaço no disco depois de instalado | cerca de 3 GB (com Minecraft, Java e o Prism; medido em 28/11/2026) |
| RAM do computador | 8 GB no mínimo (apertado), 16 GB recomendado. Detalhes e testes em [docs/requisitos.md](docs/requisitos.md) |
| RAM que o jogo usa | 3 GB em computador com menos de 12 GB, 4 GB de 12 a 15 GB, 6 GB com 16 GB ou mais |
| Download do servidor (para quem hospeda) | 782 MB de mods |
<!-- requisitos:fim -->

## Depois de instalado

1. Abra sempre pelo atalho **Minezada** na Área de Trabalho (no Mac, na Mesa). Ele atualiza tudo sozinho a cada abertura, então você nunca precisa rodar o comando de novo. Sem o atalho, rode o comando do passo 2 sempre que quiser atualizar.
2. No menu do jogo, clique em **Multijogador** e entre em **Minezada**.
3. Perdido? Abra o **livro de missões** pelo botão no inventário: ele ensina o pack passo a passo.

## Deu problema?

| O que aconteceu | O que fazer |
|---|---|
| Qualquer erro na instalação | Rode o comando de novo. Ele conserta e não apaga nada. |
| "You are not white-listed" | Mande o seu nick exato (com as maiúsculas) no grupo. |
| Pede senha (só quem não tem original) | Na primeira vez escolha uma senha e digite `/register senha senha`. Nas próximas, `/login senha`. |
| Jogo lento | **Opções** > **Perfis** > **1 - Minimo**. Os perfis vão de 1 (mais leve) a 7 (mais bonito). |
| O jogo fechou sozinho | Abre uma janela. Clique em **Enviar todos os logs e copiar uma mensagem para suporte** e cole a mensagem no grupo. |
| Fecha sempre no PC (erro `-1073741819`) | Feche programas que desenham por cima do jogo: sobreposição do Discord, RivaTuner/MSI Afterburner antigo, gravadores de tela e programas de luz RGB. |
| Erro de OpenGL ou "Pixel format not accelerated" | Atualize o driver da placa de vídeo pelo site da NVIDIA, AMD ou Intel. |
| Fecha por falta de memória (PC de 8 GB) | Em **Configurações avançadas do sistema** > **Desempenho** > **Memória virtual**, marque **Gerenciar automaticamente**. |
| Não conecta ou a janela não abriu | Rode o comando de enviar os registros (abaixo) e mande no grupo o que ele mostrar. |

<details>
<summary><b>Comando de enviar os registros do jogo</b></summary>

Ele manda os registros do jogo para o site [mclo.gs](https://mclo.gs) e copia os links. Vai só o seu nick, nada pessoal.

**Windows** (no PowerShell):

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/logs.ps1 | iex
```

**Mac** ou **Linux** (no Terminal):

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/logs.sh | bash
```

</details>

<details>
<summary><b>Desinstalar</b></summary>

Remove a Minezada, o atalho e o launcher (o Prism só sai se não tiver outras instâncias). Pergunta antes de apagar.

**Windows** (no PowerShell):

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/desinstalar.ps1 | iex
```

**Mac** ou **Linux** (no Terminal):

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/desinstalar.sh | bash
```

</details>

<details>
<summary><b>Usar outro launcher (Modrinth App, ATLauncher)</b></summary>

Cada [versão](https://github.com/EnzoFerroni/minezada/releases/latest) traz o arquivo `.mrpack` para importar. Por ele o pack não se atualiza sozinho. O Distant Horizons é opcional: no Mac, deixe desligado.

</details>

## Quer ajudar?

- **Ideia, mod ou problema?** Abra uma [issue](https://github.com/EnzoFerroni/minezada/issues/new/choose) (é como um recado público para o projeto).
- **Quer mexer no pack ou no código?** O [guia](.github/CONTRIBUTING.md) explica como montar e testar.
- **Vai hospedar o servidor?** Veja [Hospedar](docs/hospedar.md).

<sub>[Mods](docs/mods.md) · [Hospedar](docs/hospedar.md) · [Tarefas](https://github.com/users/EnzoFerroni/projects/3) · [Versões](https://github.com/EnzoFerroni/minezada/releases) · [Decisões](docs/decisoes.md) · [Como mexer](.github/CONTRIBUTING.md)</sub>

<sub>Código e documentação sob a [licença MIT](LICENSE). Os mods não ficam neste repositório: o jogo baixa cada um do Modrinth ou do CurseForge (só os que o autor libera), com a licença de cada autor. O zip do Prism traz o [packwiz-installer](https://github.com/packwiz/packwiz-installer) (MIT).</sub>
