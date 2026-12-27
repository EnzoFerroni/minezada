# Bot do Discord

Liga e fecha o servidor pelo Discord. Roda em um Cloudflare Worker gratis (`bot/`), em `bot.minezada.dpdns.org`.

## Comandos

| Comando | Quem | O que faz |
|---|---|---|
| `/ligar` | lista do bot | Mac na tomada: abre sempre nele. Se o dono estiver usando o Mac, pergunta no privado dele (Abrir no Mac agora, Mandar para o PC) e, sem resposta em 2 min, abre no Mac. Sem Mac e com o PC desligado: liga a tomada (o PC liga e abre o servidor). PC ligado: avisa o dono no privado (Abrir no PC agora, Abrir no Mac, Recusar) e, sem resposta em 2 min, abre no PC. |
| `/desligar` | lista do bot | Fecha o servidor salvando o mundo, so com ninguem jogando (o host confere de novo antes). O dono pode fechar com gente, depois de confirmar em um botao. Nao desliga o PC. |
| `/estado` | lista do bot | Servidor, PC, quantos jogando e bloqueio. |
| `/permissoes` | lista do bot | Quem pode usar o bot e o que cada um pode. |
| `/bloquear`, `/liberar` | dono | Impede ou libera o `/ligar`. |
| `/computadores` | dono | Peças dos computadores que abriram o jogo, do que tem menos memória para o que tem mais. Só o dono vê a resposta. |
| `/adicionar`, `/remover` | dono | Poe ou tira alguem da lista do bot (escolhe a pessoa no Discord). |

Quem tenta entrar sem estar liberado aparece no privado do dono, com o nick, se existe conta original com ele e os botoes Aprovar, Aprovar sem original e Recusar. Aprovado entra em uns 2 minutos; recusado nao pergunta de novo por 30 dias.

Cada pessoa espera 2 minutos entre um comando e outro. O bot nunca corta a tomada com o PC ligado (acima de 20 W). Com o PC desligado e a tomada ligada, ele corta por 15 s e religa; se o PC nao buscar o pedido em 3 min, o agendamento de 5 min repete o corte e avisa o dono. Quem diz se o PC esta ligado e o consumo da tomada, nao o ultimo sinal dele. Servidor ainda fechado 10 min depois do pedido: o bot tenta mais uma vez e, se nao abrir, avisa no canal e no privado do dono. Uns 10 a 20 min depois de o PC desligar, o bot desliga a tomada sozinho; para ligar pelo botao do gabinete, ligue antes a tomada no app.

O canal so recebe avisos curtos (abrindo, aberto, fechado, caiu), com a opcao do Discord de nao notificar ninguem. Enquanto o servidor abre, o bot edita uma mensagem so, com barra, porcentagem, a etapa e o motivo da demora. Quem pediu, em qual computador abre, perguntas e erros vao so no privado do dono.

## Como funciona

