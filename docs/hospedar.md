# Hospedar o servidor

**Windows** (PowerShell)

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/hospedar.ps1 | iex
```

**Mac** ou **Linux** (Terminal; no Linux ainda não testado em uma máquina de verdade, e o Google Drive não tem app:
use uma pasta sincronizada sua em `SYNC_DIR` no `config.env`, ou o mundo fica só nessa máquina)

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/hospedar.sh | bash
```

Ele instala o Git (Windows) ou as ferramentas de linha de comando da Apple (Mac), baixa o repo em
`Minezada-servidor` na pasta do usuário, cria o atalho **Hospedar Minezada** na Área de Trabalho e
sobe o servidor. Das próximas vezes, clique no atalho (ou em `iniciar.bat` / `iniciar.command`).

**Desligar: feche a janela do servidor ou digite `stop` nela.** No Windows é a janela "Minecraft server" (a do
`iniciar` pode ser fechada depois que o servidor abre); no Mac é a do Terminal, e Ctrl+C também serve. O servidor
salva, o mundo volta para o Drive (com backup dos 3 últimos) e a trava é liberada. Registro da rede e do envio:
`server/logs/iniciar.log` (no Mac, o que acontece depois de fechar a janela).

## Do que precisa

| Item | Mínimo | Quem resolve |
|------|--------|--------------|
| Git | qualquer | O comando de hospedar instala. |
| Java 21+ | - | O `iniciar` baixa o JDK 25 para `tools/` se faltar ou for antigo, sem instalador nem administrador (Windows e Mac). |
| RAM | 16 GB | O servidor usa 6-8 GB. Jogar e hospedar na mesma máquina aperta. |
| Disco | SSD, ~10 GB | O mundo cresce com o tempo. |
| Rede | cabo, upload ≥ 10 Mbps | Wi-Fi funciona, mas oscila mais. |
| Google Drive | pasta `minezada` | O `iniciar` oferece configurar (abaixo). Sem ele o mundo fica só nesta máquina. |

## O que o `iniciar` faz

1. Atualiza o repo (`git pull`).
2. Na primeira vez: cria `config.env` (RAM e pasta do Drive) e pergunta do EULA.
3. Baixa o Java (JDK 25) para `tools/` se faltar.
4. Instala/atualiza o NeoForge (instalador oficial) e os mods (packwiz, o mesmo do jogo), igual no
   Windows e no Mac.
5. Baixa o mundo do Drive e trava para ninguém mais hospedar junto.
6. Liga os túneis da Cloudflare e do playit.gg
   (veja **Rede**).
7. Libera na whitelist quem está no `jogadores.txt` e sobe o servidor sem deixar a máquina suspender.

A janela mostra uma barra com a porcentagem, a etapa e quanto falta; com o bot, o canal do Discord mostra o mesmo.
O download do mundo é medido. A carga dos mods é estimada pelo tempo da última vez.

## Liberar jogadores

Passo a passo curto em [comandos.md](comandos.md). Aqui, como funciona.

1. Abra `jogadores.txt` na pasta `minezada` do Drive.
2. Escreva o nick numa linha nova, **igual ao do jogo, com as maiúsculas** (`Nick op` também dá
   admin). Não sabe o nick exato? Peça para a pessoa tentar entrar: o console mostra
   `Disconnecting Nick (...): You are not white-listed`.
3. Pronto: com o servidor ligado, em até 30 segundos o nick é liberado (o console mostra
   `jogadores.txt mudou`). Desligado, ele é liberado no próximo start, em qualquer host. Admin (`op`)
   novo pela lista vale a partir do próximo start.

Pelo jogo também dá: quem é op digita `/whitelist add Nick` no chat, e em até 30 segundos o nick vai
sozinho para o `jogadores.txt` e passa pela mesma conferência. Funciona para quem tem Minecraft
original. Sem original, o servidor grava o nick em minúsculas: se o nick tem maiúsculas, escreva ele
certo no `jogadores.txt`. Para dar admin na hora, use `/op Nick` com a pessoa online.

A conferência pergunta à Mojang se o nick tem conta original. Se tiver, libera só o UUID oficial (e
copia para ele o progresso antigo do UUID offline). Se não tiver, libera o UUID offline, e a pessoa usa
senha. Amigo sem original com um nick que por acaso existe como conta de outra pessoa: escreva
`Nick sem-original`. Se a Mojang não responder, o nick fica como estava até a próxima mudança ou start.
Tirar alguém: `/whitelist remove Nick` (ou `/deop Nick`) e tirar da lista.

