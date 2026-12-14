# Como mexer no projeto

## Onde fica cada coisa

- **Branches**: `main` é a versão estável, que os jogadores e o host baixam. Trabalho novo e testes vão na `dev`
  (ou em um branch saído dela) e só entram no `main` depois de testados, por pull request da `dev` com o CI verde.
- **Mudanças no `main`**: só por pull request com squash, aprovado pelo dono (CODEOWNERS) e com as conversas resolvidas. Force push e apagar o `main` são bloqueados.

- **O que falta fazer**: [issues](https://github.com/EnzoFerroni/minezada/issues), no [quadro do projeto](https://github.com/users/EnzoFerroni/projects/3) (Ideias, A fazer, Fazendo, Feito). Milestone
  **Abrir para os amigos** = o que falta antes de chamar todo mundo; **Depois** = melhorias. Label
  `ideia` = ainda não decidido. Labels de área: `servidor`, `jogo`, `rede`, `mac`, `windows`. Campo
  **Prioridade** no quadro: **Alta** = jogo fechando ou sem conseguir conectar; **Média** = simplificar instalação e
  configuração; **Baixa** = o resto.
- **O que mudou em cada versão do pack**: [Releases](https://github.com/EnzoFerroni/minezada/releases)
  (antes de `2026.11.18.1`: no histórico do git).
- **Por que cada coisa é assim**: [docs/decisoes.md](../docs/decisoes.md). Mudou uma decisão? Atualize lá.
- **Como usar**: [README](../README.md) e [docs/](../docs).
- **Pack**: `modpack/mods.txt` é a lista de mods (fonte da verdade). `modpack/pack/`,
  `modpack/minezada-prism.zip`, `docs/mods.md` e a tabela "Do que precisa" do README são gerados pelo `scripts/montar-pack.ps1`: não edite à mão.
  Perfis de gráfico: tabela em `scripts/perfis.ps1` (gera `modpack/arquivos/`). Configuração do servidor:
  `server-config/` (copiada para `server/` a cada start). Servidor (Windows e Mac) e jogadores
  instalam pelo `pack/` (packwiz).
- **Pastas**:
  - raiz: só o que jogador e host rodam (`jogar`, `desinstalar`, `logs`, `hospedar`, `iniciar`). O atalho do jogo baixa
    `jogar.ps1`/`jogar.sh` da raiz a cada abertura: não mova nem renomeie esses arquivos.
  - `modpack/`: lista de mods, pack gerado e arquivos que vão para o jogo (`arquivos/`).
  - `server-config/`: configs do servidor. O livro de missões (`config/ftbquests/quests`) é gerado pelo
    `scripts/missoes.ps1`: edite o capítulo em `scripts/livro/`, não os `.snbt`.
  - `scripts/`: o que monta e roda tudo (pack, perfis, livro, servidor) e `testes/`.
  - `site/`: a página do GitHub Pages. `site/mods.json` é gerado pelo `montar-pack.ps1`.
  - `sword/`: programas em [Sword](https://swordlang.com) que leem o mundo e desenham o mapa, o placar e as conquistas da página.
  - `docs/`: `hospedar.md` (quem hospeda), `manutencao.md` (configuração única do dono: túneis, página, selo),
    `decisoes.md` (por que cada coisa é assim) e `mods.md` (gerado).
- **Testes**: `scripts/testes/` (desligar o servidor por stop, Ctrl+C e janela fechada; whitelist, que é um arquivo
  só para Windows e Mac: `scripts/Whitelist.java`). A Action **Testes dos scripts** roda no Linux e no Windows a cada
  push que mexe nos scripts; o macOS so na semanal (a fila de Mac do GitHub trava). Mexeu em `.sh`? Rode os testes
  de `scripts/testes/*.sh` em um Mac antes do merge. Mudou o `rodar_servidor`/`enviar_mundo` do `iniciar.sh` ou a whitelist?
  Rode `scripts/testes/desligar.sh` e `java scripts/testes/WhitelistTeste.java` antes do push.

Commits sem dados pessoais: autor com o e-mail `noreply` do GitHub
(`git config user.email 125482399+EnzoFerroni@users.noreply.github.com`) e nada de IP local,
operadora, token ou e-mail nos arquivos. O `main` é protegido: sem force push.

## Padrão de commits, PRs e Releases

- **Commit e título de PR**: `tipo: o que mudou`, em português sem acento, uma linha. Tipos: `feat` (novidade),
  `fix` (conserto), `docs`, `chore` (manutenção, CI), `refactor`, `remove`. Ex.: `fix: mapa sem erro no console`.
  O CI (**Lint e segredos**, job `padrao`) barra o que fugir disso.
- **PR**: um assunto por PR, preencha o modelo (o que muda, como testou, `Fecha #N`). Entra por squash: o título
  da PR vira o commit no `main` e o branch é apagado sozinho. Só entra com o lint passando.
- **Release**: tag `vAAAA.MM.DD.N` igual à versão do `pack.toml`, título `Pack AAAA.MM.DD.N` (a Action põe sozinha).
  Notas no formato do passo 5 do checklist abaixo.

## Checklist para mudar o pack

1. Editar `modpack/mods.txt` (ou `scripts/perfis.ps1` para perfis) e rodar `scripts/montar-pack.ps1 -Versao AAAA.MM.DD.N`
   (no Mac `pwsh scripts/montar-pack.ps1`; shader novo: montar, `perfis.ps1`, montar de novo).
   Se ele parar em "Agua-viva sem cobertura", um mod trouxe desenho de água-viva: troque no pacote
   `modpack/arquivos/resourcepacks/modo-patinho` (tem gente com fobia) ou ponha em `$aguaVivaOk` se não parecer água-viva.
2. As versões ficam fixas: cada mod repete a do pack atual e só mod novo pega a mais nova. Para atualizar
   tudo, rode com `-Atualizar`. Ler a lista **Mudanças desde o pack anterior**: versão nova de mod é código novo no
   PC de todos. Conferir se não entrou `connector` / `forgified-fabric-api` (mod Fabric disfarçado).
   A Action **Pack** monta de novo a cada push e falha se `modpack/pack` não bater com o `mods.txt`. Toda
   segunda ela abre a issue **Mods com versao nova** quando sai versão nova de algum mod.
3. Testar o **servidor** (`iniciar`) até aparecer `Done`. A Action **Servidor de teste** também faz isso
   sozinha a cada push que mexe no pack (aba Actions; falhou, o GitHub avisa por e-mail).
4. Testar o **jogo**: push, esperar o link raw do GitHub atualizar (até 5 min de cache), abrir o
   jogo e entrar no servidor. Erros de dependência só aparecem no jogo.
5. Criar o Release (uma por dia de mudança, ou ao fim de cada sessão de trabalho): `gh release create vAAAA.MM.DD.N --title "Pack AAAA.MM.DD.N" --notes-file notas.md`.
   A tag é a mesma versão do `pack.toml`. As notas são para quem joga, em frases curtas, nesta ordem:
   - primeira linha: a novidade principal;
   - `Novos:`, `Saíram:` e `Mudou no jogo:` (teclas, configurações, livro), só os que tiverem algo;
   - `Para todos:` quando o jogador precisa fazer algo (rodar o comando de jogar de novo, por exemplo).

   A Action **Release** acrescenta a seção "Mods desde vX" (entraram, saíram, versão nova) e anexa o
   `.mrpack` (Prism, Modrinth App, ATLauncher) e o zip do Prism.
   Mudou o `instance.cfg` (memória, endereço, comando do packwiz)? Avisar para todos rodarem o
   comando de jogar de novo.

## Lições aprendidas (para não repetir erro)

- **Versão errada no Modrinth**: autor pode marcar a versão 26.x do mod como compatível com 1.21.1 (Structory, Structory Towers). O jogo recusa o jar ("is not a valid mod file"). Prenda a última versão certa em `$presas` no `montar-pack.ps1`.
- **Modelo de mob de mod no pacote de recursos**: o EMF lê `assets/<mod>/emf/cem/<camada>.jem`, com as partes pelo nome do código do modelo. Só funciona com modelo feito pelo sistema de camadas do jogo; Alex's Mobs usa modelo próprio e só aceita troca de textura.
- **Action Pack com `ratelimit_error`**: limite do Modrinth, não é erro do pack. Rode de novo (`gh run rerun <id> --failed`).
- **Dependências com o lado errado no Modrinth** (ex: Lithostitched marcado "só servidor"): o
  `montar-pack.ps1` já faz a dependência herdar os lados de quem precisa dela.
- **Dependência não declarada ou incompatível** (Sodium Dynamic Lights × Reese's Sodium Options):
  só aparece abrindo o jogo. Quando dois mods brigam, tirar o opcional.
- **NeoForge novo demais**: o Prism só abre versões que já estão no meta dele; o script escolhe o
  NeoForge pelo meta do Prism, não pelo último publicado.
- **Cache do GitHub raw**: o link normal demora até 5 minutos para mostrar o push novo; o
  packwiz usa o link normal, então testar só depois disso.
- **Renomear perfis** deixa os perfis antigos misturados no jogo de quem já tinha (arquivos com
  `preserve` não são apagados). Evitar renomear; se precisar, avisar para apagar os antigos.
- **Options Profiles 1.4.2**: só `options.txt` e `iris.properties` nos perfis. `sodium-options.json`,
  `sodium-extra-options.json` e `DistantHorizons.toml` fecham o jogo (APIs removidas no Sodium 0.8,
  Sodium Extra 0.9, DH 3; conferido com `javap`). Do Iris ele só aplica shader e liga/desliga.
  Salvar/Criar perfil no jogo copia essas configs e quebra o perfil.
- **Mod de servidor no cliente** pode quebrar outro mod: Chunky no jogo + Distant Horizons = crash ao
  entrar no mundo. Ferramentas de servidor vão em `$soServidor`.
- **Shader no Mac**: conferir o zip (`#version` acima de 410 ou compute obrigatório não roda) e
  testar sem o Distant Horizons: só de estar instalado ele estoura as 16 texturas do Mac.
- **Rede de faculdade** testada libera só TCP 80/443 de saída: 25565 e playit ficam bloqueados.
- **Tela de HTML ao entrar no servidor**: é a verificação de conta da Mojang falhando (limite de
  logins seguidos ou instabilidade). Esperar alguns minutos ou refazer o login no Prism.
- **PowerShell 5.1**: arrays JSON vêm como um item só (achatar com `ForEach-Object`), `-eq`
  ignora maiúsculas (usar `-ceq`), zip grava `\` (montar à mão com `/`), `.ps1` com acento
  precisa de BOM, `H` é apelido de `Get-History`.

- **Whitelist com MixAuth**: quem tem original entra com o UUID oficial e quem não tem com o
  offline. O `jogadores.txt` + restart libera os dois; `whitelist add` grava só um.
- **SimpleLogin travava quem voltava morto**: ele bloqueia o pacote de renascer antes do login e a
  tela de morte não tem chat. Mod de login novo: conferir se o respawn passa antes do login.
- **Mojang em rede compartilhada** (laboratório) responde `429` na consulta de skin assinada
  (`sessionserver ... ?unsigned=false`); a sem assinatura passa. Por isso a reserva do SkinRestorer.
- **Mod sem lado no Modrinth** (`unknown`, ex: o antigo SimpleLogin) entra nos dois lados; mod só de servidor
  vai em `$soServidor` no `montar-pack.ps1`, senão pede login até no singleplayer.
- **Login lembrado por IP é inseguro com túnel**: pelo playit (e numa faculdade) muitos jogadores
  chegam com o mesmo IP. Com o "mesmo nick + mesmo IP sem senha" qualquer um entrava como outro;
  por isso `trusted_login_window_hours = 0`.
- **Porta aceita por UPnP não quer dizer porta aberta**: o roteador de casa aceitou a 80 e a 443 e não
  repassou. Conferir sempre de fora (`https://api.mcsrvstat.us/3/<host>:<porta>`). O playit grátis
  não responde a esse verificador (fora do Brasil), mas responde de dentro do Brasil.
- **`instance.cfg` não atualiza sozinho**: o packwiz só mexe em `.minecraft`. Mudou o "entrar ao
  abrir", a memória ou o comando do packwiz? Cada um roda o comando de jogar de novo.
- **Logs do PowerShell 5.1 redirecionados com `*>` saem em UTF-16**: ler com `iconv -f UTF-16LE`.

- **Modflared precisa que o nome resolva**: ele intercepta depois que o jogo resolve o endereço. O nome do
  jogador (`minezada.dpdns.org`) tem CNAME do túnel **e** o TXT `cloudflared-route=...`. Subdomínio não aceita
  CNAME e TXT juntos; o domínio raiz aceita (a Cloudflare achata o CNAME).
- **`cloudflared`: opções globais antes do `run`** (`tunnel --no-autoupdate --logfile X run --token-file Y`);
  na ordem errada ele fecha na hora. O host precisa de saída na 7844; o jogador só na 443.
- **Simular rede de faculdade**: regras de saída no firewall bloqueando, só para o Java do Prism e o
  `cloudflared` do Modflared, as portas `1-52,54-79,81-442,444-65535` para `Internet`. Conferir com um
  teste de porta rodando no mesmo `javaw`.
- **Mod novo com lado do servidor: testar entrando num servidor dedicado de verdade.** O Odyssey Quests
  funciona em mundo de um jogador e derruba todo jogador em servidor dedicado (Heracles#292). A Action só
  sobe o servidor; o erro só aparece no jogo, então push só depois de entrar e ficar no servidor.
- **Logo depois de um push o link raw pode entregar o pack antigo por alguns minutos** (cada servidor de
  borda do GitHub atualiza numa hora). Jogo e servidor com packs diferentes = "Incompatible client". Fechar
  e abrir de novo depois de uns minutos resolve.
- **Servidor na janela própria (Windows)**: a etapa do servidor roda escondida (`iniciar.ps1 -Rodar`); para
  desligar por script, feche a janela "Minecraft server" (`(Get-Process java).CloseMainWindow()`).
- **Desligar no Mac pela janela ou Ctrl+C (issue #7)**: com o java em primeiro plano o bash só trata o sinal quando
  ele sai, e a janela fechada manda SIGHUP só para o bash. Por isso o java roda em segundo plano com o teclado
  (`<&0`) e o trap repassa SIGTERM a ele. Nada na frente do java: o `caffeinate` na frente recebia o SIGTERM e o
  java seguia (agora é `caffeinate -w PID` ao lado). Com a janela fechada, escrever no terminal dá erro e o
  `set -e` parava o envio do mundo: a saída passa para o `iniciar.log`.
- **Mac Apple Silicon sem Rosetta não entra pelo túnel**: o Modflared 1.2.2 (última versão) baixa só o
  `cloudflared` Intel e dá `Bad CPU type in executable`. Ele usa primeiro o `cloudflared` do PATH, então o
  `jogar.sh` baixa o binário ARM para `<instância>/bin` e passa o PATH pelo `Env` do `instance.cfg`. O Prism só
  aplica `Env` em `instance.cfg` com `ConfigVersion=1.3` (sem ela grava `Env={}`), e nesse formato as aspas do
  `PreLaunchCommand` precisam de `\"`: o `jogar.sh` converte.
- **Modflared sem túnel com DNS IPv6 local** (`Unknown DNS server: [fe80::...]`): a consulta do TXT falha e ele
  conecta direto. `modpack/arquivos/modflared/forced_tunnels.json` força o túnel em `minezada.dpdns.org` sem o TXT.
- **Distant Horizons no Mac M4**: com ele marcado o jogo caiu 5 s depois de entrar no mundo (crash no driver
  gráfico da Apple) e parou de cair ao desmarcar. O `jogar.sh` desliga o DH no Mac gravando `optionValue: false`
  no `packwiz.json` (o packwiz respeita a escolha salva e não pergunta). Não use `-g` no packwiz: sem a janela ele
  marca todos os opcionais. O `-t 0` tira a espera de 10 s do "Reconfigure optional mods?" (ali dava para marcar
  o DH no Mac); opcional novo ainda abre a lista de escolha.
- **O Modrinth nem sempre lista as dependências**: o que vale é o `META-INF/neoforge.mods.toml` dentro do jar
  (`required`, `optional` com versão mínima, `incompatible`). O `montar-pack.ps1` confere isso no fim, no jogo e
  no servidor (jars guardados em `tools/jars`), e sai com erro se algo não bate. Dependência que falta vai em `$depsExtras` e
  versão mínima ou presa em `$presas`, no `montar-pack.ps1`. Mod pode trazer outro dentro (`META-INF/jarjar/`,
  ex.: o Aether traz o Accessories); um jar avulso mais novo tem prioridade.
- **Mod só de cliente passa no teste do servidor** mesmo com dependência errada: só quebra ao abrir o jogo.
  Por isso o passo 4 do checklist não pode ser pulado.
- **Mod que sai do pack**: o packwiz apaga os jars que ele instalou, mas um jar copiado à
  mão fica. Bloco ou item do mod some do mundo (vira ar); mod que gera minério ou estrutura deixa buracos no
  mundo já gerado.
- **Script de antes de abrir** (`modpack/arquivos/minezada.ps1` e `.sh`, issue #17): vem pelo pack e o
  `PreLaunchCommand` roda ele. É ele que chama o packwiz, então uma versão quebrada impede o jogo de abrir e não
  se conserta sozinha (só rodando o comando de jogar de novo). Teste abrindo pelo Prism antes do push. No Windows
  o `Start-Process -Wait` dá "Acesso negado" quando o Prism roda o script: use o `java.exe`, que o PowerShell
  espera. Ele baixa o pack pelo commit mais novo (API do GitHub): o link `main` fica até 5 min velho no cache.
- **O Prism regrava `instance.cfg` e `mmc-pack.json`** com o que tem na memória (no começo da abertura e ao
  fechar o jogo): nada que o script de antes de abrir escreva neles fica. Quem atualiza esses arquivos é o atalho
  Minezada, que roda o comando de jogar (`-Abrir` / `--abrir`) antes de abrir o Prism e fecha o Prism parado.
  Por isso o NeoForge tem versão fixa no `montar-pack` (só muda com `-Atualizar`): quem abre pelo Prism sem o
  atalho vê o "Update" do packwiz quando ele muda.
- **Testar Ctrl+C num script**: o que roda em segundo plano num bash não interativo nasce ignorando SIGINT, e aí
  nem o trap é instalado. Ligar `set -m` antes (como em `scripts/testes/desligar.sh`), senão o teste falha à toa.

Mod pedido sem versao para o Minecraft do pack: `powershell -ExecutionPolicy Bypass -File scripts/comparar-versoes.ps1 <slug>` mostra, para cada versao do jogo, quantos mods do pack tem versao NeoForge no Modrinth e quais faltam.

Livro de missoes (FTB Quests): edite o capítulo em `scripts/livro/<grupo>/` (um arquivo por capítulo, guia em `docs/livro-estilo.md`) e rode `scripts/missoes.ps1`; ele gera `server-config/config/ftbquests/quests`, que o iniciar copia para o servidor. O `montar-pack` roda o script no fim.

- Cobertura por mod em `docs/missoes.md` (gerado): itens do mod, missoes contra a meta e status. Mod novo no `mods.txt` aparece como "falta". Meta pelo tamanho do mod; mod com muitas variantes de madeira ou cor vai em `$metaFixa`, mod sem conteudo para missao em `$semMissao` com o motivo.
- Missao que ensina um mod sem pedir item dele leva `mod = 'slug'`.
- O script recusa: item sem nome, modelo ou receita/loot/tag nos jars, missao em cima de outra, linha cruzando missao, titulo ou descricao vazios, titulo repetido no capitulo e `&` que nao seja codigo de cor (escreva "and").
- Rodar com o `tools/jars` completo (rode o `montar-pack` antes): jar faltando muda a cobertura e o CI do Pack falha. Ordem nunca pode vir de hashtable (`.Keys`): o PowerShell 5.1 e o 7 dariam arvores diferentes.
- O CI do servidor falha se o log tem "Tried to load invalid item" de um id do livro. Item que existe no jar mas nao no jogo so aparece abrindo o livro.
- Ligacao entre capitulos: `depois = 'Capitulo > Missao'` (dependencia sem linha) ou `link = 'Capitulo > Missao'` (atalho que abre a missao do outro capitulo; sempre folha). Livro de mod feito no Patchouli: `p = 'patchouli:guide_book'; livro = '<mod>:<livro>'`.
- O montar-pack copia o livro tambem para o pack do jogador (config/ftbquests/quests, sem preserve, sempre em LF): assim ele funciona no mundo sozinho.

Traducao pt-BR: o painel `docs/missoes.md` mostra a % de cada mod (traducao do proprio mod, do Brazilian Project ou do nosso pacote). O que falta vai em `modpack/arquivos/resourcepacks/minezada-pt-br/assets/<mod>/lang/pt_br.json` so com as chaves que faltam (o jogo junta os idiomas por chave), mantendo `%s`, `§` e `$(...)`. O `minezada.ps1/.sh` liga o pacote a cada abertura.

A Action Pack (job completude) le o painel a cada push no main e toda segunda, e mantem a issue "Pack incompleto" com mod sem missao ou sem traducao completa; fecha sozinha quando nao falta nada. Texto traduzido pode cair na varredura de dados pessoais (palavra comum igual a um dado privado, IP de exemplo do mod): troque o texto.
