# Limites do projeto

Tudo aqui usa plano grátis, e cada serviço tem um teto. Esta lista diz quanto já usamos, o que acontece ao passar e o que dá para melhorar. Números medidos e páginas oficiais lidas em 15/12/2026. Ao mexer em algo daqui, meça de novo e atualize.

## No limite ou perto

| O quê | Limite | Uso | Ao passar | Como melhorar |
|---|---|---|---|---|
| Página com o mapa (GitHub Pages) | [1 GB por site](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits) | 581.256 KB em 15/12, 22:35. A Action tira o mapa acima de 900.000 KB | O mapa fica fora da página | Desenhar só o terreno visitado (feito). Depois: um repositório só para o mapa |
| Cache das Actions | [10 GB por repositório](https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching) | 6,24 GB em 15/12, 20:16 | O GitHub apaga o mais velho, e a Action seguinte fica lenta | Guardar só os 2 últimos mapas (feito) |
| Arquivo em Release (cópia do mundo) | [2 GB por arquivo](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases) | 2 partes: 1,19 GB e 0,73 GB | O envio ao GitHub falha; o Drive continua | Cópia em partes de 1,5 GB (feito, funcionou com o mundo real) |
| Memória do PC para hospedar | 16 GB | 6 GB do servidor; o jogo usa uns 9 GB | Hospedar e jogar juntos trava | Hospedar no Mac (24 GB) |

## Com folga, mas de olho

| O quê | Limite | Uso | Ao passar |
|---|---|---|---|
| Gravações do bot (Cloudflare KV) | [1.000 por dia](https://developers.cloudflare.com/kv/platform/limits/) | até uns 900 por dia (conta pelo código): 580 com os dois hosts ligados direto e 320 das peças dos computadores (40 computadores, uma a cada 3 h). Com 8 jogadores, umas 64 no lugar das 320 | O bot deixa de saber quem está ligado até o dia virar |
| Pedidos ao bot (Cloudflare Workers) | [100.000 por dia, 10 ms de CPU cada](https://developers.cloudflare.com/workers/platform/limits/) | até uns 5.800 por dia | O bot para até a meia-noite UTC |
| API da tomada (Tuya, teste grátis) | [uns 26 mil pedidos por mês](https://developer.tuya.com/en/docs/iot/membership-service?id=K9m8k45jwvg9j), só uso pessoal | quando alguém liga o PC pelo bot e na primeira hora depois de o PC desligar | A tomada para de responder ao bot até o mês virar; o app continua |
| API do GitHub sem login | [60 pedidos por hora por internet (IP)](https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api) | 1 ou 2 por abertura do jogo; a página não usa mais | No jogo, o pack pode vir do cache antigo |
| API do GitHub nas Actions | 1.000 pedidos por hora por repositório | não medido | Actions falham com erro 403 |
| Tráfego da página | 100 GB por mês (aviso, não corte) | não medido | O GitHub pode pedir para reduzir |
| Actions ao mesmo tempo | [20 no total, 5 de macOS](https://docs.github.com/en/actions/reference/limits) | 2.266 execuções em 7 dias | Fila: os testes demoram mais |
| API do Modrinth (montar o pack) | [300 pedidos por minuto](https://docs.modrinth.com/api/) | 395 mods por montagem | A montagem espera e tenta de novo |
| Google Drive | o do plano de quem hospeda | 2,4 GB do mundo | O envio do mundo falha. A lixeira também conta: precisa esvaziar |

## Como crescer sem pagar

Ordem: gastar menos, depois dividir, e só então trocar de serviço. Nada de várias contas para somar cotas grátis: isso costuma violar os termos e pode derrubar tudo.

**Mapa da página** (581.256 KB em 15/12; eram 821.464 KB antes do corte de 20 s)
1. Desenhar só o terreno visitado, com 20 s de presença (`min-inhabited-time` no `scripts/MapaBlueMap.java`). Feito.
2. Se crescer de novo: um repositório só para o mapa. Cada repositório tem o [próprio site](https://docs.github.com/en/pages/getting-started-with-github-pages/what-is-github-pages), com o próprio 1 GB.
3. Último caso: tirar a camada de perto (`enable-hires`). O mapa encolhe muito, mas perde o detalhe dos blocos.

Mapa completo, com todo o terreno gerado: não achamos lugar grátis que sirva. Pesquisado em 15/12: Cloudflare Pages e Workers aceitam até [20 mil arquivos](https://developers.cloudflare.com/workers/platform/limits/) no grátis, e o mapa já teve 214 mil. O Cloudflare R2 dá [10 GB grátis](https://developers.cloudflare.com/r2/pricing/), mas a ativação passa por uma [tela de compra](https://developers.cloudflare.com/r2/get-started/) e o que exceder é cobrado. Fica o mapa do terreno visitado.

**Cópia do mundo**
1. Só o que mudou, e em partes. Feito. As Releases não têm teto no total, só por arquivo.
2. Se o mundo crescer demais: apagar os chunks que ninguém visitou (no mundo principal, 59% dos chunks). Eles nascem de novo iguais, mas custam a pré-geração. Só com cópia guardada e com o aval do dono.

**Actions**
1. Cache só com os 2 últimos mapas. Feito.
2. Rodar o teste do jogo só quando o pack muda. Já é assim: a fila cresce com vários envios seguidos, então vale juntar mudanças em uma PR.

**API do GitHub sem login** (60 por hora)
1. As novidades da página vêm do branch `status`, gravadas pela Action a cada 10 minutos. Feito. A API fica só de reserva.

**Bot do Discord**
1. Se as gravações apertarem: gravar o estado do host a cada 8 minutos, no lugar de 5 (a validade é de 10).

## Limites do jogo

| O quê | Limite | Por quê |
|---|---|---|
| Jogadores ao mesmo tempo | 20 (`server.properties`) | Escolha nossa. O maior teste até agora foi com 5 |
| RAM do computador de quem joga | 8 GB no mínimo | Medidas em [requisitos](requisitos.md) |
| Versão do Minecraft | 1.21.1 | O Create e os addons dele não existem para versões mais novas (visto em 25/11/2026) |
| Voz no jogo | não tem | Precisa de UDP, que o túnel da Cloudflare não leva. O playit grátis tem UDP (#223) |

## Prazos

- **Domínio `minezada.dpdns.org`:** grátis, um por conta. Registrado em 18/11/2026 e vale 1 ano. Só renova, de graça, com menos de 180 dias para vencer, no [painel](https://dash.domain.digitalplat.org). O bot avisa o dono no privado todo dia 1º a partir de 01/06/2027; depois de renovar, mude `DOMINIO_RENOVAR` em `bot/worker.js`.
- **Teste grátis da Tuya:** vale até 14/01/2027 (conferido no painel em 16/12/2026). Quando vence, a tomada para de responder ao bot. A renovação é um pedido no painel, que a [Tuya aprova](https://support.tuya.com/en/help/_detail/Kbm9zue1v7vvu). A Tuya avisa por e-mail antes de vencer. O bot confere uma vez por dia e avisa o dono no privado se já venceu.
- **Cópias do mundo:** ficam as 6 mais novas e a última de cada um dos 7 dias no GitHub, e 3 no Drive.