**Login (MixAuth).** O servidor aceita Minecraft não original (`online-mode=false`), então o nick
sozinho não prova quem é a pessoa:
- Quem tem original: a Mojang confirma a conta e a pessoa entra direto, com o UUID oficial e a skin.
  Se a Mojang estiver fora do ar, esse jogador não entra até ela voltar.
- Quem não tem: `/register senha senha` na primeira vez e `/login senha` sempre que entrar. O
  "lembrar por IP" fica desligado: pelo túnel e em rede de faculdade todos chegam com o mesmo IP, e
  qualquer um entraria com o nick de outro. Peça para registrar logo que for liberado, senão outro
  pode registrar o nick.
- Antes do login a pessoa fica em espectador, parada e cega. Morreu e saiu? Ao voltar ela consegue
  renascer e logar.
- Senha mínima de 6 caracteres; 5 erros bloqueiam o nick por 5 minutos. Configuração em
  `server-config/config/mixauth-server.toml`.

**Skins.** Sem conta verificada a Mojang não manda a skin, então o SkinRestorer busca pelo nick ao
entrar pela primeira vez: Mojang e, se ela bloquear (`429` em rede compartilhada, como a de
laboratório), a imagem do mc-heads assinada pelo MineSkin. A skin fica salva no mundo. Configuração
em `server-config/config/skinrestorer/config.json`.

## Rede

Duas entradas, nesta ordem. Tudo grátis, o roteador não abre porta nenhuma e o IP de casa não aparece.

**1. Principal: `minezada.dpdns.org` (túnel da Cloudflare).** É o primeiro da lista de servidores do jogo. O mod
Modflared (no pack) lê o registro TXT do domínio (`cloudflared-route=mc.minezada.dpdns.org`), baixa o
`cloudflared` oficial (confere o hash) e conecta como HTTPS comum na porta 443. Por isso passa em
rede de faculdade, empresa e Wi-Fi público, até nas que inspecionam o tráfego. No host, o `iniciar`
baixa o `cloudflared` (versão fixa, SHA-256) para `tools/cloudflared` e liga o túnel com o token de
`segredos/cloudflare.txt` na pasta do Drive (`--token-file`, o token não aparece na lista de processos). O host
precisa de saída na porta 7844 (UDP ou TCP), livre em casa.

**2. `molecule-spindle.tun.ply.gg` (túnel playit.gg).** Ligado junto, para quem não conseguir pela
Cloudflare (entrada **Minezada - reserva**). Usa outra porta, então não passa em rede que só libera
80/443. O segredo do agente fica em `segredos/playit.txt` e o endereço em `segredos/playit-endereco.txt`, na pasta do
Drive. Plano grátis: a rota não é garantida para quem está longe.

**Mesma casa.** O host entra por **Minezada - so quem hospeda** (`127.0.0.1`). Outro computador da mesma
casa entra pelo túnel, como todo mundo (**Minezada**).

**Lista de servidores do jogo.** Vem pronta e se atualiza a cada abertura (packwiz): Minezada
(principal, pelo túnel da Cloudflare), Minezada - reserva (playit) e Minezada - so quem hospeda. Servidor adicionado
à mão some na próxima abertura. Mudou algum endereço? Troque `$servidor` ou `$tunel` em
`scripts/montar-pack.ps1` e gere o pack.

**Dicas.**
- Windows: deixe a rede de casa como **Privada**; em rede pública o túnel funciona igual.

## Google Drive

Sem a pasta, o `iniciar` oferece configurar: instala o Google Drive, abre o login e a pasta no
navegador e espera ela aparecer. Responder `n` grava `SEM_DRIVE=1` no `config.env` e não pergunta
mais. Os passos manuais:

