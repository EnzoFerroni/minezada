# Requisitos

O que o computador precisa para jogar e para hospedar, com os números medidos nos dois computadores de teste. A maioria do grupo usa um Mac parecido com o de teste; o PC de teste é a referência para Windows.

## Resumo

| | Mínimo | Recomendado |
|---|---|---|
| Jogar no Mac | Apple Silicon (M1 ou mais novo) com 16 GB, macOS 12 | M3/M4 com 16 GB ou mais |
| Jogar no Windows | 4 núcleos, placa de vídeo dedicada ou integrada recente, 8 GB (apertado) | 6 núcleos, placa dedicada (GTX 1660 / RTX 3060), 16 GB |
| Disco | 3 GB livres, de preferência em SSD | SSD |
| Hospedar | 16 GB de RAM e sem jogar na mesma máquina | 24 GB (dá para hospedar e jogar no mesmo Mac) |
| Internet de quem hospeda | Upload estável | Upload de 20 Mbit/s ou mais (o mundo vai inteiro para o Drive no `stop`) |

A coluna Mínimo do Windows é estimada a partir das medidas abaixo (nenhum PC fraco foi testado com este pack, issue #20). Computador com 8 GB: o jogo abre com 3 GB e o perfil Mínimo, mas o processo usa uns 6 GB e sobra pouco para o sistema (medida abaixo); cortes de mods ainda em estudo. Mac Intel não é testado.

## Computadores de teste

| | PC | Mac |
|---|---|---|
| Processador | AMD Ryzen 5 5600G (6 núcleos, 12 threads) | Apple M4 (10 núcleos: 4 de desempenho, 6 de eficiência) |
| Vídeo | NVIDIA RTX 3060 (vídeo integrado desligado na BIOS) | GPU de 10 núcleos do M4 |
| Memória | 16 GB DDR4 3200 | 24 GB |
| Disco | SSD de 1 TB (mais um HD de 2 TB) | SSD de 460 GB |
| Sistema | Windows 11 Pro | macOS 27 |

## Jogo (medido em 28 e 29/11/2026, pack com 240 mods)

| | PC | Mac |
|---|---|---|
| Memória do jogo (Java) | 6 GB | 6 GB |
| Memória total usada parado no mundo | 9,4 GB (heap 5,1 de 5,9 GB) | 8,5 GB (heap 4,0 de 6,1 GB) |
| Memória que sobra no computador | 2,9 GB de 16 GB | folga |
| Do atalho até o menu | 170 s (abertura que baixou mods novos) | 98 s |
| Até entrar em um mundo | 179 s | 115 s |
| FPS | fluido no perfil padrão | 57 fps no limite de 60, GPU em 18%, distância 4 |
| Distant Horizons | ligado | sempre desligado (fechava o jogo no Mac) |

O `jogar` escolhe a memória do jogo pela RAM do computador: 6 GB com 16 GB ou mais, 4 GB abaixo de 12 GB. Com 4 GB em um computador de 16 GB, o jogo descarregava chunks na frente do jogador e engasgava (28/11). Com 3 GB o pack trava.

## FPS por perfil (medido em 29/11/2026, pack 2026.11.28.7)

Benchmark com `scripts/benchmark.ps1` (PC) e `scripts/benchmark.sh` (Mac): o mod Governor, só na cópia de teste, grava 60 s girando a câmera no spawn do mundo pré-gerado. Sem teto de FPS (maxFps 260, vsync desligado), 6 GB de memória, média de 2 rodadas.

| Perfil | PC: FPS médio | PC: 1% low | Mac: FPS médio | Mac: 1% low |
|---|---|---|---|---|
| 1 - Minimo | 129 | 35 | 444 | 137 |
| 2 - Leve | 122 | 33 | 365 | 116 |
| 3 - Medio | 115 | 30 | 316 | 108 |
| 4 - Alto | 112 | 33 | 268 | 101 |
| 5 - Shader Leve | 76 | 24 | 125 | 55 |
| 6 - Shader | 55 | 21 | 88 | 38 |
| 7 - Ultra | 51 | 21 | 79 | 36 |

No Mac as duas rodadas ficaram a menos de 5% uma da outra. No PC variaram até 12% e as últimas rodadas foram afetadas por um bug do script (corrigido); refazer antes de ajustar perfis. No PC o FPS quase não muda entre Mínimo e Alto: o limite é processador/Java, não a placa de vídeo. Com shader, o 1% low do PC fica abaixo de 30.

## Memória do jogo (medido em 29/11/2026)

Memória viva depois da coleta de lixo (`jcmd GC.class_histogram`), mundo de teste, PC:

| Teste | Memória do jogo | Viva | Processo | Até o mundo |
|---|---|---|---|---|
| Pack 2026.11.28.7 | 6 GB | 3,3 GB | 9,5 GB | 151 s |
| + modelos sob demanda (ModernFix `dynamic_resources`) | 4 GB | 2,7 GB | 7,4 GB | 157 s |
| + perfil Mínimo | 3 GB | 2,4 GB | 6,2 GB | 154 s |

No Mac M4, 3 GB com perfil Mínimo: 2,5 de 3 GB usados, processo 6,3 GB, 1% low 25% menor que com 6 GB (mais coleta de lixo). Roda, mas no limite. O `dynamic_resources` não mudou o FPS (Médio: 97/25 contra 98/25). O que mais ocupa: texturas e chunks (~0,7 GB), modelos de blocos (~0,6 GB), registros dos mods e 525 mil estados de bloco. Nenhum mod sozinho domina.

Regra do `jogar`: 6 GB com 16 GB de RAM ou mais, 4 GB entre 12 e 16, 3 GB abaixo de 12.

## Servidor (medido em 28 e 29/11/2026)

| | Valor |
|---|---|
| Memória reservada | 8 GB (usa 3 a 4 GB) |
| CPU com 2 jogadores | 4 a 13% do processo no M4 |
| Tick | 20 TPS, 10 a 16 ms por tick (limite de 50 ms) |
| Abertura | 15 s com mundo pronto; 103 s na primeira vez do pack |
| Travas | 2 a 6 s ao gerar terreno novo: resolvidas pré-gerando com o Chunky ([manutencao.md](manutencao.md#pré-gerar-o-terreno-chunky)) |

Hospedar e jogar no mesmo PC de 16 GB não cabe: o servidor reserva 8 GB e o jogo usa mais de 9 GB. No Mac de 24 GB os dois juntos funcionam.

## Como foi testado

- Jogo: aberto pelo atalho (o mesmo `jogar` dos jogadores) e depois em um mundo sozinho com a cópia do `level.dat` do servidor. Tempos pelo `latest.log` (`Sound engine started` = menu, `logged in with entity` = mundo). Memória pelo `jcmd <pid> GC.heap_info` e pelo uso do processo.
- Servidor: host real no Mac com 2 jogadores durante 3 horas (`spark tps`, `spark health` e contagem de `Can't keep up` no log) e servidor de rascunho no PC para o Chunky.
- CI: a cada push, o GitHub Actions sobe o servidor no Linux e o jogo entra no mundo sem tela (HeadlessMC).
