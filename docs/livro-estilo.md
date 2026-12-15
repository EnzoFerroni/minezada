# Guia de estilo do livro de missões

O livro sai de `scripts/missoes.ps1`, com um arquivo por capítulo em `scripts/livro/<grupo>/`: o número no começo do nome é a ordem no livro (deixe intervalo de 10 para encaixar capítulo novo). Este guia diz como escrever cada capítulo para quem nunca jogou Minecraft. Modelo pronto: capítulo "Nunca joguei Minecraft". Pesquisa que deu origem: issue #150.

## Capítulo

- Um capítulo por mod ou por tema. Mod grande vira vários capítulos numerados ("Create 1", "Create 2").
- Ordem das missões segue a trilha de 8 passos:
  1. **O que é** (missão de leitura, marco): para que serve, em que era entra, tecla principal.
  2. **Primeiro item**: o mais simples do mod.
  3. **Usar**: fazer funcionar uma vez.
  4. **Cada sistema** do mod em um ramo: marco no começo do ramo, folhas para os itens.
  5. **Automatizar**, se o mod tiver: ligar com Create, Mekanism ou funis; `link` para o outro capítulo.
  6. **Progressão** (níveis): um marco por nível, prêmio = o que o nível seguinte pede.
  7. **Fim do mod**: o item mais forte (`opcional` se for muito longo).
  8. **Extras**: estruturas, chefes, dimensão (`estrutura`, `mata`, `dim`).
- Todo capítulo novo entra em `$eraDe` (o script recusa capítulo sem era).
- Capítulo com mais de 25 missões: dividir em dois ou juntar folhas parecidas em uma missão.

## Missão

- **Uma ação por missão.** Fazer duas coisas = duas missões.
- **Título**: 1 a 4 palavras, sem ponto. Diz o que se faz ("Fornalha", "Pegar um aldeão").
- **Subtítulo** (`sub`): só em marco ou para dizer o nome do mod ("Easy Mob Farm").
- **Texto** (`d`): 2 a 4 frases curtas, separadas por linha vazia. Explica o que é, por que serve e onde clicar.
- **Última linha sempre "Objetivo: ..."**, com a quantidade e o item. Missão de leitura termina com "Quando terminar de ler, clique em &aConcluir&r." ou "Clique em &aConcluir&r.".
- Nunca escrever a receita em texto: dizer "aperte &eR&r no item" (JEI), "&eW&r no item" (Ponder do Create) ou "segure &eCtrl&r" (Item Descriptions).
- Tecla sempre em amarelo: "&eShift&r + clique direito".
- Texto longo: `'{@pagebreak}'` sozinho em uma linha abre outra página.
- Português do Brasil, "você", sem gíria, sem emoji.

## Cores

| Código | Uso |
|---|---|
| `&e` | nome de item, bloco, máquina e tecla |
| `&a` | nome de capítulo, botão do livro ("Concluir") e coisa boa (vida, XP) |
| `&c` | perigo e o que não fazer |
| `&b` | fluido, gás e energia |
| `&7` | nota pequena |
| `&r` | volta ao normal (sempre fechar a cor) |

Nunca usar `&` fora de código de cor: escrever "e".

## Tipo de tarefa

| Situação | Campo |
|---|---|
| Ter um item no inventário | `item` (com `q` para quantidade) |
| Ler, aprender tecla, mecânica sem item | nada (vira "Concluir") |
| Matar um bicho ou chefe | `mata` |
| Entrar em uma dimensão | `dim` |
| Achar uma estrutura | `estrutura` |
| Visitar um bioma | `bioma` |
| Algo que o jogo já marca (domar, dormir) | `conquista` |
| Item que nenhuma receita ou loot cita (bicho em item) | `item` + exceção em `$semDados` |
| Olhar um bloco (aprender a reconhecer, sem pedir item) | `observa` (id do bloco) |
| Olhar um bicho | `olhaBicho` (id do bicho) |

`link` aponta para missão de outro capítulo ("Capítulo > Missão"). Missão de link é sempre folha.

## Formas e tamanhos

