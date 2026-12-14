# Comandos do servidor

Para quem cuida do servidor. Cada tarefa em poucos passos. Detalhes em [hospedar.md](hospedar.md).

## Liberar alguém para entrar (whitelist)

1. Abra a pasta `minezada` do Google Drive.
2. Abra o arquivo `jogadores.txt`.
3. Escreva o nick da pessoa em uma linha nova, no fim. Maiúsculas e minúsculas precisam ser iguais às do jogo.
4. Salve. Com o servidor ligado, espere 1 minuto e peça para a pessoa entrar. Desligado, vale quando ligar.

Exemplo do arquivo:

```
FulanoDaSilva
Ciclana123 op
Beltrano sem-original
```

| Escreva | Quando |
|---|---|
| `Nick` | Caso normal |
| `Nick op` | A pessoa vai ser administradora (vale na próxima vez que o servidor ligar) |
| `Nick sem-original` | A pessoa não comprou o Minecraft e o nick dela já é de outra conta |

Não sabe o nick certo? Peça para a pessoa tentar entrar. A janela do servidor mostra
`Disconnecting Nick (...): You are not white-listed`.

Para tirar alguém: apague a linha do `jogadores.txt` e digite `whitelist remove Nick` na janela do servidor.

### Pelo jogo ou pela janela do servidor

Com o servidor ligado, sem abrir o Drive:

- No jogo, quem é administrador abre o chat e digita `/whitelist add Nick`.
- Ou digite `whitelist add Nick` na janela do servidor.

Em até 30 segundos o nick vai sozinho para o `jogadores.txt`. Funciona direto para quem tem o Minecraft original.
Para quem não tem, use o `jogadores.txt`: por este caminho o nick é gravado em minúsculas.

## Ligar, desligar e reiniciar

| O que fazer | Como |
|---|---|
| Ligar | Windows: `iniciar.bat`. Mac: `iniciar.command` |
| Desligar | Digite `stop` na janela do servidor, ou feche a janela. Espere aparecer `Pronto. Outro host ja pode iniciar.` |
| Desligar de longe | Crie na pasta `minezada` do Drive o arquivo `pedido.txt` com a palavra `desligar` |
| Reiniciar de longe | O mesmo arquivo, com a palavra `reiniciar` |

O servidor também desliga sozinho depois de 30 minutos sem ninguém, salvando tudo. O `pedido.txt` não liga um
servidor que está desligado.

## Passar o servidor para outro computador

Rode no computador que vai **receber**, com o outro ainda ligado:

| Computador | Comando |
|---|---|
| Mac (Terminal, na pasta do projeto) | `./iniciar.command --assumir` |
| Windows (na pasta do projeto) | `iniciar.bat -Assumir` |

Ele pede para o outro desligar, espera o mundo chegar e liga. Quem está jogando cai e volta depois de alguns
minutos. Com `--esperar` ou `-Esperar` ele só fica de prontidão e assume quando você desligar o outro.

## Digitados na janela do servidor

| Comando | Para quê |
|---|---|
| `list` | Ver quem está online |
| `say mensagem` | Avisar todo mundo |
| `stop` | Desligar e guardar o mundo |
| `op Nick` / `deop Nick` | Dar ou tirar administrador, com a pessoa online |
| `whitelist remove Nick` | Tirar alguém (apague também do `jogadores.txt`) |
| `auth setpassword Nick nova nova` | Trocar a senha de quem esqueceu (conta sem original) |
| `auth remove Nick` | Apagar o cadastro de senha |
| `chunky radius 1000` e `chunky start` | Gerar o terreno antes, para travar menos. Use `VAZIO_MINUTOS=0` enquanto isso |
| `spark profiler start`, 1 minuto, `spark profiler stop` | Servidor lento: gera um link mostrando o que pesa |
| `reload` | Aplicar datapacks, receitas, loot, tags e o livro de missões sem reiniciar |
| `biologydictionary config reload` | Aplicar o `config/biologydictionary.yml` sem reiniciar |

Config `.toml` de mod (em `config/` e `world/serverconfig/`) vale ao salvar o arquivo. Mod novo, mod removido e `server.properties` precisam reiniciar.

No Mac e no Linux dá para mandar um comando de outro terminal e ver a resposta: `scripts/servidor.sh "list"` (segundo argumento: segundos de espera, padrão 3).

## Opções

No arquivo `config.env`, na pasta do projeto:

| Linha | O que muda |
|---|---|
| `VAZIO_MINUTOS=30` | Minutos sem ninguém até desligar sozinho. `0` nunca desliga |
| `RAM=6G` | Memória do servidor |

## Se der erro ao ligar

| Mensagem | O que fazer |
|---|---|
| `Servidor ja esta ativo em ...` | Outro computador está hospedando. Desligue lá, ou use o comando de passar o servidor |
| `Pouco espaco em ...` | Libere espaço no disco ou no Drive, ou deixe outra pessoa hospedar |
| `Nenhum mundo na pasta do Drive ...` | Espere o Drive terminar de sincronizar e tente de novo |
| `O mundo nao chegou a tempo ...` | Veja se o outro computador desligou e se os dois Drives estão sincronizando |