- O Worker confere a assinatura do Discord em cada comando, so aceita IDs da lista e do dono e so responde no canal `CANAL`.
- O host roda `scripts/bot.ps1` (tarefa "Minezada bot" ao entrar no Windows). A cada 30 s ele pergunta ao Worker se ha pedido: `ligar` cancela um desligamento do Windows ja marcado e abre `iniciar.ps1 -Auto`; `desligar` grava `pedido.txt` no Drive.
- Com o servidor aberto, o host tambem manda os nicks recusados pela whitelist (ate 5, lidos do `latest.log`) que nao estao no `jogadores.txt`. O Worker guarda no KV `fora` a quem ja perguntou (ate 20 perguntas abertas) e devolve os aprovados uma vez, pelo KV `liberar`. O host grava a linha no `jogadores.txt`, e o iniciar libera em ate 30 s. Nick que ja esta na lista nao muda, entao ninguem herda admin pelo botao.
- Se o PC caiu com o servidor aberto (a trava do Drive ainda e dele), o `bot.ps1` reabre o servidor 3 min depois do login, so se o tunel mostrar que nao ha outro aberto. Se o Google Drive estiver fechado, o bot abre ele antes.
- Troca de host: fechou com gente jogando, o dono recebe no privado um botao para abrir em outra maquina. So aparece quem tem `ASSUMIR=1` no `config.env` e memoria livre para o servidor mais 2 GB. O host escolhido abre com `--esperar` / `-Esperar`, que espera o mundo chegar. Fechar pelo bot com gente jogando nao pergunta.
- Queda: um agendamento do Worker confere a cada 5 min. Sem sinal do host por 5 a 10 min e com o tunel fechado, ele avisa no canal e faz a mesma pergunta. O host escolhido confere o tunel de novo e abre com `--resgatar` / `-Resgatar`, so se a copia mais nova do mundo baixar inteira.
- No Mac, `scripts/bot.sh` roda por um LaunchAgent (`org.minezada.bot`). Ele abre um app pequeno feito com `osacompile`, porque o macOS nao deixa um processo do launchd ler a pasta do Google Drive.
- Mac primeiro: o `bot.sh` manda `casa` (0 = bateria, 1 = tomada e em uso, 2 = tomada e tampa fechada ou 5 min sem teclado nem mouse). Se o Mac nao buscar o pedido em 2 min, o agendamento de 5 min passa para o PC e avisa o dono no privado.
- `scripts/mac-acordado.sh` (uma vez, com `sudo`) deixa o Mac acordado com a tampa fechada, so na tomada. Na bateria ele volta a dormir. `--remover` desfaz. Mac desligado ou reiniciado espera alguem digitar a senha: deixar ligado.
- Sem noticia do host em 10 min, o `/estado` e o `/ligar` conferem pelo tunel se o servidor esta aberto.
- `POST /computador` recebe as pecas do `minezada.ps1` e do `minezada.sh`. Nao tem senha (o script e publico), entao o Worker so aceita ate 2048 bytes com os campos exatos de `PECAS`, 40 computadores e uma gravacao a cada 3 h por computador. Guarda no KV por 90 dias, em `computador:<numero aleatorio>`, sem IP.
- O jogo so envia quando algo mudou ou depois de 30 dias. Desliga com `sem-envio.txt` na pasta `.minecraft`. `MINEZADA_BOT` troca o endereco nos testes.
- O PC so liga sozinho pela tomada inteligente com "Restore on AC Power Loss" em Power On na BIOS e login automatico do Windows.
- Desligar o PC depois fica com a tarefa de desligar por ociosidade do host.

## Segredos

Ficam so em `segredos/` no Drive e nos segredos do Worker, nunca no repo:
- `discord.txt`: `APPLICATION_ID`, `PUBLIC_KEY`, `BOT_TOKEN`, `DONO`, `AMIGOS` (lista inicial; depois a lista fica no KV e muda por `/adicionar` e `/remover`), `CANAL`.
- `tuya.txt`: `ACCESS_ID`, `ACCESS_SECRET`, `DEVICE_ID` (projeto da Tuya no data center Western America).
- `bot-host.txt`: `URL` e `HOST_TOKEN` (aleatorio, so o host usa). O `bot.ps1` guarda uma copia em `server/.bot-host`, criptografada para o usuario do Windows, para funcionar com o Drive fechado. Trocou o token: abrir o Drive no PC uma vez.

Mudou o codigo: `npx wrangler deploy` dentro de `bot/`. Comando novo tambem precisa ser registrado uma vez na API do Discord (`POST /applications/APPLICATION_ID/commands`, com `name`, `description` e `type: 1`).

A contagem de jogadores vem da resposta do `list` que o iniciar manda a cada 2 min; resposta com mais de 200 s nao vale (com `VAZIO_MINUTOS=0` o `/desligar` de amigos fica recusado).