- Marco (`marco = $true`): engrenagem grande. Usar no começo do capítulo, no começo de cada ramo e em cada nível. 3 a 7 por capítulo.
- Missão comum: forma padrão. `forma` troca a forma: `diamond` para chefe, `heart` para vida e comida.
- Texto com mais de 6 linhas ganha caixa mais larga sozinho (`min_width: 220`).
- `opcional = $true`: desvio que não conta para completar o capítulo. No máximo um terço do capítulo.
- O desenho é automático (árvore). Se o script reclamar de linha cruzando, encadear as missões (sem `depois`) em vez de pendurar muitas no mesmo pai.

## Imagens

- Textura do próprio mod na descrição, linha própria, antes do texto:
  `'{image:mekanism:textures/item/dust_iron.png width:32 height:32 align:center}'`
- Item: 32x32. Frente de máquina (`textures/block/<máquina>/front.png`): 48x48.
- Só em marco ou quando a imagem explica algo que o texto não explica.
- Conferir o caminho no jar (`assets/<mod>/textures/...`) antes de usar.

## Prêmios

- XP vem da era do capítulo (`$eraDe`): 1 madeira 15, 2 ferro 30, 3 diamante 60, 4 Nether 100, 5 End 150.
- Marco ganha 5x o XP e o jogador **escolhe 1 de 3 itens da era** (`$eraEscolha`, prêmio `choice`), a menos que tenha `p` próprio.
- `p`/`n` só quando o item ajuda na próxima missão (cabos antes da máquina, couro antes da mochila). Não dar item raro fora de marco.
- `xp` fixo só em fim de capítulo ou chefe.

## Como trabalhar em um capítulo

1. Abra só o arquivo do capítulo em `scripts/livro/`.
2. `powershell -File scripts/livro-ficha.ps1 <slug> [filtro]` mostra os itens do mod (id, inglês, português), as conquistas e quais capítulos já usam o mod. Não precisa abrir o jar.
3. Um capítulo por vez, testado no jogo antes do próximo.

## Antes de mandar

1. `pwsh scripts/missoes.ps1` (Mac) ou `powershell -File scripts/missoes.ps1` (PC): sem erro.
2. `docs/missoes.md` sem `falta` no mod do capítulo.
3. Abrir no jogo (mundo sozinho) e o Enzo conferir texto e desenho.

## Metas (o `missoes.ps1` avisa quando um capítulo sai delas)

Vieram da pesquisa de 15/12 sobre livros de packs grandes (comentário na #150).

- Capítulo com 12 a 25 missões (alvo 15 a 20). Acima de 25, dividir.
- 20% a 35% de opcionais por capítulo (o Museu é todo opcional).
- Texto de 20 a 70 palavras.
- Nada de "pegue 64": `q` acima de 16 só com `motivoQ` (ex.: 'so da com automacao').
- Todo marco tem `p`: o item que a próxima missão ou a próxima trilha pede.

## Prêmios

- Toda missão dá XP da era.
- Marco, chefe e fim de trilha dão uma **sacola** do tema do capítulo (`scripts/livro-premios.ps1`). Ela só sorteia itens da era do capítulo ou de antes.
- Raridade: marco = comum, chefe (`forma = 'diamond'`) = rara, `sacola = 'epica'` no fim de uma trilha, `sacola = 'lendaria'` em desafio.
- Folha comum não dá sacola, para a sacola continuar especial; pode dar um `p` pequeno que a próxima missão usa.
- Tema do capítulo: regra em `$temaPorTitulo` ou o do grupo em `$temaPorGrupo`. Tema novo: acrescentar as 4 raridades em `$sacolas`.

## Formas

Engrenagem grande = marco, losango = chefe, hexágono = fim de trilha (sacola épica ou lendária), octógono = Museu, círculo = opcional. A legenda fica no capítulo "Comece aqui".

## Museu

Gerado sozinho pelo `missoes.ps1` a partir dos jars: Zoológico (ovos de bicho), Gourmet (tag `c:foods`), Cartógrafo (estruturas, variantes juntas e no máximo 8 por mod), Viajante (biomas) e Discoteca (tag `c:music_discs`). Uma missão por mod com até 12 tarefas. Não escrever missão de Museu à mão.
