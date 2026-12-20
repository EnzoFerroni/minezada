# Mapa do projeto

Onde fica cada coisa, para quem acabou de clonar o repositório. Regras de commit, testes e checklist: [Como mexer no projeto](../.github/CONTRIBUTING.md).

## Pastas

```text
minezada/
├── jogar, logs, desinstalar    scripts do jogador (.ps1 no Windows, .sh no Mac e Linux)
├── hospedar, iniciar           scripts de quem hospeda o servidor
├── modpack/
│   ├── mods.txt                lista de mods: é aqui que se adiciona ou tira um mod
│   ├── arquivos/               configs, traduções e pacotes que vão para o jogo
│   ├── pack/                   gerado: o que o jogo e o servidor baixam
│   └── minezada-prism.zip      gerado: instância pronta para o Prism Launcher
├── esquemas/                   nossos esquemas, desenhados em texto
├── server-config/              configs do servidor, copiadas a cada início
├── scripts/
│   ├── livro/                  textos do livro de missões, um arquivo por capítulo
│   └── testes/                 testes dos scripts
├── bot/                        bot do Discord (Cloudflare Worker)
├── site/                       página com mapa e placar
├── sword/                      programas que leem o mundo para a página
├── docs/                       esta pasta
└── .github/                    Actions, modelos de issue e guia de contribuição
```

Os scripts da raiz não podem mudar de lugar nem de nome: o atalho de cada jogador baixa o `jogar` de lá a cada abertura.

## Quero mudar...

| O quê | Edite | Depois rode |
|---|---|---|
| Um mod | `modpack/mods.txt` | `scripts/montar-pack.ps1` |
| Config ou tradução do jogo | `modpack/arquivos/` | `scripts/montar-pack.ps1` |
| Perfil de gráfico | `scripts/perfis.ps1` | `scripts/perfis.ps1` e `scripts/montar-pack.ps1` |
| Missão do livro | `scripts/livro/` ([guia de estilo](livro-estilo.md)) | `scripts/missoes.ps1` e `scripts/montar-pack.ps1` |
| Esquema pronto | `esquemas/` ([formato](esquemas.md#por-encomenda-desenho-em-texto)) | `java scripts/Esquema.java` e `scripts/montar-pack.ps1` |
| Config do servidor | `server-config/` | nada: vale no próximo início |
| Página | `site/` e [`sword/`](../sword/README.md) | nada: a Action publica |
| Bot do Discord | `bot/` ([como funciona](bot.md)) | ver o guia do bot |

## Não edite à mão

Estes arquivos são gerados e a próxima montagem apaga a mudança: `modpack/pack/`, `modpack/minezada-prism.zip`, `server-config/config/ftbquests/quests/`, `docs/mods.md`, `docs/missoes.md`, `site/mods.json` e a tabela "Do que o computador precisa" de `docs/ajuda.md`.

## Documentos

| Para quem | Documento |
|---|---|
| Quem joga | [README](../README.md), [ajuda](ajuda.md), [lista de mods](mods.md), [requisitos do computador](requisitos.md), [esquemas para construir](esquemas.md) |
| Quem hospeda | [Hospedar o servidor](hospedar.md), [comandos e whitelist](comandos.md), [bot do Discord](bot.md) |
| Quem mexe no projeto | [Como mexer no projeto](../.github/CONTRIBUTING.md), [decisões](decisoes.md), [estilo do livro](livro-estilo.md), [cobertura do livro](missoes.md) |
| Dono | [Manutenção](manutencao.md), [limites dos serviços](limites.md) |