1. Instale o Google Drive para desktop (https://www.google.com/drive/download/) e faça login.
2. Dono: a pasta é `Meu Drive/minezada`, com acesso **restrito** (guarda o mundo e os segredos dos
   túneis). Quem vai hospedar clica em "Solicitar acesso" no link que o `iniciar` abre
   e o dono aprova como editor. Jogador não usa o Drive.
3. Convidado: em drive.google.com → Compartilhados comigo → botão direito em `minezada` → **Organizar** → **Adicionar atalho** → **Meu Drive**
   (em "Meu Drive"). Sem o atalho a pasta não aparece no computador.
4. Mac: botão direito na pasta → **Disponível off-line**.

O `iniciar` acha a pasta sozinho em `X:\Meu Drive\minezada` (Windows) ou
`~/Library/CloudStorage/GoogleDrive-*/Meu Drive/minezada` (Mac). Pasta em outro lugar: edite
`SYNC_DIR` no `config.env`.

Com o Drive fechado, a pasta some (Windows) ou fica com a cópia velha do mundo (Mac). Por isso o `iniciar`
abre o Google Drive se ele estiver fechado e espera você apertar Enter quando ele terminar de sincronizar.

## Página (mapa e placar)

A [página](https://enzoferroni.github.io/minezada/) mostra o mapa, o placar e quem está online. O `iniciar` manda o
mundo para ela sozinho a cada 30 minutos e no `stop`. Quem hospeda não precisa fazer nada; a configuração única
está em [manutencao.md](manutencao.md).

No Drive o mundo fica em uma pasta `mundo/` com os arquivos soltos e uma lista de conferência (`mundo.lista`). O
`stop` sobe só os arquivos que mudaram (uma sessão normal muda uns 100 MB dos 1,5 GB), e quem assume baixa só esses.
A versão antiga de cada arquivo trocado vai para `backups/espelho-AAAAMMDD-HHMM` (ficam as 3 últimas sessões).

Com `segredos/rclone.conf` na pasta do Drive, o `iniciar` usa o [rclone](https://rclone.org) no lugar do app do
Drive: o mundo fica na pasta `minezada-mundo` da raiz do Drive (só ela é visível ao rclone), sobe e desce direto
pela API e não depende do app terminar de sincronizar. A cópia de trabalho fica em `server/.espelho`, e as versões
antigas de cada sessão também ficam só nela. Se o rclone falhar, o `iniciar` volta ao app do Drive sozinho.

Com o servidor ligado, o `iniciar` copia para `server/.espelho` o que mudou no mundo, logo ao abrir e a cada 10
minutos. Com o rclone, a cópia também sobe para o Drive, a no máximo 2 MB/s para não travar quem está jogando.

Se a máquina cair antes do `stop` (falta de luz, por exemplo):

- **Na mesma máquina:** o `iniciar` confere o mundo e troca só os arquivos estragados pela última cópia. Os estragados
  ficam guardados em `server/corrompidos/`. No Windows com o bot (`docs/bot.md`), o servidor reabre sozinho uns 3
  minutos depois que o PC liga, se não houver outro aberto.
- **Em outra máquina:** com `-Forcar` / `--forcar`, ela pega a cópia mais nova entre a do Drive e a do GitHub.

A cópia do GitHub sai a cada 30 minutos e não passa pelo Drive: cada arquivo substituído pelo app do Drive vai para a
lixeira, que conta na cota por 30 dias. Com o Drive cheio, esvazie a lixeira em drive.google.com/drive/trash.

## Drive cheio ou sem sincronizar

Antes de pegar a trava, o `iniciar` confere o espaço livre (4 vezes o tamanho do mundo, no mínimo 2 GB) e para se
faltar. No Windows vale para o disco e para o Drive. No Mac só o disco é conferido com certeza: confira a cota em
[one.google.com/storage](https://one.google.com/storage) antes de hospedar.

O mundo também vai para um repositório privado no GitHub (a cada 30 minutos e no `stop`; ficam as seis últimas
cópias e a última de cada um dos 7 dias mais novos), que não ocupa o Drive de ninguém. Uma vez por dia sobe a cópia
completa (`mundo-DATA.zip`); nas outras vezes, um pacote só com o que mudou desde ela (`mundo-DATA-desde-BASE.zip`).
O que não cabe em um arquivo (limite de 2 GB do GitHub) vai em `.parte2.zip`, `.parte3.zip` e assim por diante.
O `server/logs/iniciar.log` mostra quanto durou cada etapa do `stop` (linhas `Tempo de`). Ao iniciar, se essa cópia for mais nova que a do Drive, o `iniciar` baixa
ela sozinho: é o que salva a sessão quando o Drive de quem hospedou está cheio. Se o Drive não tiver mundo nenhum
e a máquina tiver um mundo antigo, ele para e avisa.

Para voltar de propósito a um mundo antigo, apague a `mundo.lista` da pasta do Drive (e a pasta `minezada-mundo`, se
houver) e ponha no lugar uma destas cópias:

- **Do GitHub** (release `mundo` do repositório do mundo): baixe o `mundo-DATA-desde-BASE.zip` e a completa dele, o
  `mundo-BASE.zip`, com todas as partes (`.parteN.zip`) dos dois. Na pasta do Drive, extraia primeiro a completa e depois o pacote, trocando a `mundo.lista`.
- **Do Drive:** um `backups/mundo-*.tar.gz` antigo, salvo como `mundo.tar.gz`.

Depois rode `iniciar.bat -SemGithub` / `iniciar.command --sem-github`. O próximo `stop` monta o espelho de novo.

## Reiniciar ou desligar de longe

Crie na pasta `minezada` do Drive um arquivo `pedido.txt` com a palavra `reiniciar` ou `desligar`. O host lê em até
30 segundos (depois que o Drive sincronizar), apaga o arquivo e faz o `stop` normal. `reiniciar` volta a abrir o
servidor já com o pack e os scripts novos. Não liga um servidor desligado.

## Passar o host para outra máquina

Na máquina que vai assumir, com o servidor ainda ligado na outra:

- Mac: `./iniciar.command --assumir`
- Windows: `iniciar.bat -Assumir`

Ela instala o que faltar, pede o desligamento, espera o mundo chegar inteiro pelo Drive e abre o servidor. A queda é
o tempo de salvar, subir e baixar o mundo, que depende da internet das duas. Com `--esperar` / `-Esperar` ela não pede
nada: fica de prontidão e assume quando você der `stop` na outra.

**Pelo Discord:** ponha `ASSUMIR=1` no `config.env` das máquinas que podem assumir. Quando o servidor fecha ou cai com
gente jogando, o bot pergunta no privado do dono se deve abrir em outra, e um toque basta. Depois de uma queda o mundo
volta da última cópia da sessão, e o que foi feito depois dela se perde. Detalhes em [bot](bot.md).

## Servidor vazio

Sem ninguém jogando por 30 minutos, o `iniciar` desliga o servidor sozinho: salva, envia o mundo e solta a trava,
igual ao `stop`. Mude em `config.env` com `VAZIO_MINUTOS=60`; `VAZIO_MINUTOS=0` deixa ligado sempre (use assim para
pré-gerar o mundo).

## Trocar de host

- Espere o Drive sincronizar antes de iniciar em outra máquina.
- Máquina caiu sem `stop`? Rode de novo nela: o mundo local é conferido, reparado se preciso e enviado no próximo `stop`.
- Só use `iniciar.bat -Forcar` / `iniciar.command --forcar` em outra máquina se a original não tiver
  volta (perde o que mudou desde a última cópia que subiu: uns 10 minutos com o rclone, 30 sem ele).
- A original voltou depois disso, ainda com o servidor aberto? Ao fechar, ela vê que a trava é de outra máquina, não envia o
  mundo e guarda o dela em `server/world.conflito-<data>`.

## Segurança

- A pasta `minezada` do Drive guarda o mundo e os segredos dos túneis. Não compartilhe com ninguém: quem tem os
  segredos pode apontar o endereço para um servidor falso e pegar as senhas do `/login`. Use verificação em duas
  etapas na conta Google.
- Quem tem original só entra com a conta verificada pela Mojang. Nunca libere o UUID offline de um nick com
  original: o `iniciar` já cuida disso.
- Pelo túnel todos chegam com o mesmo IP: banir por IP não funciona. Use `whitelist remove Nick` e tire o nick do
  `jogadores.txt`.
- Nenhuma porta fica aberta no roteador e o IP de casa não aparece. Mais seguro ainda: desligue o UPnP no roteador.

## Comandos

Lista completa, com o passo a passo da whitelist, em [comandos.md](comandos.md).

## Mudar o pack

Edite [`modpack/mods.txt`](../modpack/mods.txt) e siga o checklist do
[CONTRIBUTING.md](../.github/CONTRIBUTING.md). Os jogadores recebem ao abrir o jogo; o servidor, no
próximo start.
