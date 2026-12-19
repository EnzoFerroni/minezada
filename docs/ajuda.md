# Ajuda

O que não coube no [README](../README.md).

## Teclas

| Tecla | O que faz |
|---|---|
| **M** | Mapa grande, com a posição dos amigos |
| **B** | Abre a mochila |
| **C** | Aproxima a visão |
| **Botão do meio do mouse** | Marca um lugar para os amigos verem |
| **Tecla ao lado do 1** (segurar) | Quebra o veio de minério inteiro |

Todas as teclas ficam em **Opções** > **Controles**.

Não sabe fabricar um item? Passe o mouse nele e aperte **R**. O **livro de missões** fica em um botão do inventário (tecla **E**).

## O jogo fecha sozinho

- Na janela que abrir, clique em **Enviar todos os logs e copiar uma mensagem para suporte** e mande para o host.
- **Fecha sempre no Windows:** desligue a sobreposição do Discord, gravadores de tela e programas de luz RGB. Atualize o driver da placa de vídeo.
- **PC de 8 GB fechando por falta de memória:** em **Configurações avançadas do sistema** > **Desempenho** > **Memória virtual**, marque **Gerenciar automaticamente**.

## Do que o computador precisa

<!-- requisitos:inicio -->
| | Quanto |
|---|---|
| Download dos mods, pacotes de recursos e shaders | 893 MB (366 arquivos) |
| Espaço no disco depois de instalado | cerca de 3 GB (com Minecraft, Java e o Prism; medido em 28/11/2026) |
| RAM do computador | 8 GB no mínimo (apertado), 16 GB recomendado. Detalhes e testes em [requisitos.md](requisitos.md) |
| RAM que o jogo usa | 3 GB em computador com menos de 12 GB, 4 GB de 12 a 15 GB, 6 GB com 16 GB ou mais |
| Download do servidor (para quem hospeda) | 869 MB de mods |
<!-- requisitos:fim -->

## Desinstalar

Remove a Minezada, o atalho e o launcher. Pergunta antes de apagar.

Windows:

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/desinstalar.ps1 | iex
```

Mac (ou Linux):

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/desinstalar.sh | bash
```

## Usar outro launcher

Cada [versão](https://github.com/EnzoFerroni/minezada/releases/latest) traz um arquivo `.mrpack` para importar no Modrinth App ou ATLauncher. Por ele o pack não se atualiza sozinho. No Mac, deixe o Distant Horizons desligado.

## Dados enviados

Ao abrir, o jogo envia ao dono do servidor as peças do computador (processador, memória, vídeo, espaço livre, sistema, tela), o perfil de gráfico, a memória do jogo, a versão do pack e se a última partida travou, com um número aleatório e sem nick, nome ou pastas. Para desligar, crie um arquivo vazio chamado `sem-envio.txt` na pasta `.minecraft` da instância.

## Licenças

Código e documentação sob a [licença MIT](../LICENSE). Os mods não ficam neste repositório: o jogo baixa cada um do Modrinth ou do CurseForge (só os que o autor libera), com a licença de cada autor. O zip do Prism traz o [packwiz-installer](https://github.com/packwiz/packwiz-installer) (MIT).
