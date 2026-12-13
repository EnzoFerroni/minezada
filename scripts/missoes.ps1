# Gera o livro de missoes (FTB Quests) em server-config/config/ftbquests/quests a partir da tabela abaixo.
# O servidor manda o livro para cada jogador; o progresso fica no mundo, nao aqui.
# Uso: powershell -ExecutionPolicy Bypass -File scripts/missoes.ps1 (Mac: pwsh scripts/missoes.ps1)
# Cada missao: t = titulo, d = texto (uma linha por item), e uma tarefa: item (id do item), dim (id da dimensao)
# mata (id do bicho), estrutura ou bioma (id do mundo), conquista (id da conquista, ex.: domar um bicho) ou nada (o jogador marca como feito). q = quantidade da
# tarefa (itens ou abates). p = premio (id do item) e n = quantidade. Cada missao depende da anterior
# do mesmo capitulo, a menos que solta = $true. Ids conferidos nos jars do pack (26/11).
# Extras: capitulo g = grupo (da lista $grupos) e sub = subtitulo; missao sub = subtitulo, marco = $true
# (engrenagem maior, 5x o XP da era e o item da era, ver $eraDe), opcional = $true (nao conta para completar o capitulo), xp = XP do premio
# (padrao 20, marco 100). depois = titulo (ou lista de titulos) de que a missao depende; sem depois, ela depende
# da anterior. O livro e desenhado em arvore a partir disso. Texto aceita cores do jogo (&e amarelo, &a verde, &b azul, &c vermelho, &l negrito,
# &r volta ao normal) e "{@pagebreak}" sozinho em uma linha para comecar outra pagina. mod = slug (ou lista) do mods.txt que a missao
# ensina, para missao sem id do mod (teclas, mecanicas); conta na cobertura em docs/missoes.md.
# livro = id de um livro do Patchouli (ex.: 'mysticalagriculture:guide'), com p = 'patchouli:guide_book': o premio vem como aquele livro.
# Este arquivo tem BOM (UTF-8): os textos podem ter acento.
# Recusa (e o CI falha) item sem nome ou modelo, titulo ou descricao vazia, titulo repetido, missao em cima de outra
# e linha de dependencia passando por cima de missao.
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$destino = Join-Path $root 'server-config/config/ftbquests/quests'

# Grupos da lateral do livro, nesta ordem.
$grupos = @(
    @{ t = 'Começo'; icone = 'minecraft:oak_sapling' }
    @{ t = 'Tecnologia'; icone = 'create:cogwheel' }
    @{ t = 'Dimensões'; icone = 'minecraft:ender_eye' }
    @{ t = 'Aventura'; icone = 'minecraft:iron_sword' }
)

# Premio por era do capitulo (1 madeira, 2 ferro, 3 diamante, 4 Nether, 5 End). Missao comum ganha o XP da era;
# marco ganha 5x o XP e, se nao tiver p proprio, escolhe um dos itens da era ($eraEscolha). Todo capitulo precisa estar na lista.
$eraXp = @{ 1 = 15; 2 = 30; 3 = 60; 4 = 100; 5 = 150 }
# Marco sem p proprio: o jogador escolhe 1 de 3 itens da era (premio "choice" do FTB Quests, tabela em reward_tables/).
$eraEscolha = @{
    1 = @(@('minecraft:bread', 16), @('minecraft:torch', 32), @('minecraft:leather', 8))
    2 = @(@('minecraft:iron_ingot', 8), @('minecraft:golden_carrot', 8), @('minecraft:experience_bottle', 8))
    3 = @(@('minecraft:diamond', 2), @('minecraft:ender_pearl', 4), @('minecraft:golden_apple', 2))
    4 = @(@('minecraft:netherite_scrap', 1), @('minecraft:blaze_rod', 6), @('minecraft:diamond', 4))
    5 = @(@('minecraft:diamond', 6), @('minecraft:totem_of_undying', 1), @('minecraft:enchanted_golden_apple', 1))
}
$eraNome = @{ 1 = 'Era da madeira'; 2 = 'Era do ferro'; 3 = 'Era do diamante'; 4 = 'Era do Nether'; 5 = 'Era do End' }
$eraDe = @{
    'Nunca joguei Minecraft' = 1; 'Primeiros passos' = 1; 'Jornada' = 1; 'Configurar o jogo' = 1; 'Jogar junto' = 1; 'Mochila e baús' = 1
    'Cozinha e fazenda' = 1; 'Construir' = 1; 'Decorar' = 1; 'Animais' = 1; 'Bichos do mundo' = 1; 'Utilidades' = 2; 'Explorar' = 1
    'Create 1: o básico' = 2; 'Create 2: primeiras máquinas' = 2; 'Create 3: era do latão' = 3; 'Create 4: fluidos e vapor' = 3
    'Create 5: trens' = 3; 'Create 6: logística' = 4; 'Create: ferramentas' = 3; 'Create: energia' = 3; 'Create: addons' = 3
    'Mekanism 1: começo' = 3; 'Mekanism 2: processar minério' = 3; 'Mekanism 3: avançado' = 4; 'Mekanism 4: geradores' = 4
    'Agricultura mística' = 3; 'Bichos em um bloco' = 2; 'Fornalhas' = 2
    'Dimensões' = 3; 'Aether' = 3; 'Twilight Forest' = 3; 'Undergarden' = 3; 'Espaço' = 5
    'Masmorras e tesouros' = 2; 'Pelo mundo' = 2; 'Grandes estruturas' = 3; 'Nether e End' = 4; 'Caçador de chefes' = 4
    'Volta ao mundo' = 3; 'Colecionador' = 4; 'Estrela da Minezada' = 5
}

$capitulos = @(
    @{ t = 'Nunca joguei Minecraft'; g = 'Começo'; icone = 'minecraft:grass_block'; sub = 'O básico do zero: andar, quebrar, fazer e sobreviver à primeira noite'; m = @(
        @{ t = 'Primeira vez?'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Este capítulo é para quem &enunca jogou&r. Cada missão ensina uma coisa e pede uma só.'
            ''
            'Já sabe jogar? Pule para o capítulo &aPrimeiros passos&r.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Andar e olhar'; depois = 'Primeira vez?'; d = @(
            '&eW A S D&r andam (frente, esquerda, trás, direita). O &emouse&r vira a câmera.'
            ''
            '&eEspaço&r pula. &eShift&r agacha (assim você não cai de beiradas). &eCtrl&r corre.'
            ''
            'Ande um pouco e clique em &aConcluir&r.'
        ) }
        @{ t = 'Quebrar e colocar'; depois = 'Andar e olhar'; d = @(
            '&eSegure o botão esquerdo&r do mouse em um bloco para quebrar. O bloco vira um item pequeno no chão: chegue perto e ele vai para você.'
            ''
            '&eBotão direito&r coloca o bloco que está na sua mão.'
            ''
            'A barra de baixo mostra o que você segura. Troque com os números &e1 a 9&r ou a rodinha do mouse.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Socar uma árvore'; depois = 'Quebrar e colocar'; d = @(
            'Tudo começa com &emadeira&r. Segure o botão esquerdo em um tronco de árvore até ele quebrar.'
            ''
            'Aperte &eE&r para abrir o &einventário&r. No quadradinho 2x2 de fabricação, ponha um tronco: vira &etábuas&r. Duas tábuas, uma em cima da outra, viram &egravetos&r.'
            ''
            'Objetivo: 4 gravetos.'
        ); item = 'minecraft:stick'; q = 4 }
        @{ t = 'Mesa de trabalho'; depois = 'Socar uma árvore'; d = @(
            'Quatro tábuas no quadradinho 2x2 fazem a &emesa de trabalho&r. Coloque no chão e clique com o botão direito: abre uma grade 3x3, com muito mais receitas.'
            ''
            'Não sabe a receita de algo? Mouse em cima do item na lista da direita e aperte &eR&r.'
            ''
            'Objetivo: fazer a mesa de trabalho.'
        ); item = 'minecraft:crafting_table' }
        @{ t = 'Primeira picareta'; depois = 'Mesa de trabalho'; d = @(
            'Na mesa: três tábuas em cima e dois gravetos no meio fazem a &epicareta de madeira&r.'
            ''
            'Picareta quebra pedra. Machado é melhor para madeira, pá para terra e areia.'
            ''
            'Objetivo: fazer a picareta de madeira.'
        ); item = 'minecraft:wooden_pickaxe'; p = 'minecraft:stick'; n = 4 }
        @{ t = 'Pedra'; depois = 'Primeira picareta'; d = @(
            'Cave um pouco para baixo com a picareta: embaixo da terra tem &epedra&r. Quebrada, ela vira &epedregulho&r.'
            ''
            'Objetivo: 16 pedregulhos.'
        ); item = 'minecraft:cobblestone'; q = 16 }
        @{ t = 'Ferramentas de pedra'; depois = 'Pedra'; d = @(
            'Troque as tábuas por pedregulho na receita: a &epicareta de pedra&r dura mais e quebra minério de ferro.'
            ''
            'Faça também uma &eespada&r de pedra. Ela vai ajudar à noite.'
            ''
            'Objetivo: fazer a picareta de pedra.'
        ); item = 'minecraft:stone_pickaxe' }
        @{ t = 'Fornalha'; depois = 'Pedra'; d = @(
            'Oito pedregulhos em volta da mesa (meio vazio) fazem a &efornalha&r. Ela cozinha comida e derrete minério.'
            ''
            'Em cima vai o que você quer cozinhar, embaixo o combustível (madeira, carvão).'
            ''
            'Objetivo: fazer a fornalha.'
        ); item = 'minecraft:furnace' }
        @{ t = 'Luz'; depois = 'Fornalha'; d = @(
            '&eCarvão&r (minério preto na pedra) mais um graveto fazem 4 &etochas&r. Sem carvão? Queime um tronco na fornalha: vira &ecarvão vegetal&r, que serve igual.'
            ''
            'Monstros nascem no &eescuro&r. Tochas em volta da casa deixam tudo mais seguro.'
            ''
            'Objetivo: 16 tochas.'
        ); item = 'minecraft:torch'; q = 16 }
        @{ t = 'Comida'; depois = 'Primeira vez?'; d = @(
            'A barra de &ecoxinhas&r embaixo é a fome. Com fome zerada, você perde vida.'
            ''
            'Carne de vaca, porco e galinha, cozida na fornalha, alimenta bem. Segure o botão direito com a comida na mão para comer.'
            ''
            'Objetivo: comer algo e clicar em &aConcluir&r.'
        ) }
        @{ t = 'Um baú'; depois = 'Mesa de trabalho'; d = @(
            'Oito tábuas em volta da mesa fazem um &ebaú&r. Guarde nele o que não cabe no inventário.'
            ''
            'Objetivo: fazer um baú.'
        ); item = 'minecraft:chest' }
        @{ t = 'Dormir'; depois = 'Luz'; marco = $true; sub = 'Pule a noite'; d = @(
            'A &ecama&r (3 lãs + 3 tábuas) pula a noite e marca onde você renasce. A lã sai das &eovelhas&r: bata nelas ou use uma tesoura.'
            ''
            'No Minezada, basta um jogador dormir para a noite passar para todos.'
            ''
            'Objetivo: dormir em uma cama.'
        ); conquista = 'minecraft:adventure/sleep_in_bed'; p = 'minecraft:bread'; n = 8 }
        @{ t = 'Ferro'; depois = 'Ferramentas de pedra'; d = @(
            'O &eminério de ferro&r tem pintinhas cor de pêssego. Quebre com picareta de pedra e derreta o ferro bruto na fornalha.'
            ''
            'Dica: segure a tecla &eao lado do 1&r enquanto quebra um minério para tirar o veio inteiro.'
            ''
            'Objetivo: 8 lingotes de ferro.'
        ); item = 'minecraft:iron_ingot'; q = 8 }
        @{ t = 'Equipado'; depois = @('Ferro', 'Dormir'); marco = $true; sub = 'Pronto para o resto do livro'; d = @(
            'Com ferro você faz &earmadura&r, &eescudo&r e ferramentas melhores. Você já sabe o básico!'
            ''
            'Agora siga o capítulo &aJornada&r: ele mostra o caminho pelas eras e os capítulos de cada mod.'
            ''
            'Objetivo: fazer uma picareta de ferro.'
        ); item = 'minecraft:iron_pickaxe'; p = 'minecraft:shield'; n = 1 }
    ) }
    @{ t = 'Primeiros passos'; g = 'Começo'; icone = 'minecraft:crafting_table'; sub = 'O que muda neste Minecraft e as teclas que ajudam'; m = @(
        @{ t = 'Bem-vindo ao Minezada'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Este é o &elivro de missões&r. Ele mostra o que fazer, explica cada mod e dá prêmios: toda missão dá &aXP&r e algumas dão itens.'
            ''
            'Abra quando quiser pelo &ebotão do livro&r no canto do inventário (tecla &eE&r).'
            ''
            '&eNunca jogou Minecraft?&r Comece pelo capítulo &aNunca joguei Minecraft&r, logo acima deste na lista.'
            ''
            'Cada bolinha é uma missão. Clique nela para ler. Quando você cumpre o pedido, ela fica verde e o prêmio aparece para pegar.'
            '{@pagebreak}'
            'Os capítulos ficam na &eesquerda&r, em grupos: &aComeço&r, &aTecnologia&r, &aDimensões&r e &aAventura&r.'
            ''
            'Não precisa seguir na ordem. Quer só construir e explorar? Tudo bem. As missões são um guia, não uma obrigação.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Receitas: R e U'; marco = $true; mod = @('jei'); depois = 'Bem-vindo ao Minezada'; sub = 'A tecla mais importante'; d = @(
            'O pack tem centenas de itens novos. Ninguém decora receita: use o &eJEI&r, a lista de itens na direita do inventário.'
            ''
            '&eR&r com o mouse em cima de um item: mostra &acomo fazer&r.'
            '&eU&r com o mouse em cima de um item: mostra &aonde ele é usado&r.'
            ''
            'A barra de busca embaixo da lista aceita nome em português ou inglês, e entende erro de digitação. Comece o texto com &e@&r para ver os itens de um mod (exemplo: &e@create&r).'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'O que é isso?'; mod = @('jade', 'jade-addons-forge'); depois = 'Bem-vindo ao Minezada'; sub = 'Jade'; d = @(
            'Mire em qualquer bloco ou bicho: o nome, o mod de onde ele vem e informações úteis aparecem no &etopo da tela&r.'
            ''
            'Serve para saber a vida de um bicho, quanto falta para uma planta crescer ou o que tem dentro de uma máquina.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Mesa de trabalho'; depois = 'Bem-vindo ao Minezada'; d = @(
            'O começo de sempre: junte madeira e faça uma &emesa de trabalho&r.'
            ''
            'Dica: segure a tecla &eao lado do 1&r (acento grave) enquanto quebra um tronco para derrubar a árvore inteira de uma vez. Funciona com minério também (&eFTB Ultimine&r).'
            ''
            'Objetivo: fazer a mesa de trabalho.'
        ); item = 'minecraft:crafting_table'; p = 'minecraft:bread'; n = 4 }
        @{ t = 'Mapa'; marco = $true; mod = @('xaeros-minimap', 'xaeros-world-map'); depois = 'Bem-vindo ao Minezada'; sub = 'Nunca mais se perca'; d = @(
            'O &eminimapa&r fica no canto da tela. A tecla &eM&r abre o mapa do mundo, com tudo que você já explorou.'
            ''
            'A tecla &eN&r cria um ponto marcado (waypoint) onde você está. Marque a sua casa!'
            ''
            'Outros jogadores aparecem no minimapa como cabecinhas.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Mochila'; depois = 'Mesa de trabalho'; d = @(
            'Faça uma &emochila&r: ela guarda muito mais que o inventário. Clique com o botão direito segurando ela, ou coloque nas costas e abra pela tecla &eB&r.'
            ''
            'Ela ganha &aupgrades&r: coletar itens do chão, separar o que você pega, alimentar você sozinha e ficar maior (ferro, ouro, diamante). Veja no JEI com &eU&r em cima da mochila.'
            ''
            'Objetivo: fazer a mochila.'
        ); item = 'sophisticatedbackpacks:backpack'; p = 'minecraft:leather'; n = 4 }
        @{ t = 'Waystone'; depois = 'Mesa de trabalho'; sub = 'Teleporte'; d = @(
            'Waystones são &epedras de teleporte&r. Elas aparecem nas vilas e pelo mundo.'
            ''
            'Clique em uma para &aativar&r. Depois, de qualquer waystone, você viaja para as que já ativou.'
            ''
            'Faça a sua e coloque perto de casa: assim você sempre volta rápido.'
            ''
            'Objetivo: fazer uma waystone.'
        ); item = 'waystones:waystone'; p = 'minecraft:ender_pearl'; n = 2 }
        @{ t = 'Se você morrer'; mod = @('corpse'); depois = 'Bem-vindo ao Minezada'; d = @(
            'Morreu? Seus itens &enão somem&r: ficam guardados em um &ecorpo&r no lugar da morte.'
            ''
            'Volte lá e clique no corpo para pegar tudo. O lugar aparece no mapa.'
            ''
            'Esqueceu onde foi? &eAlt + U&r mostra o histórico de mortes.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Cozinha'; depois = 'Mesa de trabalho'; d = @(
            '&eFarmer''s Delight&r traz panela, frigideira, tábua de corte e dezenas de comidas.'
            ''
            'Importante: cada comida &enova&r que você prova pela primeira vez dá &acorações extras de vida&r (Spice of Life). Variar a comida deixa você mais forte!'
            ''
            'O capítulo &eCozinha e fazenda&r explica tudo.'
            ''
            'Objetivo: fazer a panela de cozinha.'
        ); item = 'farmersdelight:cooking_pot'; p = 'minecraft:golden_carrot'; n = 4 }
        @{ t = 'Carregar baús e bichos'; mod = @('carry-on'); depois = 'Bem-vindo ao Minezada'; sub = 'Carry On'; opcional = $true; d = @(
            'Com as &emãos vazias&r, segure &eShift&r e clique com o botão direito em um baú: você carrega ele inteiro, com os itens dentro.'
            ''
            'Funciona com bichos também. Ótimo para mudar de casa.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Avisar os amigos'; mod = @('ping-wheel'); depois = 'Mapa'; sub = 'Ping Wheel'; opcional = $true; d = @(
            'Clique com o &ebotão do meio do mouse&r para marcar um ponto que todos veem: "olha aqui", "perigo", "vem cá".'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Jogo lento?'; depois = 'Bem-vindo ao Minezada'; sub = 'Perfis de gráfico'; opcional = $true; d = @(
            'Em &eOpções > Perfis&r tem 7 perfis prontos: do &e1 - Mínimo&r (computador fraco) ao &e7 - Ultra&r (com shader).'
            ''
            'Clique em um e ele muda tudo na hora. Não use &cSalvar&r nem &cCriar perfil&r: pode fechar o jogo.'
            ''
            'Tecla &eK&r liga e desliga o shader.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Achar uma tecla'; mod = @('controlling'); depois = 'Bem-vindo ao Minezada'; sub = 'Controles'; opcional = $true; d = @(
            'Em &eOpções > Controles > Teclas&r tem uma &abusca&r: digite o nome da ação (ou do mod) para ver e trocar a tecla.'
            ''
            'Tecla em vermelho está em conflito com outra.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Para que serve?'; marco = $true; mod = @('item-descriptions'); depois = 'Bem-vindo ao Minezada'; sub = 'Item Descriptions'; d = @(
            'Achou um item, bloco ou bicho e não sabe para que serve? Passe o mouse nele e segure &eCtrl&r: aparece uma explicação curta.'
            ''
            'Para a receita, aperte &eR&r no mesmo item (JEI).'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Um livro para todos'; depois = 'Para que serve?'; sub = 'Tomo Akáshico'; opcional = $true; d = @(
            'Muitos mods têm um &elivro de guia&r. Em vez de carregar todos, faça o &eTomo Akáshico&r (livro + estante) e junte os livros nele na mesa de trabalho.'
            ''
            'Objetivo: fazer o Tomo Akáshico.'
        ); item = 'akashictome:tome' }
    ) }
    @{ t = 'Jornada'; g = 'Começo'; icone = 'minecraft:filled_map'; sub = 'Um caminho sugerido pelo pack inteiro'; m = @(
        @{ t = 'O caminho'; marco = $true; sub = 'Comece por aqui se não sabe para onde ir'; d = @(
            'Este capítulo é a &elinha principal&r: as eras do Minecraft, da madeira ao End.'
            ''
            'Cada era mostra ao lado os &acapítulos que fazem sentido nela&r. Clique em um desses ícones para ir direto para o começo do capítulo.'
            '{@pagebreak}'
            'Nada fica trancado: todos os capítulos estão abertos desde o começo. A Jornada só diz &e"isso fica mais fácil agora"&r.'
            ''
            'Joga em grupo? Cada um pode seguir uma era diferente e trocar o que achar.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Era da madeira'; marco = $true; sub = 'Ferramentas, comida e um lugar para guardar'; d = @(
            'Picareta de madeira na mão, o mundo abre. Nesta era vale ver:'
            ''
            '&aMochila e baús&r para não perder tempo com inventário cheio, &aConstruir&r para a primeira casa, &aCozinha e fazenda&r para comer bem e &aAnimais&r para conhecer os bichos novos.'
            ''
            'Objetivo: 1 picareta de madeira.'
        ); item = 'minecraft:wooden_pickaxe' }
        @{ t = '> Mochila e baús'; link = 'Mochila e baús > Mochila'; depois = 'Era da madeira' }
        @{ t = '> Construir'; link = 'Construir > Varinha de construção'; depois = 'Era da madeira' }
        @{ t = '> Cozinha e fazenda'; link = 'Cozinha e fazenda > Variedade dá vida'; depois = 'Era da madeira' }
        @{ t = '> Animais'; link = 'Animais > Dicionário animal'; depois = 'Era da madeira' }
        @{ t = 'Era da pedra'; depois = 'Era da madeira'; sub = 'Minerar e sair por aí'; d = @(
            'Com pedra você já minera de verdade. Segure a tecla &eao lado do 1&r para quebrar um veio inteiro.'
            ''
            'Bom momento para &aUtilidades&r (ferramentas que poupam tempo), &aExplorar&r (bússolas que acham biomas e estruturas) e &aDecorar&r.'
            ''
            'Objetivo: 1 picareta de pedra.'
        ); item = 'minecraft:stone_pickaxe' }
        @{ t = '> Utilidades'; link = 'Utilidades > Minerar em bloco'; depois = 'Era da pedra' }
        @{ t = '> Explorar'; link = 'Explorar > Pé na estrada'; depois = 'Era da pedra' }
        @{ t = '> Decorar'; link = 'Decorar > Casa com cara de casa'; depois = 'Era da pedra' }
        @{ t = 'Era do ferro'; marco = $true; depois = 'Era da pedra'; sub = 'Primeiras máquinas'; d = @(
            'Ferro é a porta da tecnologia. O &aCreate&r começa aqui: engrenagens, rotação e máquinas que você vê funcionando.'
            ''
            'Também é hora de &aFornalhas&r melhores, de procurar &aBichos do mundo&r e de abrir os primeiros baús de &aMasmorras e tesouros&r.'
            ''
            'Objetivo: 1 picareta de ferro.'
        ); item = 'minecraft:iron_pickaxe'; p = 'minecraft:iron_ingot'; n = 4 }
        @{ t = '> Create'; link = 'Create 1: o básico > O que é o Create'; depois = 'Era do ferro' }
        @{ t = '> Fornalhas'; link = 'Fornalhas > Fornalha de ferro'; depois = 'Era do ferro' }
        @{ t = '> Bichos do mundo'; link = 'Bichos do mundo > Safári'; depois = 'Era do ferro' }
        @{ t = '> Masmorras'; link = 'Masmorras e tesouros > Baú só seu'; depois = 'Era do ferro' }
        @{ t = 'Era do latão'; depois = 'Era do ferro'; sub = 'Máquinas que se ajudam'; d = @(
            'Latão (cobre + zinco no misturador do Create) abre as máquinas espertas.'
            ''
            'Com ele: o &aCreate 3&r, a &aenergia elétrica do Create&r, as sementes de minério da &aAgricultura mística&r e viagens pelas vilas novas em &aPelo mundo&r.'
            ''
            'Objetivo: 8 barras de latão.'
        ); item = 'create:brass_ingot'; q = 8 }
        @{ t = '> Create 3'; link = 'Create 3: era do latão > Bacia'; depois = 'Era do latão' }
        @{ t = '> Create: energia'; link = 'Create: energia > Giro vira energia'; depois = 'Era do latão' }
        @{ t = '> Agricultura mística'; link = 'Agricultura mística > Minério que se planta'; depois = 'Era do latão' }
        @{ t = '> Pelo mundo'; link = 'Pelo mundo > Viajante'; depois = 'Era do latão' }
        @{ t = 'Era do diamante'; marco = $true; depois = 'Era do latão'; sub = 'Ficar forte'; d = @(
            'Diamante é a hora de pensar grande: o &aMekanism&r (máquinas elétricas que multiplicam minério), as &aDimensões&r e as &aGrandes estruturas&r cheias de inimigos.'
            ''
            'Objetivo: 1 picareta de diamante.'
        ); item = 'minecraft:diamond_pickaxe'; p = 'minecraft:diamond'; n = 2 }
        @{ t = '> Mekanism'; link = 'Mekanism 1: começo > O que é o Mekanism'; depois = 'Era do diamante' }
        @{ t = '> Dimensões'; link = 'Dimensões > Além do mundo normal'; depois = 'Era do diamante' }
        @{ t = '> Grandes estruturas'; link = 'Grandes estruturas > Estruturas gigantes'; depois = 'Era do diamante' }
        @{ t = 'Nether'; depois = 'Era do diamante'; sub = 'O mundo de fogo'; d = @(
            'No Nether você acha blaze, quartzo e fortalezas. Vale ver &aNether e End&r, a segunda parte do &aMekanism&r (minério em dobro e em triplo) e os &afluidos do Create&r (lava e vapor).'
            ''
            'Objetivo: entrar no Nether.'
        ); dim = 'minecraft:the_nether' }
        @{ t = '> Nether e End'; link = 'Nether e End > Fortaleza do Nether'; depois = 'Nether' }
        @{ t = '> Mekanism 2'; link = 'Mekanism 2: processar minério > Nível 1: dobrar'; depois = 'Nether' }
        @{ t = '> Create 4'; link = 'Create 4: fluidos e vapor > Canos'; depois = 'Nether' }
        @{ t = 'Outros mundos'; depois = 'Nether'; sub = 'Céu, floresta, subsolo e estrelas'; d = @(
            'O pack tem várias dimensões novas. Cada uma tem bichos, chefes e itens só dela.'
            ''
            'O &aAether&r fica no céu, a &aTwilight Forest&r é uma floresta mágica cheia de chefes, o &aUndergarden&r fica embaixo do mundo e o &aOtherside&r fica escondido nas cidades antigas.'
            ''
            'Objetivo: entrar no Aether.'
        ); dim = 'aether:the_aether' }
        @{ t = '> Aether'; link = 'Aether > Chegar no Aether'; depois = 'Outros mundos' }
        @{ t = '> Twilight Forest'; link = 'Twilight Forest > Entrar no crepúsculo'; depois = 'Outros mundos' }
        @{ t = '> Undergarden'; link = 'Undergarden > Catalisador'; depois = 'Outros mundos' }
        @{ t = '> Otherside'; link = 'Dimensões > Otherside'; depois = 'Outros mundos' }
        @{ t = 'Era da automação'; depois = 'Nether'; sub = 'A base trabalha sozinha'; d = @(
            'Mecanismo de precisão na mão, dá para automatizar quase tudo: &atrens&r que levam carga, &alogística&r que separa os itens e o &aMekanism avançado&r.'
            ''
            'Objetivo: 4 mecanismos de precisão.'
        ); item = 'create:precision_mechanism'; q = 4 }
        @{ t = '> Create 5'; link = 'Create 5: trens > Trilhos'; depois = 'Era da automação' }
        @{ t = '> Create 6'; link = 'Create 6: logística > Ligação de redstone'; depois = 'Era da automação' }
        @{ t = '> Mekanism 3'; link = 'Mekanism 3: avançado > Circuito avançado'; depois = 'Era da automação' }
        @{ t = 'End'; marco = $true; depois = @('Outros mundos', 'Era da automação'); sub = 'O fim do jogo normal'; d = @(
            'Chegou no End? O jogo normal acaba aqui, o Minezada não.'
            ''
            'Ainda tem o &aEspaço&r (foguetes e planetas), o &aCaçador de chefes&r, o &aColecionador&r e a &aVolta ao mundo&r por todos os biomas.'
            ''
            'Objetivo: entrar no End.'
        ); dim = 'minecraft:the_end' }
        @{ t = '> Espaço'; link = 'Espaço > Gerador a carvão'; depois = 'End' }
        @{ t = '> Caçador de chefes'; link = 'Caçador de chefes > Armado até os dentes'; depois = 'End' }
        @{ t = '> Colecionador'; link = 'Colecionador > Montinho de diamante'; depois = 'End' }
        @{ t = '> Volta ao mundo'; link = 'Volta ao mundo > Mundo novo'; depois = 'End' }
        @{ t = 'Lenda do Minezada'; marco = $true; depois = 'End'; sub = 'Fim da Jornada'; d = @(
            'Derrote o &5dragão do End&r. Você atravessou todas as eras!'
            ''
            'Agora é escolher um capítulo e ir até o fim dele. Boa sorte.'
            ''
            'Objetivo: derrotar o dragão do End.'
        ); mata = 'minecraft:ender_dragon'; p = 'minecraft:nether_star'; xp = 500 }
    ) }
    @{ t = 'Estrela da Minezada'; g = 'Começo'; icone = 'minecraft:nether_star'; sub = 'A meta do livro: um item-chave de cada caminho'; m = @(
        @{ t = 'A Estrela'; marco = $true; sub = 'Leia antes'; d = @(
            'A &eEstrela da Minezada&r é a meta final do livro. Para ganhar, junte &eum item-chave de cada caminho&r: tecnologia, animais, dimensões e aventura.'
            ''
            'São três trilhas: &etecnologia&r, &edimensões&r e &eaventura&r, com três itens cada. Cada item diz de qual capítulo ele vem. Faça os capítulos na ordem que quiser e volte aqui para entregar.'
            ''
            'Jogando em grupo, cada amigo pode buscar uma parte. Não sabe fazer um item? Aperte &eR&r nele para ver a receita no JEI.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Mecanismo de precisão'; depois = 'A Estrela'; d = @(
            'Vem do capítulo &aCreate 3: era do latão&r.'
            ''
            'Objetivo: 1 item.'
        ); item = 'create:precision_mechanism' }
        @{ t = 'Cronograma de trem'; d = @(
            'Vem do capítulo &aCreate 5: trens&r.'
            ''
            'Objetivo: 1 item.'
        ); item = 'create:schedule' }
        @{ t = 'Câmara de injeção'; d = @(
            'Vem do capítulo &aMekanism 2: processar minério&r.'
            ''
            'Objetivo: 1 item.'
        ); item = 'mekanism:chemical_injection_chamber' }
        @{ t = 'Parte da tecnologia'; d = @(
            'Você entregou os três itens desta parte.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Martelo do Aether'; depois = 'A Estrela'; d = @(
            'Vem do capítulo &aAether&r.'
            ''
            'Objetivo: 1 item.'
        ); item = 'aether:hammer_of_kingbdogz' }
        @{ t = 'Mesa de desfazer'; d = @(
            'Vem do capítulo &aTwilight Forest&r.'
            ''
            'Objetivo: 1 item.'
        ); item = 'twilightforest:uncrafting_table' }
        @{ t = 'Infusor do Undergarden'; d = @(
            'Vem do capítulo &aUndergarden&r.'
            ''
            'Objetivo: 1 item.'
        ); item = 'undergarden:infuser' }
        @{ t = 'Parte das dimensões'; d = @(
            'Você entregou os três itens desta parte.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Livro dos bichos'; depois = 'A Estrela'; d = @(
            'Vem do capítulo &aAnimais&r.'
            ''
            'Objetivo: 1 item.'
        ); item = 'alexsmobs:animal_dictionary' }
        @{ t = 'Asas do End'; d = @(
            'Vem do capítulo &aNether e End&r.'
            ''
            'Objetivo: 1 item.'
        ); item = 'minecraft:elytra' }
        @{ t = 'Traje espacial'; d = @(
            'Vem do capítulo &aEspaço&r.'
            ''
            'Objetivo: 1 item.'
        ); item = 'ad_astra:netherite_space_suit' }
        @{ t = 'Parte da aventura'; d = @(
            'Você entregou os três itens desta parte.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Estrela da Minezada'; depois = @('Parte da tecnologia', 'Parte das dimensões', 'Parte da aventura'); marco = $true; xp = 1000; sub = 'Você zerou o Minezada'; d = @(
            'Você passou por todos os caminhos do pack. Parabéns!'
            ''
            'Você ganhou a &eEstrela da Minezada&r.'
            ''
            'Clique em &aConcluir&r para receber a estrela.'
        ); p = 'minecraft:nether_star'; n = 1 }
    ) }
    @{ t = 'Configurar o jogo'; g = 'Começo'; icone = 'minecraft:comparator'; sub = 'Deixe o jogo do seu jeito: gráfico, mapa, teclas e pacotes'; m = @(
        @{ t = 'Do seu jeito'; marco = $true; sub = 'Nada aqui é obrigatório'; d = @(
            'O pack já vem configurado para funcionar bem. Este capítulo mostra &aonde mudar cada coisa&r, se você quiser.'
            ''
            'Clique em &aConcluir&r em cada missão depois de olhar a opção.'
        ) }
        @{ t = 'Perfis de gráfico'; marco = $true; mod = @('options-profiles'); depois = 'Do seu jeito'; sub = 'Opções > Perfis'; d = @(
            'Em &eOpções > Perfis&r tem 7 perfis prontos, iguais no PC e no Mac:'
            ''
            '&a1 - Mínimo&r e &a2 - Leve&r para computador fraco, &a3 - Médio&r e &a4 - Alto&r para o dia a dia, &a5 - Shader Leve&r, &a6 - Shader&r e &a7 - Ultra&r para quem tem placa boa.'
            ''
            'Escolha um e mude o que quiser por cima. Jogo travando? Volte para o 1.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Shaders'; mod = @('iris', 'complementary-reimagined', 'bsl-shaders', 'photon-shader', 'bliss-shader', 'makeup-ultra-fast-shaders'); depois = 'Perfis de gráfico'; sub = 'Luz e sombra de cinema'; d = @(
            'Shaders deixam o jogo muito mais bonito e pesam bastante. Vêm desligados.'
            ''
            'Tecla &eK&r liga e desliga. Para trocar: &eOpções > Vídeo > Shader Packs&r.'
            ''
            'Vêm cinco: &aComplementary&r (o padrão, bonito e leve), &aBSL&r, &aPhoton&r, &aBliss&r e &aMakeUp&r (o mais leve). No Mac use os perfis 5 e 6.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Pacotes de recursos'; marco = $true; mod = @('fresh-animations', 'fresh-animations-extensions', '3d-crops', 'better-leaves', 'low-on-fire'); depois = 'Do seu jeito'; sub = 'Opções > Pacotes de recursos'; d = @(
            'Pacotes de recursos mudam a aparência sem mudar o jogo. Vários já vêm ligados: bichos animados (&aFresh Animations&r), plantações em 3D, folhas mais cheias e fogo menor na tela.'
            ''
            'Em &eOpções > Pacotes de recursos&r você liga, desliga e muda a ordem (o de cima ganha).'
            ''
            'Folhas cheias pesam em computador fraco: desligar ajuda.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Modo patinho'; depois = 'Pacotes de recursos'; sub = 'Um pacote só nosso'; opcional = $true; d = @(
            'O &eModo patinho&r é um pacote feito para o Minezada: as &aáguas-vivas viram patinhos de borracha&r e as águas-vivas de pente viram &abolinhas rosa felizes&r.'
            ''
            'Vem desligado. Ligue em &eOpções > Pacotes de recursos&r, passando o &eModo patinho&r para a direita.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Datapacks'; mod = @('bubblellaneous'); depois = 'Do seu jeito'; sub = 'Conteúdo que vem pelo servidor'; d = @(
            'Um &edatapack&r muda o jogo pelo servidor, sem mod. O pack tem o &aBubblellaneous&r: móveis, comidas e blocos variados.'
            ''
            'Ele carrega sozinho, no servidor e no mundo sozinho, e o pacote de recursos dele já vem ligado. Procure &e@bubblellaneous&r no JEI para ver tudo.'
            ''
            'Para ver os datapacks de um mundo, digite &e/datapack list&r.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Minimapa do seu jeito'; marco = $true; mod = @('xaeros-minimap'); depois = 'Do seu jeito'; sub = 'Tecla Y'; d = @(
            'O minimapa vem simples: só mostra os outros jogadores, com a cabeça de cada um.'
            ''
            'Tecla &eY&r abre as opções dele: tamanho, posição, formato, informações embaixo (coordenadas, bioma, hora).'
            ''
            'Quer ver bichos e monstros também? Em &eY > Radar de entidades&r ligue as categorias que quiser.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Mapa grande e marcadores'; mod = @('xaeros-world-map'); depois = 'Minimapa do seu jeito'; d = @(
            'Tecla &eM&r abre o mapa do mundo. Botão direito nele cria marcadores e teleporta para waystones ativadas.'
            ''
            'Tecla &eN&r marca onde você está. Quando você morre, um marcador mostra onde ficaram as coisas.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Teclas'; marco = $true; mod = @('controlling'); depois = 'Do seu jeito'; sub = 'Opções > Controles'; d = @(
            'Muitos mods usam teclas. Em &eOpções > Controles > Teclas&r tem busca por nome ou pela própria tecla.'
            ''
            'O pack já tirou os conflitos: a ação mais usada fica na tecla sozinha e as outras com &eAlt&r ou &eShift&r.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Ver mais longe'; mod = @('distanthorizons'); depois = 'Perfis de gráfico'; sub = 'Distant Horizons'; opcional = $true; d = @(
            'O &aDistant Horizons&r desenha montanhas lá no horizonte. É opcional: o instalador pergunta na primeira vez.'
            ''
            'No PC fica bonito com shader. &cNo Mac fica desligado&r: ele fecha o jogo e impede os shaders.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Opções de cada mod'; depois = 'Do seu jeito'; sub = 'Opções > Mods'; d = @(
            'Quase todo mod tem opções. No menu, &eMods&r lista todos; escolha um e clique em &eConfig&r.'
            ''
            'Mudou algo e ficou estranho? Rode o comando de instalar de novo: ele volta o que o pack precisa.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Tudo que existe'; mod = @('completionists-index'); depois = 'Opções de cada mod'; sub = "Completionist's Index"; d = @(
            'O botão do &eCompletionist''s Index&r no inventário mostra todos os itens do jogo e dos mods, marca o que você já pegou e quanto falta de cada mod.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Mundo sozinho'; depois = 'Do seu jeito'; sub = 'Treinar sem o servidor'; d = @(
            'Este livro também funciona em &emundo sozinho&r (Um jogador). O progresso é de cada mundo: o do servidor não mistura com o seu.'
            ''
            'Bom para testar uma máquina antes de construir no servidor.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Informações na tela'; mod = @('bocchud'); depois = 'Do seu jeito'; sub = 'BoccHUD'; d = @(
            'O &eBoccHUD&r escreve no canto da tela coordenadas, direção, bioma, hora e o que mais você quiser.'
            ''
            'Aperte &eH&r para ligar e desligar. Segure &eH&r e aperte &eC&r para escolher o que aparece.'
            ''
            'Ligue as informações e escolha pelo menos uma.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Câmera no ombro'; mod = @('shoulder-surfing-reloaded'); depois = 'Do seu jeito'; sub = 'Shoulder Surfing'; d = @(
            'Aperte &eF5&r: a câmera em terceira pessoa fica &apor cima do ombro&r, boa para construir e lutar.'
            ''
            'Segure o &ebotão lateral do mouse&r para olhar em volta enquanto anda.'
            ''
            'Teste a câmera.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Descrição dos itens'; mod = @('legendary-tooltips', 'item-borders'); depois = 'Do seu jeito'; sub = 'Cor da raridade'; d = @(
            'Passe o mouse em um item: a moldura da descrição e a borda do espaço no inventário mudam de cor conforme a &araridade&r.'
            ''
            'Branco é comum, amarelo é incomum, azul é raro e roxo é épico.'
            ''
            'Ache um item de borda colorida.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Estatísticas'; mod = @('better-stats'); depois = 'Do seu jeito'; sub = 'Better Stats'; d = @(
            'Na pausa (&eEsc&r), o botão &eEstatísticas&r abre uma tela mais completa: blocos quebrados, bichos mortos, distância andada e muito mais.'
            ''
            'Tem busca e filtro para achar o número que você quer.'
            ''
            'Abra a tela de estatísticas.'
            ''
            'Clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Jogar junto'; g = 'Começo'; icone = 'minecraft:player_head'; sub = 'Terreno protegido, grupo com os amigos e emotes'; m = @(
        @{ t = 'Servidor de amigos'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O Minezada é um mundo dividido com os amigos. Estas missões mostram como proteger o que é seu, jogar em grupo e se divertir junto.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Seu terreno'; marco = $true; mod = @('open-parties-and-claims'); depois = 'Servidor de amigos'; sub = 'Open Parties and Claims'; d = @(
            'Proteja a sua casa: tecla &e,&r (vírgula) abre o menu. Em &aÁreas&r você marca pedaços do mapa (chunks) como seus.'
            ''
            'Ninguém fora do seu grupo quebra blocos, abre baús ou mexe nos bichos dentro da área. As áreas aparecem no mapa (tecla &eM&r).'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Grupo com os amigos'; marco = $true; sub = 'Jogar em grupo'; mod = @('open-parties-and-claims'); depois = 'Seu terreno'; d = @(
            'No mesmo menu (&e,&r), crie um &egrupo&r e convide os amigos. Quem está no grupo pode construir nas áreas de todos.'
            ''
            'Os amigos do grupo aparecem no minimapa e no mapa grande.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Emotes'; marco = $true; mod = @('emotecraft'); depois = 'Servidor de amigos'; sub = 'Emotecraft'; d = @(
            'Tecla &e.&r (ponto) abre a roda de emotes: acenar, dançar, comemorar. Todo mundo por perto vê.'
            ''
            'Em &eOpções > Emotecraft&r dá para escolher quais emotes ficam na roda.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Marcar um lugar'; mod = @('ping-wheel'); depois = 'Servidor de amigos'; opcional = $true; d = @(
            'Clique com o &ebotão do meio&r do mouse para marcar um ponto na tela de todos: bom para mostrar minério, bicho ou caminho.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Desmaiado, não morto'; depois = 'Servidor de amigos'; mod = @('hardcore-revival'); sub = 'Hardcore Revival'; d = @(
            'Quando a vida acaba, você &edesmaia&r em vez de morrer na hora.'
            ''
            'Um amigo tem um tempo para chegar perto e &asegurar o botão direito&r em você para te levantar. Sozinho, dá para clicar em &eAceitar o destino&r.'
            ''
            'Clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Create 1: o básico'; g = 'Tecnologia'; icone = 'create:cogwheel'; sub = 'Máquinas que funcionam com rotação'; m = @(
        @{ t = 'O que é o Create'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O &eCreate&r é um mod de máquinas que funcionam com &erotação&r, como um moinho de verdade.'
            'Algo gira (água, vento, vapor), &eeixos&r e &eengrenagens&r levam o giro e as máquinas trabalham sozinhas.'
            ''
            'Dica de ouro: segure &eW&r com o mouse em cima de qualquer item do Create. Abre o &aPonder&r, uma animação que mostra como ele funciona.'
            ''
            '&7Clique em Concluir quando tiver aberto um Ponder.'
        ) }
        @{ t = 'Zinco'; depois = 'O que é o Create'; d = @(
            'O &ezinco&r é o minério novo do Create. Aparece em cavernas, mais fundo, como blocos verde-claros.'
            'Derreta o minério bruto na fornalha para ter lingotes.'
        ); item = 'create:zinc_ingot'; q = 4 }
        @{ t = 'Liga de andesito'; depois = 'O que é o Create'; marco = $true; d = @(
            'A &eliga de andesito&r é o material de quase tudo no começo.'
            'Feita com &eandesito&r e &epepitas de ferro&r (ou de zinco). Veja a receita no JEI com &eR&r.'
        ); item = 'create:andesite_alloy'; q = 16; p = 'create:andesite_alloy'; n = 16 }
        @{ t = 'Chave inglesa'; depois = 'Liga de andesito'; d = @(
            'A &echave inglesa&r é a ferramenta do Create.'
            '&eBotão direito&r: gira o bloco. &eShift + botão direito&r: pega a máquina de volta na hora, sem quebrar.'
        ); item = 'create:wrench' }
        @{ t = 'Revestimento de andesito'; depois = 'Liga de andesito'; d = @(
            'Clique com a liga de andesito em um &etronco descascado&r. Ele vira &erevestimento&r, a base de várias máquinas.'
        ); item = 'create:andesite_casing'; q = 4 }
        @{ t = 'Eixos'; depois = 'Liga de andesito'; d = @(
            'O &eeixo&r leva a rotação em linha reta. Encaixe um atrás do outro.'
        ); item = 'create:shaft'; q = 8 }
        @{ t = 'Engrenagens'; depois = 'Eixos'; d = @(
            '&eEngrenagens&r passam o giro para os lados. Duas encostadas giram em sentidos opostos.'
            ''
            'Engrenagem &egrande&r com a &epequena&r muda a velocidade: da pequena para a grande &adiminui&r, da grande para a pequena &aaumenta&r.'
        ); item = 'create:cogwheel'; q = 4 }
        @{ t = 'Engrenagem grande'; depois = 'Engrenagens'; d = @(
            'Faz curvas e muda a velocidade junto com a pequena.'
        ); item = 'create:large_cogwheel'; q = 2 }
        @{ t = 'Caixa de engrenagens'; depois = 'Engrenagens'; d = @(
            'A &ecaixa de engrenagens&r faz curvas de 90 graus em pouco espaço.'
        ); item = 'create:gearbox' }
        @{ t = 'Manivela'; depois = 'Eixos'; d = @(
            'A &emanivela&r gira as máquinas com a mão. Boa para testar. Cansa: gasta fome.'
        ); item = 'create:hand_crank' }
        @{ t = 'Roda d''água'; depois = 'Eixos'; marco = $true; sub = 'Primeira fonte de força'; d = @(
            'Coloque a &eroda d''água&r encostada em &eágua corrente&r: a água empurra a roda e ela gira o eixo.'
            'Mais rodas no mesmo eixo, mais força. A &eroda d''água grande&r dá ainda mais.'
        ); item = 'create:water_wheel'; p = 'create:shaft'; n = 8 }
        @{ t = 'Óculos de engenheiro'; depois = 'Roda d''água'; d = @(
            'Com os &eóculos&r na cabeça você olha uma máquina e vê a &evelocidade&r e o &eesforço&r dela.'
        ); item = 'create:goggles' }
        @{ t = 'Stress'; depois = 'Óculos de engenheiro'; marco = $true; sub = 'Por que a máquina parou?'; d = @(
            'Cada máquina gasta &eesforço&r (SU). Cada fonte de giro aguenta um tanto de SU.'
            'Passou do limite, &ctudo para&r. Coloque mais fontes ou baixe a velocidade.'
            ''
            'O &emedidor de stress&r mostra quanto da rede está em uso; o &evelocímetro&r mostra a velocidade.'
        ); item = 'create:stressometer' }
        @{ t = 'Embreagem e câmbio'; depois = 'Stress'; opcional = $true; d = @(
            '&eEmbreagem&r: com sinal de redstone, corta o giro.'
            '&eCâmbio&r: com sinal de redstone, inverte o sentido.'
        ); item = 'create:clutch' }
        @{ t = 'Correia'; depois = 'Stress'; opcional = $true; d = @(
            'A &ecaixa de correia&r leva o giro para os lados sem engrenagem. A versão ajustável muda a velocidade com redstone.'
        ); item = 'create:encased_chain_drive'; q = 2 }
    ) }
    @{ t = 'Create 2: primeiras máquinas'; g = 'Tecnologia'; icone = 'create:mechanical_press'; sub = 'Esteiras, prensa, moedor e ventilador'; m = @(
        @{ t = 'Depósito'; d = @(
            'O &edepósito&r segura itens embaixo das máquinas, como uma mesa. Clique para pôr e tirar.'
        ); item = 'create:depot' }
        @{ t = 'Prensa'; depois = 'Depósito'; marco = $true; d = @(
            'A &eprensa&r em cima de um depósito (ou esteira) amassa &elingotes em chapas&r.'
            'Precisa de giro. Chapas aparecem em muitas receitas.'
        ); item = 'create:mechanical_press' }
        @{ t = 'Chapa de ferro'; depois = 'Prensa'; d = @(
            'Faça suas primeiras &echapas de ferro&r com a prensa.'
        ); item = 'create:iron_sheet'; q = 16; p = 'minecraft:iron_ingot'; n = 16 }
        @{ t = 'Chapa de ouro'; depois = 'Chapa de ferro'; opcional = $true; d = @(
            'A chapa de ouro serve no &emecanismo de precisão&r, lá na era do latão.'
        ); item = 'create:golden_sheet'; q = 4 }
        @{ t = 'Esteira'; depois = 'Depósito'; marco = $true; d = @(
            'A &eesteira&r é feita de &ealga seca&r. Clique em um eixo e depois em outro, na mesma linha: a esteira liga os dois.'
            'Ela leva itens de uma máquina para outra e também passa o giro.'
        ); item = 'create:belt_connector'; q = 4 }
        @{ t = 'Funil e calha'; depois = 'Esteira'; d = @(
            'O &efunil&r põe e tira itens de esteiras e baús.'
            'A &ecalha&r é um cano de itens para cima e para baixo.'
        ); item = 'create:andesite_funnel'; q = 2 }
        @{ t = 'Moedor'; depois = 'Prensa'; d = @(
            'O &emoedor&r faz farinha de trigo, cascalho de pedregulho, corante de flores.'
            'Ponha itens por cima, pegue o resultado com a mão ou com um funil.'
        ); item = 'create:millstone' }
        @{ t = 'Ventilador'; depois = 'Moedor'; marco = $true; sub = 'Cozinhar, assar e lavar em massa'; d = @(
            'O &eventilador&r sopra itens. O que estiver no vento passa por um processo:'
            '&eágua&r na frente: lava (cascalho dá pepitas, minério moído dá extra).'
            '&efogo&r ou fogueira: cozinha comida.'
            '&elava&r: derrete, como uma fornalha.'
            '&efogo de alma&r: assombra (itens novos, veja no JEI).'
        ); item = 'create:encased_fan' }
        @{ t = 'Massa e pão'; depois = 'Ventilador'; opcional = $true; d = @(
            'Farinha do moedor com água dá &emassa&r. O ventilador com fogo vira pão. Uma fazenda de pão sem tocar em nada.'
        ); item = 'create:dough'; q = 8 }
        @{ t = 'Serra'; depois = 'Esteira'; d = @(
            'A &eserra&r corta tronco em tábuas no caminho da esteira. Em uma estrutura que anda, derruba árvores.'
        ); item = 'create:mechanical_saw' }
        @{ t = 'Broca'; depois = 'Prensa'; d = @(
            'A &ebroca&r quebra o bloco da frente. Junto de rolamentos e pistões vira uma máquina de minerar.'
        ); item = 'create:mechanical_drill' }
        @{ t = 'Moinho de vento'; depois = 'Prensa'; marco = $true; sub = 'Força sem água'; d = @(
            'O &erolamento de moinho&r com &evelas&r (ou lã) colados nele gira sem água.'
            'Mais velas, mais força. Clique no rolamento com a mão vazia para montar.'
        ); item = 'create:windmill_bearing'; p = 'create:white_sail'; n = 16 }
        @{ t = 'Cola'; depois = 'Moinho de vento'; d = @(
            'A &esuper cola&r junta blocos para eles se moverem juntos. Clique em dois cantos para colar a área.'
        ); item = 'create:super_glue' }
        @{ t = 'Pistão mecânico'; depois = 'Cola'; d = @(
            'Empurra uma estrutura inteira para a frente e para trás. Use &eextensões de pistão&r para ir mais longe.'
        ); item = 'create:mechanical_piston' }
        @{ t = 'Rolamento mecânico'; depois = 'Cola'; d = @(
            'Gira uma estrutura inteira: roda-gigante, porta, ponte levadiça.'
        ); item = 'create:mechanical_bearing' }
        @{ t = 'Colheitadeira'; depois = 'Rolamento mecânico'; d = @(
            'A &ecolheitadeira&r em uma estrutura que anda colhe plantações e replanta.'
            'Faça uma fazenda que se colhe sozinha com um pistão ou rolamento.'
        ); item = 'create:mechanical_harvester' }
        @{ t = 'Arado'; depois = 'Colheitadeira'; opcional = $true; d = @(
            'O &earado&r ara a terra e quebra grama e plantas na frente da estrutura.'
        ); item = 'create:mechanical_plough' }
        @{ t = 'Polia de corda'; depois = 'Cola'; opcional = $true; d = @(
            'Desce e sobe uma estrutura pela corda. Boa para elevador e para minerar para baixo.'
        ); item = 'create:rope_pulley' }
    ) }
    @{ t = 'Create 3: era do latão'; g = 'Tecnologia'; icone = 'create:brass_ingot'; sub = 'Misturar, aquecer e montar peças'; m = @(
        @{ t = 'Bacia'; marco = $true; d = @(
            'A &ebacia&r guarda ingredientes para o misturador e a prensa trabalharem.'
        ); item = 'create:basin' }
        @{ t = 'Misturador'; depois = 'Bacia'; d = @(
            'O &emisturador&r fica &edois blocos acima da bacia&r (um de espaço). Ele mistura o que está na bacia.'
        ); item = 'create:mechanical_mixer' }
        @{ t = 'Compactar'; depois = 'Bacia'; opcional = $true; d = @(
            'A &eprensa em cima da bacia&r compacta: 9 itens viram um bloco, e algumas receitas novas (veja no JEI).'
        ) }
        @{ t = 'Queimador de blaze'; depois = 'Misturador'; marco = $true; d = @(
            'Faça o &equeimador vazio&r e clique com ele em um &eblaze&r (no Nether).'
            'Embaixo da bacia ele &aaquece&r as receitas. Alimente com carvão ou madeira.'
            'Com &ebolo de blaze&r ele fica &esuperaquecido&r, para receitas difíceis.'
        ); item = 'create:blaze_burner' }
        @{ t = 'Latão'; depois = 'Queimador de blaze'; marco = $true; d = @(
            '&eCobre&r e &ezinco&r na bacia aquecida, com o misturador: viram &elatão&r.'
        ); item = 'create:brass_ingot'; q = 16; p = 'create:brass_ingot'; n = 8 }
        @{ t = 'Revestimento de latão'; depois = 'Latão'; d = @(
            'Latão em tronco descascado. Base das máquinas avançadas.'
        ); item = 'create:brass_casing'; q = 4 }
        @{ t = 'Quartzo rosa'; depois = 'Bacia'; d = @(
            'O &equartzo rosa&r é quartzo com redstone. Lixe com a &elixa&r para ficar polido.'
        ); item = 'create:polished_rose_quartz'; q = 4 }
        @{ t = 'Tubo de elétrons'; depois = 'Quartzo rosa'; d = @(
            'O &etubo de elétrons&r é a peça eletrônica do Create: quartzo rosa polido com chapa de ferro.'
        ); item = 'create:electron_tube'; q = 4 }
        @{ t = 'Deployer'; depois = 'Tubo de elétrons'; marco = $true; d = @(
            'O &edeployer&r usa o item da mão dele no bloco da frente, como um jogador.'
            'Põe blocos, usa ferramentas, até ataca. É a base da montagem automática.'
        ); item = 'create:deployer' }
        @{ t = 'Mecanismo de precisão'; depois = @('Deployer', 'Latão'); marco = $true; sub = 'Montagem em sequência'; d = @(
            'Feito em várias etapas em uma esteira com deployers e prensa: a &emontagem em sequência&r.'
            'Veja o passo a passo no JEI. Algumas peças saem quebradas: é normal, recicle.'
        ); item = 'create:precision_mechanism'; p = 'create:precision_mechanism'; n = 2 }
        @{ t = 'Funil de latão'; depois = 'Revestimento de latão'; d = @(
            'O &efunil de latão&r tem &efiltro&r: escolha qual item passa. Também tira a quantidade exata.'
        ); item = 'create:brass_funnel'; q = 2 }
        @{ t = 'Túnel de latão'; depois = 'Funil de latão'; d = @(
            'O &etúnel de latão&r em cima da esteira divide os itens entre várias saídas, com filtro.'
        ); item = 'create:brass_tunnel'; q = 2 }
        @{ t = 'Braço mecânico'; depois = @('Mecanismo de precisão', 'Funil de latão'); marco = $true; d = @(
            'O &ebraço mecânico&r pega de um lugar e põe em outro.'
            'Segure o braço e clique nos lugares de entrada (azul) e saída (laranja) antes de colocar.'
        ); item = 'create:mechanical_arm' }
        @{ t = 'Crafter mecânico'; depois = 'Latão'; d = @(
            'Vários &ecrafters&r juntos fazem receitas grandes sozinhos. Use a chave inglesa para virar as setas.'
        ); item = 'create:mechanical_crafter'; q = 9 }
        @{ t = 'Britadores'; depois = 'Latão'; marco = $true; sub = 'Mais minério por minério'; d = @(
            'Duas &erodas trituradoras&r girando para dentro moem minério e dão &aminério moído&r e extras.'
            'Lave o minério moído com o ventilador e água para ganhar pepitas a mais.'
        ); item = 'create:crushing_wheel'; q = 2 }
        @{ t = 'Cofre'; depois = 'Revestimento de latão'; d = @(
            'O &ecofre&r guarda muito item. Vários juntos viram um cofre grande.'
        ); item = 'create:item_vault'; q = 4 }
        @{ t = 'Calha inteligente'; depois = 'Funil de latão'; opcional = $true; d = @(
            'Uma calha com filtro, que também controla quantos itens descem por vez.'
        ); item = 'create:smart_chute' }
        @{ t = 'Lançador'; depois = 'Funil de latão'; opcional = $true; d = @(
            'O &elançador&r joga itens (ou você) até um alvo. Segure e clique no destino antes de colocar.'
        ); item = 'create:weighted_ejector' }
    ) }
    @{ t = 'Create 4: fluidos e vapor'; g = 'Tecnologia'; icone = 'create:steam_engine'; sub = 'Canos, tanques e muita força'; m = @(
        @{ t = 'Canos'; d = @(
            'Os &ecanos&r levam líquidos. Sozinhos não empurram nada: precisam de bomba.'
        ); item = 'create:fluid_pipe'; q = 8 }
        @{ t = 'Bomba'; depois = 'Canos'; marco = $true; d = @(
            'A &ebomba&r gira e empurra o líquido. Gire a bomba com a chave para inverter o sentido.'
        ); item = 'create:mechanical_pump' }
        @{ t = 'Tanque'; depois = 'Canos'; d = @(
            'O &etanque&r guarda líquido. Vários juntos viram um tanque grande.'
        ); item = 'create:fluid_tank'; q = 4 }
        @{ t = 'Bico'; depois = 'Bomba'; d = @(
            'O &ebico&r enche itens com líquido: garrafas, baldes, e receitas especiais no depósito.'
        ); item = 'create:spout' }
        @{ t = 'Ralo'; depois = 'Bomba'; d = @(
            'O &eralo&r esvazia itens com líquido (baldes, poções) jogados nele.'
        ); item = 'create:item_drain' }
        @{ t = 'Mangueira'; depois = 'Bomba'; d = @(
            'A &epolia de mangueira&r tira ou põe líquido em uma área. Em um lago bem grande, a água &anunca acaba&r.'
        ); item = 'create:hose_pulley' }
        @{ t = 'Válvula'; depois = 'Canos'; opcional = $true; d = @(
            'A &eválvula&r abre e fecha o cano com giro. O &ecano inteligente&r tem filtro de líquido.'
        ); item = 'create:fluid_valve' }
        @{ t = 'Motor a vapor'; depois = @('Tanque', 'Bomba'); marco = $true; sub = 'A fonte de força mais forte'; d = @(
            'Um &etanque&r com &equeimadores de blaze&r embaixo vira caldeira. Bombeie &eágua&r para dentro.'
            'Coloque o &emotor a vapor&r na lateral do tanque e um eixo nele.'
            ''
            'Mais queimadores e mais tanque, mais motores. Olhe a caldeira com os óculos: ela diz o que falta.'
        ); item = 'create:steam_engine'; p = 'minecraft:coal_block'; n = 8 }
        @{ t = 'Apito'; depois = 'Motor a vapor'; opcional = $true; d = @(
            'O &eapito&r na caldeira toca com redstone. Empilhe para mudar a nota.'
        ); item = 'create:steam_whistle' }
        @{ t = 'Chocolate e mel'; depois = 'Bico'; opcional = $true; d = @(
            'O Create tem &echocolate&r e &emel&r líquidos. O bico cobre doces com eles: veja no JEI.'
        ); item = 'create:bar_of_chocolate'; q = 4 }
    ) }
    @{ t = 'Create 5: trens'; g = 'Tecnologia'; icone = 'create:track_station'; sub = 'Linhas de trem entre as bases'; m = @(
        @{ t = 'Trilhos'; marco = $true; d = @(
            'Os &etrilhos do Create&r fazem curvas grandes e subidas. Clique em um ponto e depois no outro para fazer a curva.'
        ); item = 'create:track'; q = 32; p = 'create:track'; n = 32 }
        @{ t = 'Revestimento de trem'; depois = 'Trilhos'; d = @(
            'O &erevestimento de trem&r vem da chapa reforçada (feita com o ventilador e lava, veja no JEI).'
        ); item = 'create:railway_casing'; q = 4 }
        @{ t = 'Estação'; depois = 'Revestimento de trem'; marco = $true; d = @(
            'A &eestação&r fica ao lado do trilho. É onde o trem para e onde ele é montado.'
            'Clique nela para dar nome e entrar no modo de montar.'
        ); item = 'create:track_station' }
        @{ t = 'Controles'; depois = 'Estação'; d = @(
            'Os &econtroles&r são o volante do trem. Sem eles, o trem não anda.'
        ); item = 'create:controls' }
        @{ t = 'Montar um trem'; depois = 'Controles'; marco = $true; sub = 'Seu primeiro trem'; d = @(
            'No modo de montar da estação, ponha &etruques&r (clique com revestimento de trem no trilho) e blocos em cima.'
            'Cole tudo com &esuper cola&r, ponha os controles e clique em &eMontar&r.'
            ''
            '&7Clique em Concluir quando o trem andar.'
        ) }
        @{ t = 'Horário'; depois = 'Montar um trem'; d = @(
            'Com um &ehorário&r na mão, clique em quem está nos controles (pode ser um bicho sentado). O trem anda sozinho entre estações.'
        ); item = 'create:schedule' }
        @{ t = 'Sinais'; depois = 'Montar um trem'; d = @(
            'Os &esinais&r dividem a linha em partes. Dois trens nunca ficam na mesma parte: &asem batida&r.'
        ); item = 'create:track_signal'; q = 2 }
        @{ t = 'Observador de trilho'; depois = 'Sinais'; opcional = $true; d = @(
            'Dá sinal de redstone quando um trem passa. Bom para cancelas e luzes.'
        ); item = 'create:track_observer' }
        @{ t = 'Porta de trem'; depois = 'Montar um trem'; opcional = $true; d = @(
            'A &eporta de trem&r abre sozinha quando o trem para na estação.'
        ); item = 'create:train_door' }
    ) }
    @{ t = 'Create 6: logística'; g = 'Tecnologia'; icone = 'create:packager'; sub = 'Pacotes, estoque e entregas'; m = @(
        @{ t = 'Ligação de redstone'; d = @(
            'A &eligação de redstone&r manda sinal sem fio. Ponha dois itens nas casas dela: só ligações com os mesmos itens conversam.'
        ); item = 'create:redstone_link'; q = 2 }
        @{ t = 'Painel e link'; depois = 'Ligação de redstone'; d = @(
            'O &elink de display&r lê uma máquina, baú ou trem e escreve no &epainel&r, em placas ou em tubos nixie.'
            'Mostre o estoque do armazém ou o horário do trem.'
        ); item = 'create:display_link'; p = 'create:display_board'; n = 6 }
        @{ t = 'Prancheta'; depois = 'Ligação de redstone'; opcional = $true; d = @(
            'Anote listas na &eprancheta&r. Clique em uma máquina para copiar a configuração dela e em outra para colar.'
        ); item = 'create:clipboard' }
        @{ t = 'Empacotador'; depois = 'Ligação de redstone'; marco = $true; sub = 'Itens em caixas'; d = @(
            'O &eempacotador&r encostado em um baú põe os itens em &epacotes de papelão&r.'
            'Pacote com &eendereço&r vai sozinho pelas esteiras e é aberto no lugar certo. Veja o Ponder (&eW&r).'
        ); item = 'create:packager' }
        @{ t = 'Sapo-porto'; depois = 'Empacotador'; d = @(
            'O &esapo-porto&r pega e entrega pacotes pelas &ecorrentes transportadoras&r, mesmo longe.'
        ); item = 'create:package_frogport' }
        @{ t = 'Corrente transportadora'; depois = 'Sapo-porto'; d = @(
            'Ligue duas engrenagens com a corrente: pacotes viajam pendurados nela.'
        ); item = 'create:chain_conveyor'; q = 2 }
        @{ t = 'Painel de estoque'; depois = 'Empacotador'; marco = $true; d = @(
            'O &elink de estoque&r junta os baús em uma rede. O &epainel de estoque&r mostra tudo e &apede itens&r: eles chegam empacotados.'
        ); item = 'create:stock_ticker'; p = 'create:stock_link'; n = 2 }
        @{ t = 'Medidor de fábrica'; depois = 'Painel de estoque'; opcional = $true; d = @(
            'O &emedidor de fábrica&r pede ingredientes sozinho quando falta algo e manda produzir. Uma fábrica que se gerencia.'
        ); item = 'create:factory_gauge' }
    ) }
    @{ t = 'Create: ferramentas'; g = 'Tecnologia'; icone = 'create:copper_backtank'; sub = 'Equipamentos e construções prontas'; m = @(
        @{ t = 'Tanque de ar'; marco = $true; d = @(
            'O &etanque de ar&r nas costas guarda ar comprimido. Encha colocando ele no chão ligado a um giro.'
        ); item = 'create:copper_backtank' }
        @{ t = 'Capacete de mergulho'; depois = 'Tanque de ar'; d = @(
            'Com o tanque nas costas, o &ecapacete de mergulho&r deixa respirar embaixo da água.'
        ); item = 'create:copper_diving_helmet' }
        @{ t = 'Canhão de batata'; depois = 'Tanque de ar'; opcional = $true; d = @(
            'O &ecanhão de batata&r atira comida e outros itens usando o ar do tanque.'
        ); item = 'create:potato_cannon' }
        @{ t = 'Braço extensor'; depois = 'Tanque de ar'; d = @(
            'Com o &ebraço extensor&r em uma mão, você alcança blocos bem mais longe.'
        ); item = 'create:extendo_grip' }
        @{ t = 'Varinha de simetria'; solta = $true; opcional = $true; d = @(
            'Construa um lado e a &evarinha de simetria&r copia do outro lado. Ótima para castelos.'
        ); item = 'create:wand_of_symmetry' }
        @{ t = 'Mesa de esquemas'; solta = $true; marco = $true; sub = 'Construções prontas'; d = @(
            'A &emesa de esquemas&r carrega construções prontas (.nbt). Ponha os arquivos na pasta &eschematics&r do jogo; há muitas no site createmod.com.'
            'Grave as suas com o &eesquema e pena&r.'
        ); item = 'create:schematic_table' }
        @{ t = 'Canhão de esquemas'; depois = 'Mesa de esquemas'; marco = $true; d = @(
            'O &ecanhão de esquemas&r constrói o esquema inteiro sozinho, usando os blocos de um baú ao lado.'
        ); item = 'create:schematicannon'; p = 'create:empty_schematic'; n = 4 }
    ) }
    @{ t = 'Mochila e baús'; g = 'Começo'; icone = 'sophisticatedbackpacks:backpack'; sub = 'Guardar muito e achar tudo rápido'; m = @(
        @{ t = 'Arrumar o inventário'; marco = $true; mod = @('mouse-tweaks', 'inventory-essentials'); sub = 'Mouse Tweaks e Inventory Essentials'; d = @(
            'Truques que economizam muito tempo:'
            '&eRoda do mouse&r em cima de um item: passa ele para o outro lado (baú e inventário).'
            '&eSegure o botão direito e arraste&r: espalha um item por várias casas.'
            '&eShift + clique duplo&r: move todos os itens iguais de uma vez.'
            '&eBotão do meio do mouse&r dentro de um baú: organiza tudo.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Mochila'; depois = 'Arrumar o inventário'; marco = $true; sub = 'Sophisticated Backpacks'; d = @(
            'A &emochila&r é um baú que vai com você. Faça com couro, um baú e linha.'
            ''
            'Abra com o botão direito segurando ela, ou coloque no lugar do &epeitoral&r e abra com a tecla &eB&r.'
            ''
            '&eShift + botão direito&r no chão coloca a mochila como bloco. Quebre para pegar de volta: os itens continuam dentro.'
            ''
            'Objetivo: 1 mochila.'
        ); item = 'sophisticatedbackpacks:backpack'; p = 'minecraft:leather'; n = 8 }
        @{ t = 'Base de melhoria'; depois = 'Mochila'; d = @(
            'Toda melhoria da mochila parte desta &ebase&r.'
            ''
            'Abra a mochila e coloque a melhoria nas casas da &eesquerda&r. Cada melhoria tem botões próprios para ajustar.'
            ''
            'Objetivo: 2 bases de melhoria.'
        ); item = 'sophisticatedbackpacks:upgrade_base'; q = 2 }
        @{ t = 'Coletar sozinho'; depois = 'Base de melhoria'; sub = 'Melhoria de coleta'; d = @(
            'Com a &emelhoria de coleta&r, o que você pega do chão vai &adireto para a mochila&r.'
            ''
            'Dá para filtrar: só pedra, só minério, tudo menos lixo.'
            ''
            'Objetivo: 1 melhoria de coleta.'
        ); item = 'sophisticatedbackpacks:pickup_upgrade' }
        @{ t = 'Ímã'; depois = 'Base de melhoria'; d = @(
            'A &emelhoria de ímã&r puxa os itens de perto para a mochila. Ótima para minerar e caçar.'
            ''
            'Objetivo: 1 melhoria de ímã.'
        ); item = 'sophisticatedbackpacks:magnet_upgrade' }
        @{ t = 'Comer sozinho'; depois = 'Base de melhoria'; d = @(
            'A &emelhoria de alimentação&r come a comida da mochila quando você fica com fome. Nunca mais morra de fome na caverna.'
            ''
            'Objetivo: 1 melhoria de alimentação.'
        ); item = 'sophisticatedbackpacks:feeding_upgrade' }
        @{ t = 'Compactar'; depois = 'Base de melhoria'; opcional = $true; d = @(
            'A &emelhoria de compactar&r transforma 9 itens em um bloco sozinha (ferro, carvão, redstone). Economiza muito espaço.'
            ''
            'Objetivo: 1 melhoria de compactar.'
        ); item = 'sophisticatedbackpacks:compacting_upgrade' }
        @{ t = 'Lixeira'; depois = 'Base de melhoria'; opcional = $true; d = @(
            'A &emelhoria de descarte&r apaga o que você escolher (terra, cascalho, pedra) assim que entra na mochila.'
            ''
            '&cCuidado:&r o que ela apaga não volta.'
            ''
            'Objetivo: 1 melhoria de descarte.'
        ); item = 'sophisticatedbackpacks:void_upgrade' }
        @{ t = 'Mesa de trabalho na mochila'; depois = 'Base de melhoria'; opcional = $true; d = @(
            'A &emelhoria de mesa de trabalho&r coloca uma mesa de trabalho dentro da mochila. Dá para fazer coisas em qualquer lugar.'
            ''
            'Objetivo: 1 melhoria de mesa de trabalho.'
        ); item = 'sophisticatedbackpacks:crafting_upgrade' }
        @{ t = 'Mochila maior'; depois = 'Mochila'; d = @(
            'A mochila sobe de nível: &ecobre, ferro, ouro, diamante e netherite&r. Cada nível tem mais espaço e mais casas de melhoria.'
            ''
            'Faça o nível novo em volta da mochila antiga na mesa: &aos itens continuam dentro&r.'
            ''
            'Objetivo: 1 mochila de ferro.'
        ); item = 'sophisticatedbackpacks:iron_backpack'; p = 'minecraft:gold_ingot'; n = 4 }
        @{ t = 'Mochila de diamante'; depois = 'Mochila maior'; marco = $true; sub = 'Nível máximo'; d = @(
            'A &emochila de diamante&r já guarda mais que vários baús juntos.'
            ''
            'Dica: a &emelhoria de pilha&r deixa cada casa guardar muito mais itens que 64.'
            ''
            'Objetivo: 1 mochila de diamante.'
        ); item = 'sophisticatedbackpacks:diamond_backpack' }
        @{ t = 'Baú que cresce'; marco = $true; depois = 'Arrumar o inventário'; sub = 'Sophisticated Storage'; d = @(
            'Os &ebaús e barris&r do Sophisticated Storage recebem as mesmas ideias da mochila: melhorias de coleta, compactar, filtrar.'
            ''
            'Eles sobem de nível (ferro, ouro, diamante, netherite) com um &eitem de melhoria de nível&r: clique no baú com ele e &aos itens não saem&r.'
            ''
            'Objetivo: 1 baú do Sophisticated Storage.'
        ); item = 'sophisticatedstorage:chest'; p = 'sophisticatedstorage:basic_to_iron_tier_upgrade' }
        @{ t = 'Barril de um item só'; depois = 'Baú que cresce'; opcional = $true; sub = 'Gaveta'; d = @(
            'O &ebarril limitado&r guarda muitas unidades de poucos tipos de item, e mostra na frente o que tem dentro.'
            ''
            'Clique na frente para guardar; clique com o botão esquerdo para tirar.'
            ''
            'Objetivo: 1 barril limitado.'
        ); item = 'sophisticatedstorage:limited_barrel_1' }
        @{ t = 'Mudar o baú de lugar'; depois = 'Baú que cresce'; opcional = $true; d = @(
            'A &efita de empacotar&r deixa você quebrar um baú cheio e levar ele com tudo dentro.'
            ''
            'Ou use o &eCarry On&r: mãos vazias, Shift e botão direito no baú.'
            ''
            'Objetivo: 1 fita de empacotar.'
        ); item = 'sophisticatedstorage:packing_tape' }
        @{ t = 'Baú de ferro'; marco = $true; depois = 'Arrumar o inventário'; sub = 'Iron Chests'; d = @(
            'O &eIron Chests&r tem baús maiores: cobre, ferro, ouro, diamante, cristal (mostra os itens por fora) e obsidiana (não explode).'
            ''
            'Use os &eupgrades&r do mod no baú comum para trocar de nível sem tirar os itens.'
            ''
            'Objetivo: 1 baú de ferro.'
        ); item = 'ironchest:iron_chest' }
        @{ t = 'Terminal de itens'; depois = 'Arrumar o inventário'; marco = $true; sub = 'Tom''s Simple Storage'; d = @(
            'Muitos baús? O &eterminal&r mostra &atodos os itens de todos os baús&r em uma tela só, com busca.'
            ''
            'Como montar: um &econector de inventário&r encostado nos baús, ligado por &ecabos&r até o terminal.'
            ''
            'Digite o nome na busca e tire o que quiser, sem abrir baú por baú.'
            ''
            'Objetivo: 1 terminal de itens.'
        ); item = 'toms_storage:storage_terminal'; p = 'toms_storage:inventory_cable'; n = 16 }
        @{ t = 'Conector de inventário'; depois = 'Terminal de itens'; d = @(
            'O &econector&r é o coração da rede: tudo o que encosta nele, ou nos cabos ligados a ele, entra no terminal.'
            ''
            'Objetivo: 1 conector de inventário.'
        ); item = 'toms_storage:inventory_connector' }
        @{ t = 'Terminal com mesa'; depois = 'Terminal de itens'; d = @(
            'O &eterminal de criação&r junta o terminal com uma mesa de trabalho que &apega os ingredientes direto dos baús&r.'
            ''
            'Objetivo: 1 terminal de criação.'
        ); item = 'toms_storage:crafting_terminal' }
        @{ t = 'Terminal sem fio'; depois = 'Terminal de itens'; opcional = $true; d = @(
            'O &eterminal sem fio&r abre a rede de baús de longe. Clique com ele no terminal para ligar.'
            ''
            'A tecla &eAlt + B&r abre o terminal sem fio que está no seu inventário.'
            ''
            'Objetivo: 1 terminal sem fio.'
        ); item = 'toms_storage:wireless_terminal' }
        @{ t = 'Barril de ferro'; depois = 'Baú que cresce'; d = @(
            'Barris e baús do Sophisticated Storage sobem de nível com &emelhorias de nível&r: cobre, ferro, ouro, diamante, netherita.'
            ''
            'Objetivo: 1 barril de ferro.'
        ); item = 'sophisticatedstorage:iron_barrel' }
        @{ t = 'Fita de mudança'; depois = 'Baú que cresce'; d = @(
            'A &efita de empacotar&r fecha o baú: quebre e ele sai &acom tudo dentro&r. Ótimo para mudar de casa.'
            ''
            'Objetivo: 1 fita de empacotar.'
        ); item = 'sophisticatedstorage:packing_tape' }
        @{ t = 'Controlador'; depois = 'Barril de ferro'; marco = $true; sub = 'Organiza tudo sozinho'; d = @(
            'O &econtrolador&r junta todos os baús e barris encostados: coloque itens nele e eles vão para o baú certo.'
            ''
            'Objetivo: 1 controlador.'
        ); item = 'sophisticatedstorage:controller' }
        @{ t = 'Baú de diamante'; depois = 'Baú de ferro'; d = @(
            'Os baús do Iron Chests vão do ferro ao &ediamante&r, &ecristal&r (dá para ver dentro) e &eobsidiana&r (aguenta explosão).'
            ''
            'Objetivo: 1 baú de diamante.'
        ); item = 'ironchest:diamond_chest' }
        @{ t = 'Melhorar baú colocado'; depois = 'Baú de ferro'; d = @(
            'Clique com a &emelhoria de baú&r em um baú já colocado: ele sobe de nível sem tirar nada de dentro.'
            ''
            'Objetivo: 1 melhoria de baú de madeira para ferro.'
        ); item = 'ironchest:wood_to_iron_chest_upgrade' }
    ) }
    @{ t = 'Cozinha e fazenda'; g = 'Começo'; icone = 'farmersdelight:cooking_pot'; sub = 'Comer bem deixa você mais forte'; m = @(
        @{ t = 'Variedade dá vida'; mod = @('cf:277616'); marco = $true; sub = 'Spice of Life'; d = @(
            'Comer sempre a mesma coisa não compensa: cada comida &enova&r que você prova pela primeira vez dá &acorações extras para sempre&r.'
            ''
            'Passe o mouse em uma comida: o texto diz se você já comeu. Segure uma comida para ver na barra de fome quanto ela enche (&eAppleSkin&r).'
            ''
            'Duas receitas com os mesmos ingredientes? Um botão aparece em cima do resultado para escolher qual fazer (&ePolymorph&r).'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Livro do Croptopia'; depois = 'Variedade dá vida'; opcional = $true; sub = 'Tutorial do mod'; d = @(
            'O &eguia do Croptopia&r lista as plantações novas, onde achar cada semente e as receitas.'
            ''
            'Pegue o seu como prêmio desta missão.'
            ''
            'Clique em &aConcluir&r.'
        ); p = 'croptopia:guide' }
        @{ t = 'Faca'; depois = 'Variedade dá vida'; sub = 'Farmer''s Delight'; d = @(
            'A cozinha do &eFarmer''s Delight&r começa com uma &efaca&r. A mais simples é a de sílex (aperte &eR&r nela, no JEI).'
            ''
            'Segredo: quebre &egrama alta&r, trigo ou arroz com a faca para ganhar &apalha&r. Com a mão não cai.'
            ''
            'Objetivo: fazer 1 faca de sílex.'
        ); item = 'farmersdelight:flint_knife'; p = 'farmersdelight:straw'; n = 8 }
        @{ t = 'Tábua de corte'; depois = 'Faca'; d = @(
            'Coloque um ingrediente na &etábua de corte&r com o botão direito e clique de novo com a &efaca&r para fatiar carne, peixe e verdura.'
            ''
            'Funciona com outras ferramentas: um &emachado&r em um tronco na tábua dá tábuas e &acasca de árvore&r.'
            ''
            'Objetivo: fazer 1 tábua de corte.'
        ); item = 'farmersdelight:cutting_board'; p = 'farmersdelight:iron_knife' }
        @{ t = 'Fogão'; depois = 'Variedade dá vida'; d = @(
            'O &efogão&r assa até 6 comidas na chapa de cima, sem gastar carvão.'
            ''
            'É também a melhor fonte de calor para colocar a &epanela&r ou a &efrigideira&r em cima.'
            ''
            'Objetivo: fazer 1 fogão.'
        ); item = 'farmersdelight:stove'; p = 'minecraft:coal'; n = 8 }
        @{ t = 'Cozinha'; depois = 'Fogão'; marco = $true; sub = 'A panela'; d = @(
            'Coloque a &epanela&r em cima de uma fonte de calor (fogão, fogueira ou magma) para cozinhar até 6 ingredientes juntos.'
            ''
            'Alguns pratos pedem &etigela&r ou &egarrafa&r no espaço do recipiente.'
            ''
            'Quebrou a panela com comida dentro? &aA comida vai junto&r: dá para levar em viagens.'
            ''
            'Objetivo: fazer 1 panela de cozinha.'
        ); item = 'farmersdelight:cooking_pot'; p = 'minecraft:bowl'; n = 8 }
        @{ t = 'Frigideira'; depois = 'Fogão'; d = @(
            'A &efrigideira&r frita uma comida por vez.'
            ''
            'No chão: coloque em cima de um fogão ou fogueira e clique com a comida.'
            'Na mão: perto de um fogo, segure a frigideira em uma mão e a comida crua na outra, e segure o botão direito.'
            ''
            'Objetivo: fazer 1 frigideira.'
        ); item = 'farmersdelight:skillet'; p = 'farmersdelight:bacon_and_eggs'; n = 2 }
        @{ t = 'Banquete'; depois = 'Cozinha'; opcional = $true; d = @(
            'Vários pratos grandes, como o &efrango assado&r, viram um &ebloco&r na mesa.'
            ''
            'Clique com uma &etigela&r vazia para servir uma porção. Bolos e tortas se cortam com a &efaca&r. Ótimo para dividir com os amigos.'
            ''
            'Objetivo: fazer 1 bloco de frango assado.'
        ); item = 'farmersdelight:roast_chicken_block'; p = 'farmersdelight:sweet_berry_cheesecake' }
        @{ t = 'Terra rica'; depois = 'Variedade dá vida'; sub = 'Plantas crescem mais rápido'; d = @(
            'O &ecomposto orgânico&r colocado no chão vira &aterra rica&r com o tempo. Fica mais rápido no sol, perto de água ou de cogumelos.'
            ''
            'Are a terra rica com a enxada: as plantas crescem &amais rápido&r e ela &anão estraga&r se alguém pular em cima.'
            ''
            'Objetivo: fazer 1 composto orgânico.'
        ); item = 'farmersdelight:organic_compost'; p = 'farmersdelight:rich_soil'; n = 4 }
        @{ t = 'Colônia de cogumelos'; depois = 'Terra rica'; opcional = $true; d = @(
            'Plante um cogumelo em cima de &eterra rica&r em lugar escuro: ele vira uma &ecolônia&r.'
            ''
            'Use a &etesoura&r nela para colher cogumelos sem destruir a colônia.'
            ''
            'Objetivo: ter 1 colônia de cogumelo marrom.'
        ); item = 'farmersdelight:brown_mushroom_colony'; p = 'farmersdelight:red_mushroom_colony' }
        @{ t = 'Arroz e tomate'; depois = 'Faca'; sub = 'Plantas diferentes'; d = @(
            'O &earroz&r se planta na terra &edebaixo de um bloco de água&r, nunca em terra arada seca.'
            ''
            'Objetivo: 4 arroz.'
        ); item = 'farmersdelight:rice'; q = 4; p = 'farmersdelight:rope'; n = 8 }
        @{ t = 'Tomate na corda'; depois = 'Arroz e tomate'; d = @(
            'O &etomate&r sobe por &ecorda&r: pendure corda em cima do pé para ele crescer e dar mais tomates.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Estações do ano'; depois = 'Variedade dá vida'; marco = $true; sub = 'Serene Seasons'; d = @(
            'O mundo tem &eprimavera, verão, outono e inverno&r. No inverno os dias são mais curtos e neva.'
            ''
            'Cada planta cresce bem só em certas estações. Passe o mouse na semente para ver quais.'
            ''
            'Truque: plantação com &evidro&r em cima (estufa) ou no subsolo cresce o ano inteiro.'
            ''
            'O &ecalendário&r mostra a estação e quantos dias faltam para a próxima.'
            ''
            'Objetivo: fazer 1 calendário.'
        ); item = 'sereneseasons:calendar'; p = 'minecraft:glass'; n = 16 }
        @{ t = 'Sensor de estação'; depois = 'Estações do ano'; opcional = $true; d = @(
            'O &esensor de estação&r manda sinal de &eredstone&r conforme a estação. Serve para ligar luzes ou máquinas na época certa.'
            ''
            'Objetivo: fazer 1 sensor de estação.'
        ); item = 'sereneseasons:season_sensor'; p = 'minecraft:redstone'; n = 8 }
        @{ t = 'Frutas do mundo'; depois = 'Variedade dá vida'; sub = 'Croptopia'; d = @(
            'O &eCroptopia&r espalha dezenas de frutas, verduras e árvores frutíferas pelos biomas.'
            ''
            'Achou uma planta nova? Coloque a fruta na mesa de trabalho para fazer &asementes&r. Nas árvores frutíferas, clique nas folhas maduras.'
            ''
            'O &esal&r aparece em muitas receitas: veja como fazer com &eR&r em cima dele.'
            ''
            'Objetivo: 4 sal.'
        ); item = 'croptopia:salt'; q = 4; p = 'croptopia:cooking_pot' }
        @{ t = 'Utensílios que não quebram'; depois = 'Frutas do mundo'; sub = 'Croptopia'; d = @(
            'O Croptopia cozinha na &emesa de trabalho&r com 5 utensílios: pilão, prensa, panela, frigideira e faca.'
            ''
            'Eles &anunca quebram&r: ficam na mesa depois de cada receita.'
            ''
            'Objetivo: fazer 1 pilão.'
        ); item = 'croptopia:mortar_and_pestle'; p = 'croptopia:frying_pan' }
        @{ t = 'Comida do mundo todo'; depois = 'Variedade dá vida'; sub = 'Cultural Delights'; d = @(
            'O &eCultural Delights&r traz milho, pepino, berinjela e abacate, espalhados por planícies, pântanos e selvas.'
            ''
            'O &ebarril&r do mod fermenta comidas como picles e queijo. Veja as receitas com &eU&r em cima dele.'
            ''
            'Objetivo: fazer 1 barril de fermentação do Cultural Delights.'
        ); item = 'culturaldelights:vat'; p = 'culturaldelights:corn_cob'; n = 4 }
        @{ t = 'Armários de cozinha'; depois = 'Cozinha'; opcional = $true; sub = 'Storage Delight'; d = @(
            'Gavetas, armários com porta de vidro e balcões em todas as madeiras, para a cozinha ficar organizada e bonita.'
            ''
            'Objetivo: fazer 1 gaveta de carvalho.'
        ); item = 'storagedelight:oak_drawer'; p = 'storagedelight:oak_cabinet_with_glass_doors'; n = 2 }
        @{ t = 'Cozinha montada'; depois = 'Cozinha'; marco = $true; sub = 'Cooking for Blockheads'; d = @(
            'A &emesa de cozinha&r mostra tudo o que dá para cozinhar com o que você tem no inventário e nos blocos ligados a ela.'
            ''
            'Encoste &egeladeira, armários, balcões e forno&r do mod na mesa (ou ligue com &episo de cozinha&r) para formar uma cozinha só.'
            ''
            'Clique em um prato da lista e ele é feito na hora, sem procurar ingrediente baú por baú.'
            ''
            'Objetivo: fazer 1 mesa de cozinha.'
        ); item = 'cookingforblockheads:cooking_table'; p = 'cookingforblockheads:white_fridge' }
        @{ t = 'Água e leite sem fim'; depois = 'Cozinha montada'; d = @(
            'A &epia&r ligada à cozinha dá &aágua infinita&r para as receitas.'
            ''
            'Leite infinito: coloque um &epote de leite&r no chão, leve uma vaca para cima e derrube uma &ebigorna&r nela. Ela vira uma &evaca no pote&r.'
            ''
            'Objetivo: fazer 1 pia.'
        ); item = 'cookingforblockheads:sink'; p = 'cookingforblockheads:milk_jar' }
        @{ t = 'Melhorias da geladeira'; depois = 'Cozinha montada'; opcional = $true; d = @(
            'Clique na geladeira com a &eunidade de gelo&r para ter gelo e neve infinitos nas receitas.'
            ''
            'Veja as outras melhorias do forno e da geladeira com &eU&r em cima delas.'
            ''
            'Objetivo: fazer 1 unidade de gelo.'
        ); item = 'cookingforblockheads:ice_unit'; p = 'cookingforblockheads:heating_unit' }
        @{ t = 'Vaso de planta'; depois = 'Terra rica'; sub = 'Botany Pots'; d = @(
            'O &evaso&r planta lavoura e até árvore em &aum bloco só&r, dentro de casa e sem água.'
            ''
            'Coloque terra dentro (areia para cacto), depois a semente. Quando crescer, clique para colher.'
            ''
            'Terra rica dentro do vaso faz crescer mais rápido.'
            ''
            'Objetivo: fazer 1 vaso de planta.'
        ); item = 'botanypots:terracotta_botany_pot'; p = 'farmersdelight:rich_soil'; n = 2 }
        @{ t = 'Vaso que colhe sozinho'; depois = 'Vaso de planta'; marco = $true; sub = 'Botany Pots'; d = @(
            'O &evaso com funil&r colhe e replanta &asozinho para sempre&r. Coloque em cima de um baú: a colheita vai para dentro.'
            ''
            'Dez vasos desses em cima de baús viram uma fazenda que nunca para.'
            ''
            'Objetivo: fazer 1 vaso com funil.'
        ); item = 'botanypots:terracotta_hopper_botany_pot'; p = 'minecraft:hopper'; n = 2 }
        @{ t = 'Comida de viagem'; depois = 'Cozinha'; opcional = $true; sub = 'Ocean''s, End''s e Twilight Delight'; d = @(
            'Explorar libera pratos novos com efeitos bons:'
            ''
            '&eOcean''s Delight&r: lula, baiacu e sopas do mar.'
            ''
            '&eEnd''s Delight&r: fruta do coro e pratos do End.'
            ''
            '&eTwilight Delight&r: comidas da Twilight Forest.'
            ''
            'Objetivo: 1 anel de lula.'
        ); item = 'oceansdelight:squid_rings' }
        @{ t = 'Cortadora do Create'; depois = 'Tábua de corte'; opcional = $true; sub = 'Slice and Dice'; d = @(
            'A &ecortadora&r faz o trabalho da tábua de corte com a rotação do Create. Dê uma &efaca&r para ela e mande os ingredientes por baixo.'
            ''
            'Segure &eW&r em cima das peças para ver a animação.'
            ''
            'Objetivo: fazer 1 cortadora.'
        ); item = 'sliceanddice:slicer'; p = 'sliceanddice:sprinkler'; n = 2 }
        @{ t = 'Aspersor'; depois = 'Cortadora do Create'; opcional = $true; sub = 'Slice and Dice'; d = @(
            'O &easpersor&r embaixo de um cano com água molha a plantação sozinho.'
            ''
            'Objetivo: fazer 1 aspersor.'
        ); item = 'sliceanddice:sprinkler' }
        @{ t = 'Cozinha automática'; mod = @('create-central-kitchen'); depois = 'Cortadora do Create'; opcional = $true; sub = 'Create: Central Kitchen'; d = @(
            'Com o &eCentral Kitchen&r, as máquinas do Create (braço mecânico, depositante) cozinham as receitas do Farmer''s Delight sozinhas.'
            ''
            'Um &equeimador de blaze&r embaixo da panela acelera o cozimento. Segure &eW&r nos itens para ver como montar.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Plantar minério'; depois = 'Vaso de planta'; opcional = $true; sub = 'Mystical Agriculture'; d = @(
            'O &eMystical Agriculture&r planta minério como se fosse trigo.'
            ''
            'Comece minerando &einferium&r nas cavernas. A essência dele faz as primeiras sementes. Veja o caminho todo com &eU&r em cima da essência.'
            ''
            'Objetivo: 8 essências de inferium.'
        ); item = 'mysticalagriculture:inferium_essence'; q = 8; p = 'mysticalagriculture:prosperity_seed_base'; n = 2 }
        @{ t = 'Diário de comidas'; depois = 'Variedade dá vida'; sub = 'Spice of Life'; d = @(
            'O &ediário de comidas&r mostra quantas comidas diferentes você já provou e quanto falta para o próximo &acoração extra&r.'
            ''
            'Objetivo: fazer 1 diário de comidas.'
        ); item = 'solcarrot:food_book' }
        @{ t = 'Corações extras'; mod = @('cf:277616'); depois = 'Diário de comidas'; marco = $true; sub = 'Mais vida'; d = @(
            'Cada tanto de &ecomidas novas&r que você prova dá um &acoração a mais&r de vida, para sempre.'
            ''
            'Comer sempre a mesma coisa não conta. Varie: é o motivo de existir tanta receita no pack.'
            ''
            'Ganhou seu primeiro coração extra? Clique em &aConcluir&r.'
        ) }
        @{ t = 'Prensa de comida'; depois = 'Utensílios que não quebram'; d = @(
            'A &eprensa de comida&r do Croptopia faz óleo, suco e massa. Também fica na mesa sem quebrar.'
            ''
            'Objetivo: fazer 1 prensa de comida.'
        ); item = 'croptopia:food_press' }
        @{ t = 'Queijo'; depois = 'Prensa de comida'; opcional = $true; d = @(
            'O &equeijo&r entra em pizza, lasanha e muitas outras receitas. Veja como fazer com &eR&r.'
            ''
            'Objetivo: 4 queijos.'
        ); item = 'croptopia:cheese'; q = 4 }
        @{ t = 'Pizza'; depois = 'Queijo'; opcional = $true; d = @(
            'Uma das comidas que mais enchem. Ótima para quem vai explorar.'
            ''
            'Objetivo: fazer 1 pizza.'
        ); item = 'croptopia:pizza'; p = 'croptopia:cheese'; n = 4 }
        @{ t = 'Balcão e torradeira'; depois = 'Cozinha montada'; d = @(
            'O &ebalcão&r guarda ingredientes e conta como parte da cozinha.'
            ''
            'Objetivo: fazer 1 balcão.'
        ); item = 'cookingforblockheads:counter'; p = 'cookingforblockheads:toaster' }
        @{ t = 'Torradeira'; depois = 'Balcão e torradeira'; opcional = $true; d = @(
            'A &etorradeira&r faz torrada e esquenta comida.'
            ''
            'Objetivo: fazer 1 torradeira.'
        ); item = 'cookingforblockheads:toaster' }
        @{ t = 'Porta-temperos'; depois = 'Balcão e torradeira'; opcional = $true; d = @(
            'O &eporta-temperos&r na parede guarda temperos ao alcance da cozinha.'
            ''
            'Objetivo: fazer 1 porta-temperos.'
        ); item = 'cookingforblockheads:spice_rack' }
        @{ t = 'Gavetas'; depois = 'Armários de cozinha'; d = @(
            'As &egavetas&r do Storage Delight guardam itens e enfeitam. Cada madeira tem a sua.'
            ''
            'Objetivo: fazer 1 gaveta com porta.'
        ); item = 'storagedelight:oak_drawer_with_door' }
        @{ t = 'Estante com porta'; depois = 'Gavetas'; opcional = $true; d = @(
            'Estantes e armários com porta para o escritório e a biblioteca.'
            ''
            'Objetivo: fazer 1 estante com porta.'
        ); item = 'storagedelight:oak_bookshelf_with_door' }
        @{ t = 'Vaso bonito'; depois = 'Vaso de planta'; opcional = $true; d = @(
            'O vaso existe em &etijolo&r, pedra, deepslate e outros. O &evaso encerado&r não deixa ninguém mexer na planta.'
            ''
            'Objetivo: fazer 1 vaso de tijolo.'
        ); item = 'botanypots:bricks_botany_pot' }
        @{ t = 'Vaso de pedra'; depois = 'Vaso bonito'; opcional = $true; d = @(
            'Vaso de &etijolo de pedra&r com funil, para uma fazenda de vasos bonita no porão.'
            ''
            'Objetivo: fazer 1 vaso de tijolo de pedra com funil.'
        ); item = 'botanypots:stone_bricks_hopper_botany_pot' }
        @{ t = 'Fazendeiros espertos'; depois = 'Variedade dá vida'; mod = @('smarter-farmers-farmers-replant'); sub = 'Smarter Farmers'; d = @(
            'Os &efazendeiros da vila&r colhem e &areplantam&r sozinhos, sem pisotear a plantação.'
            ''
            'Uma vila com fazendeiro vira uma fazenda que nunca para.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Uva de vinhedo'; depois = 'Variedade dá vida'; sub = 'Let''s Do Vinery'; d = @(
            'O &eVinery&r traz uvas, maçãs e cerejas para fazer sucos e vinhos.'
            ''
            'Ache &esementes de uva&r em arbustos de uva selvagem e plante.'
            ''
            'Objetivo: 1 semente de uva vermelha.'
        ); item = 'vinery:red_grape_seeds' }
        @{ t = 'Cacho de uva'; depois = 'Uva de vinhedo'; d = @(
            'Colha um &ecacho de uva vermelha&r.'
            ''
            'Objetivo: 8 cachos de uva vermelha.'
        ); item = 'vinery:red_grape'; q = 8 }
        @{ t = 'Parreira'; depois = 'Cacho de uva'; d = @(
            'O &ecaule de parreira&r faz a uva crescer em altura, como em um vinhedo de verdade.'
            ''
            'Objetivo: fazer 1 caule de parreira.'
        ); item = 'vinery:grapevine_stem' }
        @{ t = 'Prensa de frutas'; depois = 'Cacho de uva'; d = @(
            'A &eprensa&r espreme as frutas e tira o suco.'
            ''
            'Objetivo: fazer 1 prensa de frutas.'
        ); item = 'vinery:apple_press' }
        @{ t = 'Suco de maçã'; depois = 'Prensa de frutas'; d = @(
            'Faça um &esuco de maçã&r na prensa.'
            ''
            'Objetivo: fazer 1 suco de maçã.'
        ); item = 'vinery:apple_juice' }
        @{ t = 'Barril de fermentação'; depois = 'Prensa de frutas'; d = @(
            'O &ebarril de fermentação&r transforma suco em vinho com o tempo.'
            ''
            'Objetivo: fazer 1 barril de fermentação.'
        ); item = 'vinery:fermentation_barrel' }
        @{ t = 'Vinho tinto'; depois = 'Barril de fermentação'; marco = $true; sub = 'Let''s Do Vinery'; d = @(
            'Fermente o seu primeiro &evinho tinto&r.'
            ''
            'Objetivo: fazer 1 vinho tinto.'
        ); item = 'vinery:red_wine' }
        @{ t = 'Caixa de vinho'; depois = 'Vinho tinto'; opcional = $true; d = @(
            'A &ecaixa de vinho&r guarda e enfeita as garrafas.'
            ''
            'Objetivo: fazer 1 caixa de vinho.'
        ); item = 'vinery:wine_box' }
        @{ t = 'Chapéu de palha'; depois = 'Uva de vinhedo'; opcional = $true; d = @(
            'O &echapéu de palha&r do vinicultor.'
            ''
            'Objetivo: fazer 1 chapéu de palha.'
        ); item = 'vinery:straw_hat' }
        @{ t = 'Avental de vinicultor'; depois = 'Chapéu de palha'; opcional = $true; d = @(
            'Complete o visual com o &eavental&r.'
            ''
            'Objetivo: fazer 1 avental de vinicultor.'
        ); item = 'vinery:winemaker_apron' }
        @{ t = 'Arroz para sushi'; depois = 'Variedade dá vida'; sub = 'Sushi Go Crafting'; d = @(
            'O &eSushi Go Crafting&r monta sushi peça por peça.'
            ''
            'Plante e colha &earroz&r.'
            ''
            'Objetivo: 1 arroz de sushi.'
        ); item = 'sushigocrafting:rice' }
        @{ t = 'Tábua de sushi'; depois = 'Arroz para sushi'; d = @(
            'A &etábua de corte&r fatia peixe e legumes.'
            ''
            'Objetivo: fazer 1 tábua de sushi.'
        ); item = 'sushigocrafting:cutting_board' }
        @{ t = 'Esteira de sushi'; depois = 'Tábua de sushi'; d = @(
            'A &eesteira&r enrola os ingredientes no formato do sushi.'
            ''
            'Objetivo: fazer 1 esteira de sushi.'
        ); item = 'sushigocrafting:roller' }
        @{ t = 'Oniguiri'; depois = 'Arroz para sushi'; d = @(
            'Um &eoniguiri&r simples de arroz.'
            ''
            'Objetivo: fazer 1 oniguiri.'
        ); item = 'sushigocrafting:onigiri' }
        @{ t = 'Niguiri de salmão'; depois = 'Esteira de sushi'; d = @(
            'Monte um &eniguiri de salmão&r.'
            ''
            'Objetivo: fazer 1 niguiri de salmão.'
        ); item = 'sushigocrafting:salmon_nigiri' }
        @{ t = 'Vara de pescador'; depois = 'Variedade dá vida'; sub = 'Aquaculture'; d = @(
            'O &eAquaculture&r tem dezenas de peixes novos, varas melhores e iscas.'
            ''
            'Faça uma &evara de pesca de ferro&r.'
            ''
            'Objetivo: fazer 1 vara de pesca de ferro.'
        ); item = 'aquaculture:iron_fishing_rod' }
        @{ t = 'Minhoca'; depois = 'Vara de pescador'; d = @(
            'A &eminhoca&r é isca: o peixe morde mais rápido. A &efazenda de minhocas&r cria minhocas com restos de comida.'
            ''
            'Objetivo: fazer 1 fazenda de minhocas.'
        ); item = 'aquaculture:worm_farm' }
        @{ t = 'Caixa de pesca'; depois = 'Vara de pescador'; d = @(
            'A &ecaixa de pesca&r guarda iscas, anzóis e linhas para trocar na vara.'
            ''
            'Objetivo: fazer 1 caixa de pesca.'
        ); item = 'aquaculture:tackle_box' }
        @{ t = 'Filé de peixe'; depois = 'Vara de pescador'; d = @(
            'Corte o peixe com uma &efaca de filé&r para tirar &efilé cru&r.'
            ''
            'Objetivo: 4 filés de peixe cru.'
        ); item = 'aquaculture:fish_fillet_raw'; q = 4 }
        @{ t = 'Netúnio'; depois = 'Caixa de pesca'; opcional = $true; d = @(
            'Pescando tesouros às vezes vem &enetúnio&r, um metal do fundo do mar para ferramentas e armadura.'
            ''
            'Objetivo: 1 lingote de netúnio.'
        ); item = 'aquaculture:neptunium_ingot' }
    ) }
    @{ t = 'Agricultura mística'; g = 'Começo'; icone = 'mysticalagriculture:inferium_essence'; sub = 'Mystical Agriculture: plantar minério'; m = @(
        @{ t = 'Minério que se planta'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O &eMystical Agriculture&r faz &esementes de recursos&r: ferro, carvão, diamante, até bichos. Elas crescem como trigo.'
            ''
            'Tudo começa com a &eessência de inferium&r. Mine o &eminério de inferium&r nas cavernas (ele também cai de bichos).'
            ''
            'Dica: aperte &eU&r em cima de qualquer essência para ver para que ela serve.'
            ''
            'Objetivo: 16 essências de inferium.'
        ); item = 'mysticalagriculture:inferium_essence'; q = 16; p = 'mysticalagriculture:inferium_essence'; n = 16 }
        @{ t = 'Livro da agricultura'; depois = 'Minério que se planta'; opcional = $true; sub = 'Tutorial do mod'; d = @(
            'O &eguia do Mystical Agriculture&r mostra todas as sementes, as essências, as máquinas e como subir de nível.'
            ''
            'Pegue o seu como prêmio desta missão.'
            ''
            'Clique em &aConcluir&r.'
        ); p = 'patchouli:guide_book'; livro = 'mysticalagriculture:guide' }
        @{ t = 'Prosperidade'; depois = 'Minério que se planta'; d = @(
            'O &eminério de prosperidade&r dá &efragmentos de prosperidade&r. Eles fazem a &ebase de semente&r, o corpo de toda semente.'
            ''
            'Objetivo: 8 fragmentos de prosperidade.'
        ); item = 'mysticalagriculture:prosperity_shard'; q = 8 }
        @{ t = 'Cristal de infusão'; depois = 'Prosperidade'; marco = $true; sub = 'Subir de nível'; d = @(
            'O &ecristal de infusão&r sobe a essência de nível na mesa de trabalho: &e4 essências + o cristal&r dão 1 do nível seguinte.'
            ''
            'Os níveis: &einferium&r, &eprudentium&r, &etertium&r, &eimperium&r e &esupremium&r.'
            ''
            'O cristal gasta com o uso. O &ecristal mestre&r, mais tarde, nunca gasta.'
            ''
            'Objetivo: fazer 1 cristal de infusão.'
        ); item = 'mysticalagriculture:infusion_crystal' }
        @{ t = 'Altar de infusão'; depois = 'Cristal de infusão'; marco = $true; sub = 'Onde as sementes nascem'; d = @(
            'O &ealtar de infusão&r fica no meio de &e8 pedestais&r em volta, com um bloco de espaço.'
            ''
            'Ponha a base de semente no altar e os ingredientes nos pedestais (aperte &eR&r na semente, no JEI).'
            ''
            'Objetivo: fazer 1 altar de infusão.'
        ); item = 'mysticalagriculture:infusion_altar'; p = 'mysticalagriculture:infusion_pedestal'; n = 8 }
        @{ t = 'Varinha'; depois = 'Altar de infusão'; d = @(
            'A &evarinha de infusão&r começa a receita no altar: clique no altar com ela.'
            ''
            'Objetivo: fazer 1 varinha de infusão.'
        ); item = 'mysticalagriculture:wand' }
        @{ t = 'Primeira semente'; depois = 'Varinha'; marco = $true; sub = 'A primeira colheita'; d = @(
            'Faça sua primeira &esemente de recurso&r no altar. Ferro, carvão ou terra são boas para começar.'
            ''
            'Plante em terra arada. Quando crescer, ela dá a &eessência&r do recurso; as essências na mesa viram o item (aperte &eR&r no item, no JEI).'
            ''
            'Colheu a primeira? Clique em &aConcluir&r.'
        ) }
        @{ t = 'Prudentium'; depois = 'Cristal de infusão'; d = @(
            'O segundo nível de essência. Sementes melhores pedem essência mais alta.'
            ''
            'Objetivo: 8 essências de prudentium.'
        ); item = 'mysticalagriculture:prudentium_essence'; q = 8 }
        @{ t = 'Tertium'; depois = 'Prudentium'; d = @(
            'O terceiro nível. Já faz sementes de ouro, redstone e lápis.'
            ''
            'Objetivo: 8 essências de tertium.'
        ); item = 'mysticalagriculture:tertium_essence'; q = 8 }
        @{ t = 'Imperium'; depois = 'Tertium'; d = @(
            'O quarto nível. Sementes de diamante e esmeralda pedem imperium.'
            ''
            'Objetivo: 8 essências de imperium.'
        ); item = 'mysticalagriculture:imperium_essence'; q = 8 }
        @{ t = 'Supremium'; depois = 'Imperium'; marco = $true; d = @(
            'O nível mais alto comum. Sementes de netherita e as mais raras pedem supremium.'
            ''
            'Objetivo: 8 essências de supremium.'
        ); item = 'mysticalagriculture:supremium_essence'; q = 8; p = 'mysticalagriculture:master_infusion_crystal' }
        @{ t = 'Terra mística'; depois = 'Prudentium'; d = @(
            'A &eterra arada de essência&r (um bloco de essência com a enxada) dá mais colheita para sementes do mesmo nível ou abaixo.'
            ''
            'Objetivo: 4 terras aradas de inferium.'
        ); item = 'mysticalagriculture:inferium_farmland'; q = 4 }
        @{ t = 'Acelerador'; depois = 'Terra mística'; d = @(
            'O &eacelerador de crescimento&r embaixo da terra faz as plantas de cima crescerem mais rápido. Empilhe vários.'
            ''
            'Objetivo: fazer 1 acelerador de crescimento.'
        ); item = 'mysticalagriculture:inferium_growth_accelerator' }
        @{ t = 'Fertilizante místico'; depois = 'Terra mística'; opcional = $true; d = @(
            'O &efertilizante místico&r faz uma semente de recurso crescer na hora.'
            ''
            'Objetivo: 4 fertilizantes místicos.'
        ); item = 'mysticalagriculture:mystical_fertilizer'; q = 4 }
        @{ t = 'Ferramentas de essência'; depois = 'Prudentium'; d = @(
            'Com essência e lingotes você faz &eferramentas e armaduras&r de cada nível. Quanto maior o nível, mais forte.'
            ''
            'A &efoice&r colhe uma área de plantas de uma vez.'
            ''
            'Objetivo: fazer 1 foice de inferium.'
        ); item = 'mysticalagriculture:inferium_sickle' }
        @{ t = 'Mesa de melhorias'; depois = 'Ferramentas de essência'; opcional = $true; d = @(
            'Na &emesa de ajustes&r você põe &eaumentos&r nas ferramentas: velocidade, alcance, voar com a armadura e mais.'
            ''
            'Objetivo: fazer 1 mesa de ajustes.'
        ); item = 'mysticalagriculture:tinkering_table' }
        @{ t = 'Sementes de bichos'; depois = 'Primeira semente'; sub = 'Almas'; d = @(
            'Para sementes de bichos (vaca, zumbi, blaze) junte &ealmas&r: mate o bicho com a &eadaga de soulium&r tendo um &epote de almas&r no inventário.'
            ''
            'O soulium vem do &eminério de soulium&r, na pedra de almas do Nether.'
            ''
            'Objetivo: fazer 1 pote de almas.'
        ); item = 'mysticalagriculture:soul_jar'; p = 'mysticalagriculture:soulium_dagger' }
        @{ t = 'Fábrica de essência'; depois = 'Primeira semente'; opcional = $true; d = @(
            'O &ecolhedor&r colhe as plantas em volta sozinho. O &ereprocessador&r transforma semente sobrando em essência.'
            ''
            'Com uma &eestrutura de máquina&r e energia elétrica, a fazenda trabalha sem você.'
            ''
            'Objetivo: fazer 1 colhedor.'
        ); item = 'mysticalagriculture:harvester' }
        @{ t = 'Supremium desperto'; depois = 'Supremium'; opcional = $true; marco = $true; sub = 'O fim do mod'; d = @(
            'O &ealtar do despertar&r, com &evasos de essência&r em volta, faz o &esupremium desperto&r, o material mais forte do mod.'
            ''
            'Objetivo: fazer 1 essência de supremium desperto.'
        ); item = 'mysticalagriculture:awakened_supremium_essence' }
    ) }
    @{ t = 'Construir'; g = 'Começo'; icone = 'mcwroofs:oak_roof'; sub = 'Casas bonitas com móveis de verdade'; m = @(
        @{ t = 'Varinha de construção'; marco = $true; sub = 'Construction Sticks'; d = @(
            'A &evarinha&r repete o bloco em toda a face que você está olhando, usando os blocos do seu inventário. Parede, chão e muro em segundos.'
            ''
            'Mire em um bloco e clique com o botão direito segurando a varinha. Ela mostra antes, em contorno, onde os blocos vão.'
            ''
            'Objetivo: 1 varinha de madeira.'
        ); item = 'constructionstick:wooden_stick' }
        @{ t = 'Varinha de ferro'; depois = 'Varinha de construção'; sub = 'Mais blocos de uma vez'; d = @(
            'Cada material coloca mais blocos de uma vez e dura mais: madeira, cobre, ferro, diamante e netherita.'
            ''
            'Agache e clique com a varinha no ar para abrir as opções: direção, só blocos iguais, aleatório com os blocos da barra.'
            ''
            'Objetivo: 1 varinha de ferro.'
        ); item = 'constructionstick:iron_stick' }
        @{ t = 'Varinha de diamante'; depois = 'Varinha de ferro'; opcional = $true; d = @(
            'A de diamante coloca muito mais blocos e quase não gasta.'
            ''
            'Objetivo: 1 varinha de diamante.'
        ); item = 'constructionstick:diamond_stick' }
        @{ t = 'Melhorias da varinha'; depois = 'Varinha de ferro'; opcional = $true; sub = 'Mesa de ferraria'; d = @(
            'Moldes de melhoria vão na &emesa de ferraria&r com a varinha: &aanjo&r (coloca no ar), &atroca&r (troca blocos pelo da outra mão), &adestruição&r e &ainquebrável&r.'
            ''
            'Objetivo: 1 molde de melhoria de anjo.'
        ); item = 'constructionstick:template_angel' }
        @{ t = 'Telhado de verdade'; marco = $true; depois = 'Varinha de construção'; sub = 'Macaw''s Roofs'; d = @(
            'Chega de telhado de escada: o &eMacaw''s Roofs&r tem telhados com inclinação, cumeeira e beiral em todas as madeiras e pedras.'
            ''
            'Procure &e@mcwroofs&r no JEI para ver todos.'
            ''
            'Objetivo: 8 telhados de carvalho.'
        ); item = 'mcwroofs:oak_roof'; q = 8 }
        @{ t = 'Janela'; depois = 'Varinha de construção'; sub = 'Macaw''s Windows'; d = @(
            'Janelas de verdade, persianas, venezianas e &ecortinas&r (coloque o varão e clique com lã).'
            ''
            'Objetivo: 4 janelas de carvalho.'
        ); item = 'mcwwindows:oak_window'; q = 4 }
        @{ t = 'Porta diferente'; depois = 'Varinha de construção'; sub = 'Macaw''s Doors'; d = @(
            'Portas de celeiro, de vidro, japonesa, de faroeste, de garagem e muitas outras.'
            ''
            'Objetivo: 1 porta de celeiro.'
        ); item = 'mcwdoors:oak_barn_door' }
        @{ t = 'Cerca bonita'; depois = 'Varinha de construção'; opcional = $true; sub = 'Macaw''s Fences and Walls'; d = @(
            'Cercas de estaca, de fazenda, de arame e portões curvos, todos no estilo do Minecraft.'
            ''
            'Objetivo: 8 cercas de estacas.'
        ); item = 'mcwfences:oak_picket_fence'; q = 8 }
        @{ t = 'Ponte'; depois = 'Varinha de construção'; opcional = $true; sub = 'Macaw''s Bridges'; d = @(
            'Pontes de corda, de tronco, de ferro e de vidro. Elas se ajustam sozinhas quando você coloca uma do lado da outra.'
            ''
            'Objetivo: 8 pontes de corda.'
        ); item = 'mcwbridges:rope_oak_bridge'; q = 8 }
        @{ t = 'Primeiros móveis'; marco = $true; depois = 'Varinha de construção'; sub = 'Macaw''s Furniture'; d = @(
            'Mesas, cadeiras, gavetas, guarda-roupas e armários de cozinha em todas as madeiras.'
            ''
            'Muitos guardam itens: gavetas e guarda-roupas funcionam como baús. Clique com o botão direito numa cadeira para sentar.'
            ''
            'Objetivo: 1 cadeira de carvalho.'
        ); item = 'mcwfurnitures:oak_chair' }
        @{ t = 'Casa aconchegante'; depois = 'Primeiros móveis'; sub = 'Handcrafted'; d = @(
            'Sofás, camas bonitas, criados-mudos, prateleiras e almofadas no estilo do Minecraft.'
            ''
            'O &emartelo&r do Handcrafted muda o formato de alguns móveis: clique com ele no bloco.'
            ''
            'Objetivo: 1 sofá de carvalho.'
        ); item = 'handcrafted:oak_couch'; p = 'handcrafted:hammer' }
        @{ t = 'Troféu'; depois = 'Casa aconchegante'; opcional = $true; sub = 'Handcrafted'; d = @(
            'Pendure na parede o troféu de um bicho ou monstro que você venceu: urso, creeper, blaze e outros.'
            ''
            'Objetivo: 1 troféu de creeper.'
        ); item = 'handcrafted:creeper_trophy' }
        @{ t = 'Móveis que funcionam'; depois = 'Primeiros móveis'; marco = $true; sub = 'Furniture Refurbished'; d = @(
            'O &eFurniture Refurbished&r tem móveis que fazem coisas: geladeira que guarda comida, fogão que cozinha, pia com água, TV, computador e campainha.'
            ''
            'Os móveis do mod saem da &ebancada&r dele. Alguns, como luzes e TV, precisam de &eenergia&r do próprio mod: veja com &eU&r em cima deles.'
            ''
            'Objetivo: 1 geladeira.'
        ); item = 'refurbished_furniture:light_fridge' }
        @{ t = 'Correio'; depois = 'Móveis que funcionam'; opcional = $true; sub = 'Furniture Refurbished'; d = @(
            'Coloque uma &ecaixa de correio&r na frente de casa e dê um nome a ela. Os amigos podem mandar itens para ela de longe. Veja como com &eU&r em cima da caixa.'
            ''
            'Objetivo: 1 caixa de correio.'
        ); item = 'refurbished_furniture:oak_mail_box' }
        @{ t = 'Pote'; marco = $true; depois = 'Varinha de construção'; sub = 'Supplementaries'; d = @(
            'O &epote&r guarda líquidos, biscoitos e até &abichinhos&r: vagalumes, peixes e lesmas. Clique no bicho com o pote vazio.'
            ''
            'Objetivo: 1 pote.'
        ); item = 'supplementaries:jar' }
        @{ t = 'Placa de direção'; depois = 'Pote'; sub = 'Supplementaries'; d = @(
            'A &eplaca de direção&r tem duas setas. Escreva nelas o nome dos lugares (casa, mina, vila) e gire para apontar o caminho.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Corda'; depois = 'Pote'; d = @(
            'A &ecorda&r do Supplementaries serve para &asubir e descer&r em buracos fundos. Clique com mais corda nela para ela descer mais.'
            ''
            'Objetivo: 16 cordas.'
        ); item = 'supplementaries:rope'; q = 16 }
        @{ t = 'Estilingue'; depois = 'Pote'; opcional = $true; sub = 'Supplementaries'; d = @(
            'O &eestilingue&r atira qualquer item. Com tochas, ele ilumina caverna de longe.'
            ''
            'Objetivo: 1 estilingue.'
        ); item = 'supplementaries:slingshot' }
        @{ t = 'Aljava'; depois = 'Pote'; opcional = $true; sub = 'Supplementaries'; d = @(
            'A &ealjava&r guarda vários tipos de flecha num espaço só. A tecla &eAlt + V&r troca a flecha.'
            ''
            'Objetivo: 1 aljava.'
        ); item = 'supplementaries:quiver' }
        @{ t = 'Globo e enfeites'; depois = 'Pote'; opcional = $true; sub = 'Supplementaries'; d = @(
            'Globo que gira, relógio de parede, fole, torneira, vaso de flor, cofre: o Supplementaries tem dezenas de blocos. Veja com &e@supplementaries&r no JEI.'
            ''
            'Objetivo: 1 globo.'
        ); item = 'supplementaries:globe' }
        @{ t = 'Decoração'; depois = 'Varinha de construção'; sub = 'Beautify'; d = @(
            'Persianas, porta-retratos, treliça para plantas, lâmpadas e vasos pendurados.'
            ''
            'Objetivo: 1 moldura de quadro de carvalho.'
        ); item = 'beautify:oak_picture_frame' }
        @{ t = 'Vaso pendurado'; depois = 'Decoração'; opcional = $true; sub = 'Beautify'; d = @(
            'Pendure no teto e coloque uma flor dentro.'
            ''
            'Objetivo: 1 vaso pendurado.'
        ); item = 'beautify:hanging_pot' }
        @{ t = 'Móveis do Create'; depois = 'Primeiros móveis'; opcional = $true; sub = 'Create: Interiors'; d = @(
            'Bancos e cadeiras no estilo do Create. Dá para sentar, inclusive em trens e máquinas que andam.'
            ''
            'Objetivo: 1 cadeira de alga.'
        ); item = 'interiors:kelp_chair' }
        @{ t = 'Tapete embaixo de tudo'; mod = @('underlay'); depois = 'Varinha de construção'; opcional = $true; sub = 'Underlay'; d = @(
            'Com o &eUnderlay&r você põe &etapete&r, laje, alçapão, botão ou trilho &eembaixo&r de baús, camas, placas e tochas.'
            'Clique com o bloco na face de baixo. Clique de novo com outro para trocar; clique esquerdo tira.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Cinzel'; marco = $true; depois = 'Varinha de construção'; mod = @('rechiseled'); sub = 'Rechiseled'; d = @(
            'O &eRechiseled&r transforma blocos comuns em &emilhares de variações&r: tijolos, ladrilhos, mosaicos, vigas.'
            ''
            'Faça um &ecinzel&r, abra com o botão direito e coloque blocos dentro para escolher o desenho.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Ladrilho de pedra'; depois = 'Cinzel'; d = @(
            'Use o cinzel na pedra e faça uma &elaje de ladrilhos grandes de pedra&r.'
            ''
            'Objetivo: 4 lajes de ladrilhos grandes de pedra.'
        ); item = 'rechiseled:stone_big_tiles_slab'; q = 4 }
        @{ t = 'Graveto'; marco = $true; depois = 'Varinha de construção'; sub = 'Twigs'; d = @(
            'O &eTwigs&r espalha &egravetos&r e &epedrinhas&r pelo chão e traz pedras e blocos novos.'
            ''
            'Pegue um graveto do chão.'
            ''
            'Objetivo: 1 graveto.'
        ); item = 'twigs:twig' }
        @{ t = 'Pedrinha'; depois = 'Graveto'; d = @(
            'A &epedrinha&r do chão pode ser jogada como uma bola de neve.'
            ''
            'Objetivo: 1 pedrinha.'
        ); item = 'twigs:pebble' }
        @{ t = 'Palha de bambu'; depois = 'Graveto'; d = @(
            'A &epalha de bambu&r faz telhados de cabana.'
            ''
            'Objetivo: 8 palhas de bambu.'
        ); item = 'twigs:bamboo_thatch'; q = 8 }
        @{ t = 'Lâmpada do Twigs'; depois = 'Graveto'; d = @(
            'Uma &elâmpada&r de ferro que liga e desliga.'
            ''
            'Objetivo: 1 lâmpada do Twigs.'
        ); item = 'twigs:lamp' }
        @{ t = 'Xisto'; depois = 'Graveto'; d = @(
            'O &existo&r é uma pedra nova que aparece nas montanhas.'
            ''
            'Objetivo: 8 xistos.'
        ); item = 'twigs:schist'; q = 8 }
    ) }
    @{ t = 'Decorar'; g = 'Começo'; icone = 'mcwfurnitures:oak_wardrobe'; sub = 'Móveis, telhados, janelas, portas e enfeites'; m = @(
        @{ t = 'Casa com cara de casa'; marco = $true; mod = @('bubblellaneous'); sub = 'Comece por aqui'; d = @(
            'O pack tem &emilhares de blocos de decoração&r: móveis, telhados, janelas, portas, pontes, cercas e enfeites.'
            ''
            'Quase todos saem de &emadeira, pedra e vidro&r. Procure no JEI pelo nome do mod: &e@mcw&r (Macaw''s), &e@handcrafted&r, &e@beautify&r, &e@bubblellaneous&r.'
            ''
            'Cada ramo deste capítulo mostra um mod. Não precisa fazer tudo: escolha o que combina com a sua casa.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Telhado de verdade'; marco = $true; depois = 'Casa com cara de casa'; sub = 'Macaw''s Roofs'; d = @(
            'O &eMacaw''s Roofs&r troca as escadas por &etelhados de verdade&r, com várias inclinações.'
            ''
            'Faça um &etelhado de carvalho&r.'
            ''
            'Objetivo: 8 telhados de carvalho.'
        ); item = 'mcwroofs:oak_roof'; q = 8 }
        @{ t = 'Sótão'; depois = 'Telhado de verdade'; d = @(
            'O &etelhado de sótão&r deixa espaço embaixo para um quarto.'
            ''
            'Objetivo: 1 telhado de sótão.'
        ); item = 'mcwroofs:oak_attic_roof' }
        @{ t = 'Cumeeira'; depois = 'Telhado de verdade'; d = @(
            'A &ecumeeira&r fecha o topo onde as duas águas do telhado se encontram.'
            ''
            'Objetivo: 1 cumeeira.'
        ); item = 'mcwroofs:oak_top_roof' }
        @{ t = 'Telhado íngreme'; depois = 'Telhado de verdade'; d = @(
            'O &etelhado íngreme&r deixa a casa alta e pontuda.'
            ''
            'Objetivo: 1 telhado íngreme.'
        ); item = 'mcwroofs:oak_steep_roof' }
        @{ t = 'Beiral'; depois = 'Telhado íngreme'; opcional = $true; d = @(
            'O &etelhado de baixo&r faz a ponta que passa da parede.'
            ''
            'Objetivo: 1 telhado de baixo.'
        ); item = 'mcwroofs:oak_lower_roof' }
        @{ t = 'Íngreme com degrau'; depois = 'Telhado íngreme'; opcional = $true; d = @(
            'Peça para juntar o telhado íngreme com o comum.'
            ''
            'Objetivo: 1 telhado íngreme com degrau.'
        ); item = 'mcwroofs:oak_upper_steep_roof' }
        @{ t = 'Telhado de tábuas'; depois = 'Telhado de verdade'; opcional = $true; d = @(
            'A mesma família de telhados, com textura de &etábuas&r.'
            ''
            'Objetivo: 1 telhado de tábuas.'
        ); item = 'mcwroofs:oak_planks_roof' }
        @{ t = 'Telhado de pedra'; depois = 'Telhado de verdade'; d = @(
            'Telhados de &epedra&r para castelos e casas mais fortes.'
            ''
            'Objetivo: 1 telhado de pedra.'
        ); item = 'mcwroofs:stone_roof' }
        @{ t = 'Sótão escuro'; depois = 'Sótão'; opcional = $true; d = @(
            'Misture madeiras: um sótão de &ecarvalho escuro&r.'
            ''
            'Objetivo: 1 sótão de carvalho escuro.'
        ); item = 'mcwroofs:dark_oak_attic_roof' }
        @{ t = 'Sótão de pedra'; depois = 'Telhado de pedra'; opcional = $true; d = @(
            'O sótão também existe em pedra.'
            ''
            'Objetivo: 1 sótão de pedra.'
        ); item = 'mcwroofs:stone_attic_roof' }
        @{ t = 'Móveis'; marco = $true; depois = 'Casa com cara de casa'; sub = 'Macaw''s Furniture'; d = @(
            'O &eMacaw''s Furniture&r tem guarda-roupas, gavetas, mesas, cadeiras e balcões. Muitos &aguardam itens&r como um baú.'
            ''
            'Faça um &eguarda-roupa de carvalho&r.'
            ''
            'Objetivo: 1 guarda-roupa de carvalho.'
        ); item = 'mcwfurnitures:oak_wardrobe' }
        @{ t = 'Gaveta'; depois = 'Móveis'; d = @(
            'A &egaveta&r guarda itens e serve de criado-mudo.'
            ''
            'Objetivo: 1 gaveta.'
        ); item = 'mcwfurnitures:oak_drawer' }
        @{ t = 'Mesa'; depois = 'Móveis'; d = @(
            'Uma &emesa&r para a sala ou a cozinha.'
            ''
            'Objetivo: 1 mesa.'
        ); item = 'mcwfurnitures:oak_table' }
        @{ t = 'Cadeira'; depois = 'Mesa'; d = @(
            'Clique com o botão direito em uma &ecadeira&r para sentar.'
            ''
            'Objetivo: 4 cadeiras.'
        ); item = 'mcwfurnitures:oak_chair'; q = 4 }
        @{ t = 'Estante'; depois = 'Móveis'; d = @(
            'Uma &eestante&r de livros.'
            ''
            'Objetivo: 1 estante.'
        ); item = 'mcwfurnitures:oak_bookshelf' }
        @{ t = 'Escrivaninha'; depois = 'Móveis'; opcional = $true; d = @(
            'Uma &eescrivaninha&r para o escritório.'
            ''
            'Objetivo: 1 escrivaninha.'
        ); item = 'mcwfurnitures:oak_desk' }
        @{ t = 'Balcão'; depois = 'Móveis'; d = @(
            'O &ebalcão&r monta a cozinha.'
            ''
            'Objetivo: 4 balcões.'
        ); item = 'mcwfurnitures:oak_counter'; q = 4 }
        @{ t = 'Balcão com gavetas'; depois = 'Balcão'; opcional = $true; d = @(
            'O balcão também pode guardar itens.'
            ''
            'Objetivo: 1 balcão com gavetas.'
        ); item = 'mcwfurnitures:oak_drawer_counter' }
        @{ t = 'Mesinha de centro'; depois = 'Mesa'; opcional = $true; d = @(
            'Uma &emesinha de centro&r para a sala.'
            ''
            'Objetivo: 1 mesinha de centro.'
        ); item = 'mcwfurnitures:oak_coffee_table' }
        @{ t = 'Janela'; marco = $true; depois = 'Casa com cara de casa'; sub = 'Macaw''s Windows'; d = @(
            'O &eMacaw''s Windows&r tem janelas com moldura, persianas, venezianas e cortinas.'
            ''
            'Objetivo: 4 janelas de carvalho.'
        ); item = 'mcwwindows:oak_window'; q = 4 }
        @{ t = 'Janela de quatro'; depois = 'Janela'; d = @(
            'Uma janela dividida em &equatro vidros&r.'
            ''
            'Objetivo: 1 janela de quatro.'
        ); item = 'mcwwindows:oak_four_window' }
        @{ t = 'Janela de pedra'; depois = 'Janela'; d = @(
            'Janela com moldura de &epedra&r.'
            ''
            'Objetivo: 1 janela de pedra.'
        ); item = 'mcwwindows:stone_window' }
        @{ t = 'Persiana'; depois = 'Janela'; d = @(
            'A &epersiana&r abre e fecha com o botão direito.'
            ''
            'Objetivo: 1 persiana.'
        ); item = 'mcwwindows:oak_blinds' }
        @{ t = 'Veneziana'; depois = 'Persiana'; d = @(
            'A &eveneziana&r vai do lado de fora da janela.'
            ''
            'Objetivo: 1 veneziana.'
        ); item = 'mcwwindows:oak_shutter' }
        @{ t = 'Seteira'; depois = 'Janela de pedra'; opcional = $true; d = @(
            'A &eseteira&r é a janelinha estreita de castelo.'
            ''
            'Objetivo: 1 seteira.'
        ); item = 'mcwwindows:stone_brick_arrow_slit' }
        @{ t = 'Janela gótica'; depois = 'Janela de pedra'; opcional = $true; d = @(
            'Uma janela &egótica&r de tijolos de pedra.'
            ''
            'Objetivo: 1 janela gótica.'
        ); item = 'mcwwindows:stone_brick_gothic' }
        @{ t = 'Parapeito'; depois = 'Janela'; opcional = $true; d = @(
            'O &eparapeito&r enfeita a parede embaixo da janela.'
            ''
            'Objetivo: 1 parapeito.'
        ); item = 'mcwwindows:oak_plank_parapet' }
        @{ t = 'Janela de tronco'; depois = 'Janela'; opcional = $true; d = @(
            'Moldura de &etronco descascado&r.'
            ''
            'Objetivo: 1 janela de tronco.'
        ); item = 'mcwwindows:stripped_oak_log_window' }
        @{ t = 'Porta nova'; depois = 'Casa com cara de casa'; sub = 'Macaw''s Doors'; d = @(
            'O &eMacaw''s Doors&r tem portas de todos os estilos: celeiro, japonesa, moderna, de praia.'
            ''
            'Objetivo: 1 porta de casa de campo.'
        ); item = 'mcwdoors:oak_cottage_door' }
        @{ t = 'Porta de celeiro'; depois = 'Porta nova'; d = @(
            'Uma &eporta de celeiro&r larga.'
            ''
            'Objetivo: 1 porta de celeiro.'
        ); item = 'mcwdoors:oak_barn_door' }
        @{ t = 'Porta japonesa'; depois = 'Porta nova'; d = @(
            'Uma porta &ejaponesa&r de correr.'
            ''
            'Objetivo: 1 porta japonesa.'
        ); item = 'mcwdoors:oak_japanese_door' }
        @{ t = 'Porta moderna'; depois = 'Porta nova'; d = @(
            'Uma porta &emoderna&r.'
            ''
            'Objetivo: 1 porta moderna.'
        ); item = 'mcwdoors:oak_modern_door' }
        @{ t = 'Porta de vidro'; depois = 'Porta de celeiro'; opcional = $true; d = @(
            'Porta de celeiro com &evidro&r.'
            ''
            'Objetivo: 1 porta de vidro.'
        ); item = 'mcwdoors:oak_barn_glass_door' }
        @{ t = 'Porta de praia'; depois = 'Porta nova'; opcional = $true; d = @(
            'Uma porta de &epraia&r.'
            ''
            'Objetivo: 1 porta de praia.'
        ); item = 'mcwdoors:oak_beach_door' }
        @{ t = 'Porta de papel'; depois = 'Porta japonesa'; opcional = $true; d = @(
            'Uma porta de &epapel&r.'
            ''
            'Objetivo: 1 porta de papel.'
        ); item = 'mcwdoors:oak_paper_door' }
        @{ t = 'Porta de quatro painéis'; depois = 'Porta nova'; opcional = $true; d = @(
            'A porta clássica de &equatro painéis&r.'
            ''
            'Objetivo: 1 porta de quatro painéis.'
        ); item = 'mcwdoors:oak_four_panel_door' }
        @{ t = 'Porta escura'; depois = 'Porta moderna'; opcional = $true; d = @(
            'Uma porta moderna de &ecarvalho escuro&r.'
            ''
            'Objetivo: 1 porta escura.'
        ); item = 'mcwdoors:dark_oak_modern_door' }
        @{ t = 'Ponte'; depois = 'Casa com cara de casa'; sub = 'Macaw''s Bridges'; d = @(
            'O &eMacaw''s Bridges&r tem pontes de corda, de tronco, de pedra e de ferro.'
            ''
            'Faça uma &eponte de corda&r.'
            ''
            'Objetivo: 8 pontes de corda.'
        ); item = 'mcwbridges:rope_oak_bridge'; q = 8 }
        @{ t = 'Ponte de tronco'; depois = 'Ponte'; d = @(
            'Uma ponte de &etronco&r.'
            ''
            'Objetivo: 1 ponte de tronco.'
        ); item = 'mcwbridges:oak_log_bridge_middle' }
        @{ t = 'Ponte de pedra'; depois = 'Ponte'; d = @(
            'Uma ponte de &etijolos de pedra&r.'
            ''
            'Objetivo: 1 ponte de pedra.'
        ); item = 'mcwbridges:stone_brick_bridge' }
        @{ t = 'Pilar de ponte'; depois = 'Ponte de pedra'; d = @(
            'O &epilar&r segura a ponte por baixo.'
            ''
            'Objetivo: 1 pilar de ponte.'
        ); item = 'mcwbridges:stone_bridge_pier' }
        @{ t = 'Escada de ponte'; depois = 'Ponte de pedra'; d = @(
            'A &eescada&r sobe até a ponte.'
            ''
            'Objetivo: 1 escada de ponte.'
        ); item = 'mcwbridges:stone_brick_bridge_stair' }
        @{ t = 'Ponte de ferro'; depois = 'Ponte'; opcional = $true; d = @(
            'Uma ponte de &eferro&r.'
            ''
            'Objetivo: 1 ponte de ferro.'
        ); item = 'mcwbridges:iron_bridge' }
        @{ t = 'Ponte de vidro'; depois = 'Ponte'; opcional = $true; d = @(
            'Uma ponte de &evidro&r.'
            ''
            'Objetivo: 1 ponte de vidro.'
        ); item = 'mcwbridges:glass_bridge' }
        @{ t = 'Ponte de trilho'; depois = 'Ponte'; opcional = $true; d = @(
            'Ponte com &etrilho&r de madeira.'
            ''
            'Objetivo: 1 ponte de trilho.'
        ); item = 'mcwbridges:oak_rail_bridge' }
        @{ t = 'Ponte de tijolos'; depois = 'Ponte de pedra'; opcional = $true; d = @(
            'Uma ponte de &etijolos&r.'
            ''
            'Objetivo: 1 ponte de tijolos.'
        ); item = 'mcwbridges:brick_bridge' }
        @{ t = 'Cerca de estacas'; depois = 'Casa com cara de casa'; sub = 'Macaw''s Fences and Walls'; d = @(
            'O &eMacaw''s Fences and Walls&r tem cercas, muros e portões novos.'
            ''
            'Objetivo: 8 cercas de estacas.'
        ); item = 'mcwfences:oak_picket_fence'; q = 8 }
        @{ t = 'Paliçada'; depois = 'Cerca de estacas'; d = @(
            'Uma &epaliçada&r de troncos.'
            ''
            'Objetivo: 1 paliçada.'
        ); item = 'mcwfences:oak_stockade_fence' }
        @{ t = 'Cerca de cavalo'; depois = 'Cerca de estacas'; d = @(
            'A &ecerca de cavalo&r para o pasto.'
            ''
            'Objetivo: 1 cerca de cavalo.'
        ); item = 'mcwfences:oak_horse_fence' }
        @{ t = 'Cerca de arame'; depois = 'Cerca de estacas'; d = @(
            'Uma cerca de &earame&r.'
            ''
            'Objetivo: 1 cerca de arame.'
        ); item = 'mcwfences:oak_wired_fence' }
        @{ t = 'Portão'; depois = 'Cerca de estacas'; d = @(
            'Um &eportão&r curvo.'
            ''
            'Objetivo: 1 portão.'
        ); item = 'mcwfences:oak_curved_gate' }
        @{ t = 'Cerca viva'; depois = 'Cerca de estacas'; opcional = $true; d = @(
            'Uma &ecerca viva&r de folhas.'
            ''
            'Objetivo: 1 cerca viva.'
        ); item = 'mcwfences:oak_hedge' }
        @{ t = 'Muro de pedra'; depois = 'Cerca de estacas'; opcional = $true; d = @(
            'Um muro de &epilar de pedra&r.'
            ''
            'Objetivo: 1 muro de pedra.'
        ); item = 'mcwfences:stone_pillar_wall' }
        @{ t = 'Muro com grama'; depois = 'Muro de pedra'; opcional = $true; d = @(
            'Um muro de pedra com &egrama&r em cima.'
            ''
            'Objetivo: 1 muro com grama.'
        ); item = 'mcwfences:stone_grass_topped_wall' }
        @{ t = 'Portão pirâmide'; depois = 'Portão'; opcional = $true; d = @(
            'Um portão com topo em &epirâmide&r.'
            ''
            'Objetivo: 1 portão pirâmide.'
        ); item = 'mcwfences:oak_pyramid_gate' }
        @{ t = 'Feito à mão'; marco = $true; depois = 'Casa com cara de casa'; sub = 'Handcrafted'; d = @(
            'O &eHandcrafted&r tem móveis com almofadas, louças, troféus e enfeites.'
            ''
            'Faça um &esofá&r.'
            ''
            'Objetivo: 1 sofá de carvalho.'
        ); item = 'handcrafted:oak_couch' }
        @{ t = 'Cama chique'; depois = 'Feito à mão'; d = @(
            'Uma &ecama chique&r com dossel.'
            ''
            'Objetivo: 1 cama chique.'
        ); item = 'handcrafted:oak_fancy_bed' }
        @{ t = 'Criado-mudo'; depois = 'Feito à mão'; d = @(
            'Um &ecriado-mudo&r para o lado da cama.'
            ''
            'Objetivo: 1 criado-mudo.'
        ); item = 'handcrafted:oak_nightstand' }
        @{ t = 'Banco de jantar'; depois = 'Feito à mão'; d = @(
            'Um &ebanco de jantar&r.'
            ''
            'Objetivo: 1 banco de jantar.'
        ); item = 'handcrafted:oak_dining_bench' }
        @{ t = 'Prateleira'; depois = 'Feito à mão'; d = @(
            'Uma &eprateleira&r que mostra os itens em cima.'
            ''
            'Objetivo: 1 prateleira.'
        ); item = 'handcrafted:oak_shelf' }
        @{ t = 'Coifa'; depois = 'Feito à mão'; d = @(
            'A &ecoifa&r da cozinha.'
            ''
            'Objetivo: 1 coifa.'
        ); item = 'handcrafted:kitchen_hood' }
        @{ t = 'Acabamento de pilar'; depois = 'Feito à mão'; opcional = $true; d = @(
            'Os &eacabamentos&r enfeitam cantos e pilares.'
            ''
            'Objetivo: 1 acabamento de pilar.'
        ); item = 'handcrafted:oak_pillar_trim' }
        @{ t = 'Vaso dourado'; depois = 'Feito à mão'; opcional = $true; d = @(
            'Um &evaso dourado&r.'
            ''
            'Objetivo: 1 vaso dourado.'
        ); item = 'handcrafted:golden_wide_pot' }
        @{ t = 'Troféu'; depois = 'Feito à mão'; opcional = $true; d = @(
            'Os &etroféus&r de bichos enfeitam a parede.'
            ''
            'Objetivo: 1 troféu de raposa.'
        ); item = 'handcrafted:fox_trophy' }
        @{ t = 'Luminária'; depois = 'Casa com cara de casa'; sub = 'Beautify'; d = @(
            'O &eBeautify&r tem luminárias, cordas, vasos pendurados e quadros.'
            ''
            'Objetivo: 1 luminária de pote.'
        ); item = 'beautify:lamp_jar' }
        @{ t = 'Vaso pendurado'; depois = 'Luminária'; d = @(
            'Um &evaso pendurado&r. Ponha uma flor dentro.'
            ''
            'Objetivo: 1 vaso pendurado.'
        ); item = 'beautify:hanging_pot' }
        @{ t = 'Quadro'; depois = 'Luminária'; d = @(
            'Uma &emoldura de quadro&r.'
            ''
            'Objetivo: 1 moldura de quadro.'
        ); item = 'beautify:oak_picture_frame' }
        @{ t = 'Pilha de livros'; depois = 'Luminária'; opcional = $true; d = @(
            'Uma &epilha de livros&r para a mesa.'
            ''
            'Objetivo: 1 pilha de livros.'
        ); item = 'beautify:bookstack' }
        @{ t = 'Treliça'; depois = 'Luminária'; opcional = $true; d = @(
            'A &etreliça&r segura plantas na parede.'
            ''
            'Objetivo: 1 treliça.'
        ); item = 'beautify:oak_trellis' }
        @{ t = 'Gadget de construção'; marco = $true; depois = 'Casa com cara de casa'; sub = 'Building Gadgets'; d = @(
            'O &egadget de construção&r coloca vários blocos de uma vez, gastando energia. Recarregue em uma máquina de energia.'
            ''
            'Objetivo: 1 gadget de construção.'
        ); item = 'buildinggadgets2:gadget_building' }
        @{ t = 'Livro dos gadgets'; depois = 'Gadget de construção'; opcional = $true; sub = 'Tutorial do Building Gadgets'; d = @(
            'O livro do &eBuilding Gadgets&r explica cada gadget: construir, trocar, copiar e colar, destruir.'
            ''
            'Pegue o seu como prêmio desta missão.'
            ''
            'Clique em &aConcluir&r e pegue o livro de prêmio.'
        ); p = 'patchouli:guide_book'; livro = 'buildinggadgets2:buildinggadgets2book' }
        @{ t = 'Copiar e colar'; depois = 'Gadget de construção'; d = @(
            'O gadget de &ecopiar e colar&r copia uma construção e cola em outro lugar.'
            ''
            'Objetivo: 1 gadget de copiar e colar.'
        ); item = 'buildinggadgets2:gadget_copy_paste' }
        @{ t = 'Gadget de destruição'; depois = 'Gadget de construção'; opcional = $true; d = @(
            'Apaga uma área de blocos de uma vez.'
            ''
            'Objetivo: 1 gadget de destruição.'
        ); item = 'buildinggadgets2:gadget_destruction' }
        @{ t = 'Poste de rua'; marco = $true; depois = 'Casa com cara de casa'; sub = 'Macaw''s Lights and Lamps'; d = @(
            'O &eMacaw''s Lights and Lamps&r tem postes, lustres, tochas tiki e luminárias de jardim.'
            ''
            'Objetivo: 1 poste de rua clássico.'
        ); item = 'mcwlights:classic_street_lamp' }
        @{ t = 'Tocha tiki'; depois = 'Poste de rua'; d = @(
            'Uma &etocha tiki&r para o jardim ou a praia.'
            ''
            'Objetivo: 4 tochas tiki.'
        ); item = 'mcwlights:oak_tiki_torch'; q = 4 }
        @{ t = 'Lustre'; depois = 'Poste de rua'; d = @(
            'Um &elustre de ferro&r para o salão.'
            ''
            'Objetivo: 1 lustre.'
        ); item = 'mcwlights:iron_chandelier' }
        @{ t = 'Ventilador de teto'; depois = 'Lustre'; d = @(
            'O &eventilador de teto com luz&r gira de verdade.'
            ''
            'Objetivo: 1 ventilador de teto.'
        ); item = 'mcwlights:oak_ceiling_fan_light' }
        @{ t = 'Luz de jardim'; depois = 'Poste de rua'; d = @(
            'Uma &eluz de jardim&r baixinha para o caminho.'
            ''
            'Objetivo: 4 luzes de jardim.'
        ); item = 'mcwlights:garden_light'; q = 4 }
        @{ t = 'Caminho de tábuas'; depois = 'Casa com cara de casa'; sub = 'Macaw''s Paths and Pavings'; d = @(
            'O &eMacaw''s Paths and Pavings&r tem caminhos e calçamentos de madeira e pedra.'
            ''
            'Objetivo: 8 caminhos de tábuas.'
        ); item = 'mcwpaths:oak_planks_path'; q = 8 }
        @{ t = 'Calçamento'; depois = 'Caminho de tábuas'; d = @(
            'Um &ecalçamento quadrado de pedregulho&r.'
            ''
            'Objetivo: 8 calçamentos de pedregulho.'
        ); item = 'mcwpaths:cobblestone_square_paving'; q = 8 }
        @{ t = 'Laje de pedra'; depois = 'Caminho de tábuas'; d = @(
            'Um caminho de &elajes de pedra&r.'
            ''
            'Objetivo: 8 lajes de pedra.'
        ); item = 'mcwpaths:stone_flagstone'; q = 8 }
        @{ t = 'Trilha de terra'; depois = 'Caminho de tábuas'; opcional = $true; d = @(
            'Um bloco de &etrilha de terra&r inteiro.'
            ''
            'Objetivo: 8 trilhas de terra.'
        ); item = 'mcwpaths:dirt_path_block'; q = 8 }
        @{ t = 'Árvore de Natal'; depois = 'Casa com cara de casa'; sub = 'Macaw''s Holidays'; d = @(
            'O &eMacaw''s Holidays&r tem enfeites de Natal e de Halloween.'
            ''
            'Comece pela &ebase da árvore de Natal&r e empilhe as outras partes.'
            ''
            'Objetivo: 1 base de árvore de Natal.'
        ); item = 'mcwholidays:christmas_tree_base' }
        @{ t = 'Guirlanda'; depois = 'Árvore de Natal'; d = @(
            'Uma &eguirlanda&r para a porta.'
            ''
            'Objetivo: 1 guirlanda.'
        ); item = 'mcwholidays:garland' }
        @{ t = 'Abóbora esculpida'; depois = 'Casa com cara de casa'; d = @(
            'Uma &eabóbora sorridente&r para o Halloween.'
            ''
            'Objetivo: 1 abóbora esculpida.'
        ); item = 'mcwholidays:carved_friendly_pumpkin' }
        @{ t = 'Lápide'; depois = 'Abóbora esculpida'; opcional = $true; d = @(
            'Uma &elápide&r para um cemitério assustador.'
            ''
            'Objetivo: 1 lápide.'
        ); item = 'mcwholidays:gravestone' }
        @{ t = 'Vidro limpo'; depois = 'Casa com cara de casa'; sub = 'Connected Glass'; d = @(
            'O &eConnected Glass&r tem vidros que &ajuntam as bordas&r quando ficam lado a lado, como uma janela grande só.'
            ''
            'Objetivo: 8 vidros limpos.'
        ); item = 'connectedglass:clear_glass'; q = 8 }
        @{ t = 'Vidro sem borda'; depois = 'Vidro limpo'; d = @(
            'O &evidro conectado&r some com as bordas entre os blocos.'
            ''
            'Objetivo: 8 vidros sem borda.'
        ); item = 'connectedglass:borderless_glass'; q = 8 }
        @{ t = 'Vidro arranhado'; depois = 'Vidro limpo'; d = @(
            'Um &evidro arranhado&r, com cara de antigo.'
            ''
            'Objetivo: 8 vidros arranhados.'
        ); item = 'connectedglass:scratched_glass'; q = 8 }
        @{ t = 'Painel limpo'; depois = 'Vidro limpo'; d = @(
            'O &epainel de vidro limpo&r para janelas finas.'
            ''
            'Objetivo: 8 painéis de vidro limpo.'
        ); item = 'connectedglass:clear_glass_pane'; q = 8 }
        @{ t = 'Vidro azul conectado'; depois = 'Vidro sem borda'; opcional = $true; d = @(
            'Os vidros conectados também vêm em cores.'
            ''
            'Objetivo: 8 vidros azuis conectados.'
        ); item = 'connectedglass:borderless_glass_blue'; q = 8 }
    ) }
    @{ t = 'Animais'; g = 'Começo'; icone = 'alexsmobs:banana'; sub = 'Bichos novos, pets e dragões'; m = @(
        @{ t = 'Dicionário animal'; marco = $true; sub = 'Alex''s Mobs'; d = @(
            'O pack tem &amais de 150 bichos novos&r. O &eDicionário animal&r explica cada um do Alex''s Mobs: onde vive, o que come e como domesticar.'
            ''
            'Mire em qualquer bicho para ver o nome e o mod no topo da tela. Bicho desconhecido? Procure o nome no JEI.'
            ''
            'Objetivo: pegar o Dicionário animal.'
        ); item = 'alexsmobs:animal_dictionary' }
        @{ t = 'Livro dos dinossauros'; depois = 'Dicionário animal'; opcional = $true; sub = 'Tutorial do Archie''s Dinosaurs'; d = @(
            'O &eguia dos dinossauros&r mostra cada espécie: onde aparece, o que come e se dá para domesticar.'
            ''
            'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
        ); p = 'ec_ad:guidebook' }
        @{ t = 'Hamster'; depois = 'Dicionário animal'; marco = $true; sub = 'Adorable Hamster Pets'; d = @(
            'Hamsters vivem nos campos. Para domesticar, dê &epepino fatiado&r (corte o pepino na tábua de corte).'
            ''
            'Dá para carregar até &atrês nos ombros&r: eles avisam quando tem creeper perto e farejam diamante.'
            ''
            'Objetivo: domesticar um hamster.'
        ); conquista = 'adorablehamsterpets:husbandry/tame_hamster'; p = 'adorablehamsterpets:sliced_cucumber'; n = 8 }
        @{ t = 'Livro do hamster'; depois = 'Hamster'; opcional = $true; sub = 'Tutorial do mod'; d = @(
            'O &eguia do hamster&r explica tudo do mod: domesticar, comidas, camas, armadura e o que cada um fareja.'
            ''
            'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
        ); p = 'adorablehamsterpets:hamster_guide_book' }
        @{ t = 'Hamster no ombro'; depois = 'Hamster'; opcional = $true; d = @(
            'Com um hamster domesticado, agache (&eShift&r) e clique nele para colocar no ombro.'
            ''
            'Objetivo: colocar um hamster no ombro.'
        ); conquista = 'adorablehamsterpets:husbandry/shoulder_hamster' }
        @{ t = 'Banana'; depois = 'Dicionário animal'; sub = 'Alex''s Mobs'; d = @(
            'Bananas caem das &efolhas da selva&r. Elas servem para domesticar macacos e gorilas.'
            ''
            'Objetivo: 4 bananas.'
        ); item = 'alexsmobs:banana'; q = 4 }
        @{ t = 'Macaco-prego'; depois = 'Banana'; d = @(
            'O &emacaco-prego&r vive na selva. Dê &ebananas&r para domesticar. Ele senta no ombro e ajuda a atacar.'
            ''
            'Objetivo: domesticar um macaco-prego.'
        ); conquista = 'alexsmobs:alexsmobs/tame_capuchin' }
        @{ t = 'Gorila'; depois = 'Banana'; d = @(
            'O &egorila&r vive em grupos na selva, com um gorila-de-costas-prateadas no comando. Dê &ebananas&r para domesticar.'
            ''
            'Objetivo: domesticar um gorila.'
        ); conquista = 'alexsmobs:alexsmobs/tame_gorilla' }
        @{ t = 'Urso amigo'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
            'O &eurso-pardo&r é perigoso, mas dá para domesticar com &emel&r e &esalmão&r. Depois ele aceita sela!'
            ''
            'Objetivo: domesticar um urso-pardo.'
        ); conquista = 'alexsmobs:alexsmobs/tame_grizzly_bear' }
        @{ t = 'Elefante'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
            'O &eelefante&r vive na savana. Domesticado, carrega você e um baú nas costas. Veja como no Dicionário animal.'
            ''
            'Objetivo: domesticar um elefante.'
        ); conquista = 'alexsmobs:alexsmobs/tame_elephant' }
        @{ t = 'Águia caçadora'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
            'A &eáguia-careca&r pode ser treinada para caçar com uma &eluva de falcoaria&r.'
            ''
            'Objetivo: treinar uma águia-careca.'
        ); conquista = 'alexsmobs:alexsmobs/tame_bald_eagle' }
        @{ t = 'Rede de captura'; depois = 'Dicionário animal'; marco = $true; sub = 'Naturalist'; d = @(
            'O &eNaturalist&r traz bichos realistas: urso, cervo, leão, elefante, cobra, borboleta.'
            ''
            'A &erede de captura&r pega bichinhos (borboletas, vagalumes, caracóis) para levar para casa.'
            ''
            'Objetivo: fazer a rede de captura. Aperte &eR&r no item para ver a receita.'
        ); item = 'naturalist:capture_net' }
        @{ t = 'Urso com mel'; depois = 'Rede de captura'; opcional = $true; sub = 'Naturalist'; d = @(
            'Os ursos do Naturalist adoram mel. Dê um &efavo de mel&r para um urso.'
            ''
            'Objetivo: dar um favo de mel a um urso.'
        ); conquista = 'naturalist:husbandry/feed_bear_honeycomb' }
        @{ t = 'Hipopótamo'; depois = 'Rede de captura'; opcional = $true; sub = 'Naturalist'; d = @(
            'Dê uma &emelancia&r para um hipopótamo no pântano ou rio.'
            ''
            'Objetivo: dar uma melancia a um hipopótamo.'
        ); conquista = 'naturalist:husbandry/feed_hippo_melon' }
        @{ t = 'Golem de cobre'; depois = 'Dicionário animal'; marco = $true; sub = 'Friends and Foes'; d = @(
            'O &egolem de cobre&r aperta botões de cobre sozinho. Ele é montado no mundo com blocos de cobre, como o golem de ferro.'
            ''
            'Cuidado: ele enferruja com o tempo. Encere com favo de mel para parar.'
            ''
            'Objetivo: criar um golem de cobre.'
        ); conquista = 'friendsandfoes:adventure/summon_copper_golem' }
        @{ t = 'Moobloom'; depois = 'Golem de cobre'; opcional = $true; sub = 'Friends and Foes'; d = @(
            'A &emoobloom&r é uma vaca com flores nas costas. Use a tesoura nela para pegar flores amarelas.'
            ''
            'Objetivo: tosquiar uma moobloom.'
        ); conquista = 'friendsandfoes:husbandry/shear_a_moobloom' }
        @{ t = 'Glare'; depois = 'Golem de cobre'; opcional = $true; sub = 'Friends and Foes'; d = @(
            'O &eglare&r é um bichinho de musgo que mostra os lugares escuros onde monstros podem nascer. Domestique com &ebagas brilhantes&r.'
            ''
            'Objetivo: domesticar um glare.'
        ); conquista = 'friendsandfoes:husbandry/tame_a_glare' }
        @{ t = 'Gancho'; depois = 'Dicionário animal'; opcional = $true; sub = 'Critters and Companions'; d = @(
            'O &eCritters and Companions&r traz lontras, libélulas, furões e coelhinhos-do-mar.'
            ''
            'O &egancho&r puxa você até onde ele prender. Ótimo para escalar.'
            ''
            'Objetivo: fazer o gancho. Aperte &eR&r no item para ver a receita.'
        ); item = 'crittersandcompanions:grappling_hook' }
        @{ t = 'Vila dos sapos'; depois = 'Dicionário animal'; opcional = $true; sub = 'Ribbits'; d = @(
            'Nos &epântanos&r existem vilas de sapos. Os sapos tocam música e trocam itens.'
            ''
            'Objetivo: achar uma vila de sapos.'
        ); estrutura = 'ribbits:ribbit_village' }
        @{ t = 'Troféu de caça'; depois = 'Dicionário animal'; opcional = $true; sub = 'Wilder Nature'; d = @(
            'O &eWilder Nature&r traz bisões, cervos e lobos-vermelhos. Os troféus enfeitam a parede.'
            ''
            'Objetivo: fazer o troféu de cervo. Aperte &eR&r no item para ver a receita.'
        ); item = 'wildernature:deer_trophy' }
        @{ t = 'Dinossauros'; mod = @('archies-dinosaurs'); depois = 'Dicionário animal'; opcional = $true; sub = 'Archie''s Dinosaurs'; d = @(
            'Dinossauros vivem soltos pelo mundo, dos herbívoros grandes aos predadores. &cCuidado&r com os carnívoros.'
            ''
            'Quando vir o primeiro, clique em &aConcluir&r.'
        ) }
        @{ t = 'Ovo de dragão'; depois = 'Dicionário animal'; marco = $true; sub = 'Dragon Mounts'; d = @(
            'Dragões vivem no mundo normal, no Nether e no End. Também dá para achar &eovos de dragão&r.'
            ''
            'Coloque o ovo no chão e espere chocar: o filhote já nasce seu.'
            ''
            'Objetivo: chocar um ovo de dragão.'
        ); conquista = 'dmr:hatch_1_dragon_egg' }
        @{ t = 'Domar um dragão'; depois = 'Ovo de dragão'; marco = $true; sub = 'Dragon Mounts'; d = @(
            'Dragão adulto se doma dando &epeixe&r até aparecerem corações.'
            ''
            'Coloque uma &esela&r e monte: &eEspaço&r sobe, &eShift&r desce. O &eapito&r chama o dragão de longe.'
            ''
            'Objetivo: domar um dragão.'
        ); conquista = 'dmr:tame_dragon'; p = 'minecraft:saddle' }
    ) }
    @{ t = 'Bichos em um bloco'; g = 'Começo'; icone = 'easy_villagers:iron_farm'; sub = 'Aldeões, golens e fazendas sem bicho solto'; m = @(
        @{ t = 'Fazenda sem bagunça'; marco = $true; sub = 'Leia antes'; mod = @('easy-villagers', 'easy-mob-farm'); d = @(
            'Fazendas de bicho normais precisam de muito espaço e deixam o servidor lento.'
            ''
            'Aqui você guarda o &ebicho dentro de um bloco&r: o aldeão vira item, o golem trabalha em uma caixa, a vaca dá leite e carne dentro de uma máquina.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Aldeão no bolso'; depois = 'Fazenda sem bagunça'; marco = $true; sub = 'Easy Villagers'; d = @(
            'Agache (&eShift&r) e clique com o botão direito em um &ealdeão&r: ele vira um item. Clique no chão para soltar.'
            ''
            'Objetivo: pegar um aldeão.'
        ); item = 'easy_villagers:villager' }
        @{ t = 'Troca segura'; depois = 'Aldeão no bolso'; d = @(
            'O &ebloco de troca&r guarda o aldeão: ele não foge, não leva dano e repõe as trocas sozinho.'
            ''
            'Ponha o aldeão dentro e uma estação de trabalho (ex.: mesa de cartografia) para dar a profissão.'
            ''
            'Objetivo: fazer o bloco de troca. Aperte &eR&r no item para ver a receita.'
        ); item = 'easy_villagers:trader' }
        @{ t = 'Troca automática'; depois = 'Troca segura'; opcional = $true; d = @(
            'O &etrocador automático&r faz a troca sozinho. Ponha os itens por cima com um funil e tire o resultado por baixo.'
            ''
            'Objetivo: fazer o trocador automático.'
        ); item = 'easy_villagers:auto_trader' }
        @{ t = 'Golem em uma caixa'; depois = 'Aldeão no bolso'; marco = $true; sub = 'Ferro sem fim'; d = @(
            'A &efazenda de ferro&r tem um aldeão e um zumbi dentro: o aldeão chama um golem e o golem solta &eferro&r.'
            ''
            'Ponha um funil e um baú embaixo para juntar o ferro.'
            ''
            'Objetivo: fazer a fazenda de ferro.'
        ); item = 'easy_villagers:iron_farm'; p = 'minecraft:hopper' }
        @{ t = 'Horta com aldeão'; depois = 'Aldeão no bolso'; opcional = $true; d = @(
            'O &efazendeiro&r em um bloco: um aldeão planta e colhe dentro dele.'
            ''
            'Objetivo: fazer o bloco de fazendeiro.'
        ); item = 'easy_villagers:farmer' }
        @{ t = 'Mais aldeões'; depois = 'Aldeão no bolso'; opcional = $true; d = @(
            'O &ecriadouro&r faz bebês com dois aldeões e comida. O &eincubador&r faz o bebê crescer.'
            ''
            'Objetivo: fazer o criadouro.'
        ); item = 'easy_villagers:breeder' }
        @{ t = 'Ferramenta de captura'; depois = 'Fazenda sem bagunça'; marco = $true; sub = 'Mob Capturing Tool'; d = @(
            'Clique em quase qualquer bicho com a &eferramenta de captura&r: ele fica guardado dentro. Clique em um bloco para soltar.'
            ''
            'Chefes não entram. Bom para levar pets e animais para casa.'
            ''
            'Objetivo: fazer a ferramenta de captura.'
        ); item = 'mobcapturingtool:mob_capturing_tool' }
        @{ t = 'Rede de captura'; depois = 'Fazenda sem bagunça'; sub = 'Easy Mob Farm'; d = @(
            'A &erede de captura&r pega um bicho e guarda em um &ecartão&r para a fazenda. Bicho forte precisa estar fraco antes (bata nele primeiro).'
            ''
            'Tem redes melhores para bichos maiores: gaiola de ferro, cristal e corrente. Veja no JEI.'
            ''
            'Objetivo: fazer a rede de captura.'
        ); item = 'easy_mob_farm:enduring_capture_net' }
        @{ t = 'Primeiro bicho capturado'; depois = 'Rede de captura'; d = @(
            'Clique em um bicho com a rede. Ele vira um &ecartão com o bicho&r.'
            ''
            'Capturou? Clique em &aConcluir&r.'
        ); mod = @('easy-mob-farm') }
        @{ t = 'Fazenda de bicho'; depois = 'Primeiro bicho capturado'; marco = $true; sub = 'Drops sem bicho solto'; d = @(
            'Ponha o cartão na &efazenda&r. Ela produz os drops do bicho sem ele existir no mundo.'
            ''
            'Cada fazenda dá bônus para um tipo: a das planícies para vaca, porco, ovelha e galinha; a da caverna para monstros comuns; tem de deserto, selva, oceano, Nether e End. Veja todas no JEI.'
            ''
            'Objetivo: fazer a fazenda das planícies.'
        ); item = 'easy_mob_farm:animal_plains_farm' }
        @{ t = 'Fazenda de monstros'; depois = 'Fazenda de bicho'; d = @(
            'A &efazenda de caverna&r recebe zumbi, esqueleto, aranha e outros monstros comuns: osso, flecha, linha e pólvora sem sair de casa.'
            ''
            'Objetivo: fazer a fazenda de caverna.'
        ); item = 'easy_mob_farm:monster_plains_cave_farm' }
        @{ t = 'Melhorias da fazenda'; depois = 'Fazenda de bicho'; opcional = $true; d = @(
            'As &emelhorias&r vão nos espaços da fazenda: velocidade, experiência, sorte e outras. Passe o mouse para ver o que cada uma faz.'
            ''
            'Objetivo: fazer uma melhoria de experiência.'
        ); item = 'easy_mob_farm:experience_enhancement' }
        @{ t = 'Fichário de cartões'; depois = 'Primeiro bicho capturado'; opcional = $true; d = @(
            'O &efichário&r guarda muitos cartões em um espaço só, com busca.'
            ''
            'Objetivo: fazer o fichário de cartões.'
        ); item = 'easy_mob_farm:card_binder' }
    ) }
    @{ t = 'Bichos do mundo'; g = 'Começo'; icone = 'crittersandcompanions:koi_fish'; sub = 'Mais bichos para achar, domar e enfrentar'; m = @(
        @{ t = 'Safári'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Além do capítulo &eAnimais&r, vários mods colocam bichos pelo mundo: insetos, peixes, dinossauros, monstros do mar e chefes.'
            ''
            'Mire em um bicho para ver o nome e o mod (Jade). Para saber o que ele come ou deixa cair, aperte &eU&r no item no JEI.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Carpa no balde'; depois = 'Safári'; marco = $true; sub = 'Critters and Companions'; d = @(
            'O &eCritters and Companions&r traz bichos pequenos: carpas, lontras, joaninhas, caracóis, pandas-vermelhos.'
            ''
            'Pegue uma &ecarpa koi&r com um balde de água. Fica linda em um laguinho.'
            ''
            'Objetivo: pegar uma carpa koi no balde.'
        ); item = 'crittersandcompanions:koi_fish_bucket' }
        @{ t = 'Coelho-do-mar'; depois = 'Carpa no balde'; d = @(
            'O &ecoelho-do-mar&r é uma lesma marinha fofinha. Pegue um com um balde.'
            ''
            'Objetivo: pegar um coelho-do-mar no balde.'
        ); item = 'crittersandcompanions:sea_bunny_bucket' }
        @{ t = 'Pérola'; depois = 'Coelho-do-mar'; d = @(
            'Ache uma &epérola&r. Veja de onde ela vem com &eR&r no JEI.'
            ''
            'Objetivo: 1 pérola.'
        ); item = 'crittersandcompanions:pearl' }
        @{ t = 'Guia de seda'; depois = 'Pérola'; d = @(
            'A &eguia de seda&r é uma corda para levar bichos. Veja a receita com &eR&r no JEI.'
            ''
            'Objetivo: fazer a guia de seda.'
        ); item = 'crittersandcompanions:silk_lead' }
        @{ t = 'Chapéu de bolota'; depois = 'Guia de seda'; opcional = $true; d = @(
            'Um &echapéu de bolota&r, só para enfeitar.'
            ''
            'Objetivo: fazer o chapéu de bolota.'
        ); item = 'crittersandcompanions:acorn_hat' }
        @{ t = 'Quadro de recompensas'; depois = 'Safári'; marco = $true; sub = 'Let''s Do Wilder Nature'; d = @(
            'O &eWilder Nature&r traz bisões, cervos, corujas, guaxinins, pinguins e mais.'
            ''
            'O &equadro de recompensas&r dá &econtratos&r com tarefas de caça e prêmios. Veja como usar com &eU&r no JEI.'
            ''
            'Objetivo: fazer o quadro de recompensas.'
        ); item = 'wildernature:bounty_board' }
        @{ t = 'Carne de cervo'; depois = 'Quadro de recompensas'; d = @(
            'Os &ecervos&r do Wilder Nature dão &ecarne de cervo&r. Asse antes de comer.'
            ''
            'Objetivo: 1 carne de cervo.'
        ); item = 'wildernature:venison' }
        @{ t = 'Bacamarte'; depois = 'Carne de cervo'; d = @(
            'O &ebacamarte&r é uma arma de caça que atira munição de pederneira.'
            ''
            'Objetivo: fazer o bacamarte.'
        ); item = 'wildernature:blunderbuss' }
        @{ t = 'Capa de pele'; depois = 'Bacamarte'; d = @(
            'Uma &ecapa de pele&r para o frio.'
            ''
            'Objetivo: fazer a capa de pele.'
        ); item = 'wildernature:fur_cloak' }
        @{ t = 'Trufa'; depois = 'Quadro de recompensas'; opcional = $true; d = @(
            'A &etrufa&r é um cogumelo raro. Os javalis sabem achar.'
            ''
            'Objetivo: 1 trufa.'
        ); item = 'wildernature:truffle' }
        @{ t = 'Dinossauros'; depois = 'Safári'; marco = $true; sub = 'Archie''s Dinosaurs'; d = @(
            'Os dinossauros do &eArchie''s Dinosaurs&r vivem em biomas certos. Ache um &eTherimoss&r na selva.'
            ''
            'Objetivo: achar um Therimoss.'
        ); conquista = 'ec_ad:spot_therimoss' }
        @{ t = 'Lushsaur domado'; depois = 'Dinossauros'; d = @(
            'O &eLushsaur&r vive nas cavernas exuberantes. Ganhe a confiança dele para domar.'
            ''
            'Objetivo: domar um Lushsaur.'
        ); conquista = 'ec_ad:tame_lushsaur' }
        @{ t = 'Coralossauro'; depois = 'Lushsaur domado'; d = @(
            'O &eCoralossauro&r vive no oceano quente.'
            ''
            'Objetivo: achar um Coralossauro.'
        ); conquista = 'ec_ad:spot_coralosaur' }
        @{ t = 'Obsidiceratops'; depois = 'Coralossauro'; d = @(
            'O &eObsidiceratops&r vive na floresta carmesim do Nether.'
            ''
            'Objetivo: achar um Obsidiceratops.'
        ); conquista = 'ec_ad:spot_obsidiceratops' }
        @{ t = 'Sculkraptor'; depois = 'Obsidiceratops'; opcional = $true; d = @(
            'O &eSculkraptor&r caça no subsolo escuro. Vença um.'
            ''
            'Objetivo: derrotar um Sculkraptor.'
        ); conquista = 'ec_ad:kill_sculkraptor' }
        @{ t = 'Planta carnívora'; depois = 'Safári'; sub = 'Mowzie''s Mobs'; d = @(
            'A &eFoliaath&r parece um arbusto, mas morde. Vença uma.'
            ''
            'Objetivo: derrotar uma Foliaath.'
        ); conquista = 'mowziesmobs:kill_foliaath' }
        @{ t = 'Disfarce'; depois = 'Planta carnívora'; opcional = $true; d = @(
            'Entre escondido em um bosque dos &eUmvuthana&r usando uma máscara deles.'
            ''
            'Objetivo: entrar disfarçado em um bosque dos Umvuthana.'
        ); conquista = 'mowziesmobs:sneak_grove' }
        @{ t = 'Labirinto de gelo'; depois = 'Safári'; marco = $true; sub = 'Aquamirae'; d = @(
            'O &eAquamirae&r tem um labirinto de gelo no oceano congelado profundo, cheio de navios afundados.'
            ''
            'Objetivo: achar o labirinto de gelo.'
        ); conquista = 'aquamirae:adventure/find_ice_maze' }
        @{ t = 'Corneta de concha'; depois = 'Labirinto de gelo'; d = @(
            'Ache uma &ecorneta de concha&r nos navios piratas congelados.'
            ''
            'Objetivo: pegar uma corneta de concha.'
        ); conquista = 'aquamirae:adventure/obtain_shell_horn' }
        @{ t = 'Chave congelada'; depois = 'Corneta de concha'; d = @(
            'O fantasma da &eCapitã Cornélia&r guarda uma chave congelada.'
            ''
            'Objetivo: pegar a chave congelada.'
        ); conquista = 'aquamirae:adventure/obtain_frozen_key' }
        @{ t = 'Montaria de casco'; depois = 'Chave congelada'; opcional = $true; d = @(
            'Crie um &eScuttler&r até virar um &eShellback&r e monte nele.'
            ''
            'Objetivo: domar um Shellback.'
        ); conquista = 'aquamirae:adventure/tame_shellback' }
        @{ t = 'Iceologer'; depois = 'Safári'; sub = 'Friends and Foes'; d = @(
            'O &eIceologer&r é um mago illager de gelo. Vença um.'
            ''
            'Objetivo: derrotar um Iceologer.'
        ); conquista = 'friendsandfoes:adventure/kill_iceologer' }
        @{ t = 'Esconde-esconde'; depois = 'Iceologer'; d = @(
            'O &eRascal&r brinca de esconde-esconde nas minas. Ache ele três vezes.'
            ''
            'Objetivo: ganhar o esconde-esconde do Rascal.'
        ); conquista = 'friendsandfoes:adventure/complete_hide_and_seek_game' }
        @{ t = 'Wildfire'; depois = 'Esconde-esconde'; opcional = $true; d = @(
            'O &eWildfire&r é o chefe das cidadelas do Nether.'
            ''
            'Objetivo: derrotar um Wildfire.'
        ); conquista = 'friendsandfoes:nether/kill_wildfire' }
        @{ t = 'Beija-flor'; depois = 'Safári'; marco = $true; sub = 'Alex''s Mobs'; d = @(
            'Crie dois &ebeija-flores&r. Veja o que eles comem com &eU&r no JEI.'
            ''
            'Objetivo: criar um filhote de beija-flor.'
        ); conquista = 'alexsmobs:alexsmobs/breed_hummingbird' }
        @{ t = 'Camarão-louva-a-deus'; depois = 'Beija-flor'; d = @(
            'Dome um &ecamarão-louva-a-deus&r: ele soca forte.'
            ''
            'Objetivo: domar um camarão-louva-a-deus.'
        ); conquista = 'alexsmobs:alexsmobs/tame_mantis_shrimp' }
        @{ t = 'Sapo do Nether'; depois = 'Camarão-louva-a-deus'; d = @(
            'Dome um &esapo distorcido&r do Nether.'
            ''
            'Objetivo: domar um sapo distorcido.'
        ); conquista = 'alexsmobs:alexsmobs/tame_warped_toad' }
        @{ t = 'Armadura de crocodilo'; depois = 'Sapo do Nether'; opcional = $true; d = @(
            'Faça o &epeitoral de crocodilo&r com as escamas dele.'
            ''
            'Objetivo: fazer o peitoral de crocodilo.'
        ); conquista = 'alexsmobs:alexsmobs/crocodile_chestplate' }
        @{ t = 'Ovo estranho'; depois = 'Safári'; marco = $true; sub = 'Dragon Mounts'; d = @(
            'Os &eovos de dragão&r ficam escondidos em estruturas pelo mundo. Ache um.'
            ''
            'Objetivo: achar um ovo de dragão.'
        ); conquista = 'dmr:find_egg' }
        @{ t = 'Cinco dragões'; depois = 'Ovo estranho'; opcional = $true; d = @(
            'Choque &ecinco&r ovos de dragão.'
            ''
            'Objetivo: chocar 5 ovos de dragão.'
        ); conquista = 'dmr:hatch_5_dragon_eggs' }
        @{ t = 'Creeper do deserto'; depois = 'Safári'; sub = 'Creeper Overhaul'; d = @(
            'O &eCreeper Overhaul&r troca o creeper por versões de cada bioma, com ataques diferentes.'
            ''
            'Objetivo: derrotar um creeper do deserto.'
        ); mata = 'creeperoverhaul:desert_creeper' }
        @{ t = 'Creeper da selva'; depois = 'Creeper do deserto'; d = @(
            'O creeper da &eselva&r é mais um da família.'
            ''
            'Objetivo: derrotar um creeper da selva.'
        ); mata = 'creeperoverhaul:jungle_creeper' }
        @{ t = 'Creeper da caverna'; depois = 'Creeper da selva'; d = @(
            'O creeper da &ecaverna&r espera no escuro.'
            ''
            'Objetivo: derrotar um creeper da caverna.'
        ); mata = 'creeperoverhaul:cave_creeper' }
        @{ t = 'Esqueleto gélido'; depois = 'Safári'; sub = 'Variants and Ventures'; d = @(
            'O &eVariants and Ventures&r traz novas versões de monstros para cada bioma.'
            ''
            'Objetivo: derrotar um Gelid, o esqueleto dos lugares gelados.'
        ); mata = 'variantsandventures:gelid' }
        @{ t = 'Monstro do pântano'; depois = 'Esqueleto gélido'; d = @(
            'O &eMurk&r vive no pântano.'
            ''
            'Objetivo: derrotar um Murk.'
        ); mata = 'variantsandventures:murk' }
        @{ t = 'Monstro da mata'; depois = 'Monstro do pântano'; d = @(
            'O &eThicket&r se esconde na mata fechada.'
            ''
            'Objetivo: derrotar um Thicket.'
        ); mata = 'variantsandventures:thicket' }
        @{ t = 'Aranhas que escalam'; depois = 'Safári'; mod = @('nyfs-spiders'); sub = 'Nyf''s Spiders'; d = @(
            'As &earanhas&r agora andam de verdade pelas paredes e pelo teto.'
            ''
            'Olhe para cima antes de entrar em caverna. Clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Mekanism 1: começo'; g = 'Tecnologia'; icone = 'mekanism:metallurgic_infuser'; sub = 'Máquinas elétricas e aço'; m = @(
        @{ t = 'O que é o Mekanism'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O &eMekanism&r tem máquinas elétricas que processam minério, gases e muito mais.'
            'É mais complexo que o Create. A &eenergia&r vem dos geradores do Mekanism (capítulo Mekanism 4: geradores) ou do &ealternador&r do Create.'
            ''
            'Dica: no JEI (&eU&r em um item) você vê em qual máquina ele é usado.'
        ) }
        @{ t = 'Ósmio'; depois = 'O que é o Mekanism'; d = @(
            'O &eósmio&r é o metal do Mekanism. O minério azulado aparece em cavernas.'
        ); item = 'mekanism:ingot_osmium'; q = 8 }
        @{ t = 'Infusor metalúrgico'; depois = 'Ósmio'; marco = $true; d = @(
            'O &einfusor metalúrgico&r junta um item com outro material: ferro com &ecarvão&r vira ferro enriquecido e depois &eaço&r; com &eredstone&r vira liga infundida.'
            'Precisa de energia ligada nele.'
        ); item = 'mekanism:metallurgic_infuser' }
        @{ t = 'Aço'; depois = 'Infusor metalúrgico'; d = @(
            'Pó de aço (do infusor) derretido na fornalha vira &elingote de aço&r.'
        ); item = 'mekanism:ingot_steel'; q = 8 }
        @{ t = 'Revestimento de aço'; depois = 'Aço'; marco = $true; d = @(
            'O &erevestimento de aço&r é a base de quase toda máquina do Mekanism.'
        ); item = 'mekanism:steel_casing'; p = 'mekanism:ingot_steel'; n = 8 }
        @{ t = 'Circuito básico'; depois = 'Infusor metalúrgico'; d = @(
            'O &ecircuito de controle&r vai em muitas receitas. Ósmio com liga infundida.'
        ); item = 'mekanism:basic_control_circuit'; q = 4 }
        @{ t = 'Cabo universal'; depois = 'Revestimento de aço'; d = @(
            'O &ecabo universal&r leva energia entre máquinas. Ligue nele um gerador ou o alternador do Create.'
        ); item = 'mekanism:basic_universal_cable'; q = 8 }
        @{ t = 'Cubo de energia'; depois = 'Cabo universal'; d = @(
            'O &ecubo de energia&r guarda energia. Dá para subir de nível depois.'
        ); item = 'mekanism:basic_energy_cube' }
        @{ t = 'Configurador'; depois = 'Revestimento de aço'; d = @(
            'O &econfigurador&r escolhe o que entra e sai em cada lado da máquina. Na própria máquina, a aba de lados faz o mesmo.'
        ); item = 'mekanism:configurator' }
        @{ t = 'Fornalha elétrica'; depois = 'Revestimento de aço'; d = @(
            'A &efornalha energizada&r cozinha rápido, sem carvão, só com energia.'
        ); item = 'mekanism:energized_smelter' }
        @{ t = 'Triturador'; depois = 'Revestimento de aço'; opcional = $true; d = @(
            'O &etriturador&r mói lingotes em pó e pedra em cascalho e areia.'
        ); item = 'mekanism:crusher' }
        @{ t = 'Melhorias'; depois = 'Revestimento de aço'; d = @(
            'As &emelhorias&r de velocidade e energia vão na aba de melhorias da máquina.'
        ); item = 'mekanism:upgrade_speed' }
        @{ t = 'Fábrica'; depois = 'Melhorias'; opcional = $true; d = @(
            'O &einstalador de nível&r vira uma máquina comum em &efábrica&r: processa vários itens de uma vez.'
        ); item = 'mekanism:basic_smelting_factory' }
        @{ t = 'Baú pessoal'; depois = 'Revestimento de aço'; opcional = $true; d = @(
            'O &ebaú pessoal&r só abre para você. Bom no servidor.'
        ); item = 'mekanism:personal_chest' }
    ) }
    @{ t = 'Mekanism 2: processar minério'; g = 'Tecnologia'; icone = 'mekanism:enrichment_chamber'; sub = 'De 1 para até 5 lingotes por minério'; m = @(
        @{ t = 'Por que processar minério'; marco = $true; sub = 'Leia antes'; d = @(
            'Na fornalha, &eum minério vira um lingote&r. Com as máquinas do Mekanism, o mesmo minério rende &e2, 3, 4 e até 5 lingotes&r.'
            ''
            'Cada nível usa uma máquina nova e a máquina do nível anterior. Você não joga nada fora: só acrescenta peças na linha.'
            ''
            'Dica: guarde os &eblocos de minério&r (e o minério bruto) em vez de derreter. Eles valem mais depois.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ); mod = 'mekanism' }
        @{ t = 'Energia ligada'; depois = 'Por que processar minério'; d = @(
            'Toda máquina do Mekanism precisa de &eenergia&r. Sem energia, a barra vermelha do lado esquerdo da máquina fica vazia e nada acontece.'
            ''
            'Ligue um gerador (capítulo &aMekanism 4: geradores&r) ou o alternador do Create na máquina com &ecabos universais&r.'
            ''
            'Objetivo: ter 8 cabos universais.'
        ); item = 'mekanism:basic_universal_cable'; q = 8 }
        @{ t = 'Nível 1: dobrar'; depois = 'Energia ligada'; marco = $true; sub = '2 lingotes por minério'; d = @(
            '{image:mekanism:textures/block/enrichment_chamber/front.png width:48 height:48 align:center}'
            'A &ecâmara de enriquecimento&r esmaga um bloco de minério em &edois pós&r.'
            ''
            'Ponha o minério no espaço da esquerda. O pó sai na direita. Leve o pó para a fornalha: cada pó vira um lingote.'
            ''
            'Objetivo: fazer a câmara de enriquecimento.'
        ); item = 'mekanism:enrichment_chamber'; p = 'mekanism:basic_universal_cable'; n = 8 }
        @{ t = 'Pó de ferro'; depois = 'Nível 1: dobrar'; d = @(
            '{image:mekanism:textures/item/dust_iron.png width:32 height:32 align:center}'
            'Teste a câmara: ponha minério de ferro e espere o &epó de ferro&r sair.'
            ''
            'Objetivo: 16 pós de ferro.'
        ); item = 'mekanism:dust_iron'; q = 16 }
        @{ t = 'Água e bomba'; depois = 'Pó de ferro'; d = @(
            'Os próximos níveis usam &egases&r. O primeiro gás vem da &eágua&r.'
            ''
            'A &ebomba elétrica&r, em cima de uma fonte de água, puxa água sem acabar (uma piscina de 3x3 de fontes basta).'
            ''
            'Objetivo: fazer a bomba elétrica.'
        ); item = 'mekanism:electric_pump' }
        @{ t = 'Oxigênio'; depois = 'Água e bomba'; d = @(
            'O &eseparador eletrolítico&r quebra água em &ehidrogênio&r (sai de um lado) e &eoxigênio&r (sai do outro).'
            ''
            'Gás anda em &etubos pressurizados&r, não em cabos. Use o configurador para ver a cor de cada saída.'
            ''
            'Objetivo: fazer o separador eletrolítico.'
        ); item = 'mekanism:electrolytic_separator'; p = 'mekanism:basic_pressurized_tube'; n = 16 }
        @{ t = 'Nível 2: triplicar'; depois = 'Oxigênio'; marco = $true; sub = '3 lingotes por minério'; d = @(
            '{image:mekanism:textures/item/clump_iron.png width:32 height:32 align:center}'
            'A &ecâmara de purificação&r usa &eoxigênio&r e transforma um minério em &etrês pedaços&r (clumps).'
            ''
            'Os pedaços vão para o &etriturador&r (viram pó sujo) e depois para a câmara de enriquecimento (viram pó). Pó na fornalha: lingote.'
            ''
            'Objetivo: fazer a câmara de purificação.'
        ); item = 'mekanism:purification_chamber' }
        @{ t = 'Pedaços de ferro'; depois = 'Nível 2: triplicar'; d = @(
            'Ligue o tubo de oxigênio na câmara de purificação e ponha minério de ferro.'
            ''
            'Objetivo: 12 pedaços de ferro.'
        ); item = 'mekanism:clump_iron'; q = 12 }
        @{ t = 'Pó sujo'; depois = 'Pedaços de ferro'; d = @(
            '{image:mekanism:textures/item/dirty_dust_iron.png width:32 height:32 align:center}'
            'O &etriturador&r transforma os pedaços em &epó sujo&r. A câmara de enriquecimento limpa o pó sujo.'
            ''
            'Objetivo: 12 pós sujos de ferro.'
        ); item = 'mekanism:dirty_dust_iron'; q = 12 }
        @{ t = 'Nível 3: quadruplicar'; depois = 'Pó sujo'; marco = $true; sub = '4 lingotes por minério'; d = @(
            '{image:mekanism:textures/item/shard_iron.png width:32 height:32 align:center}'
            'A &ecâmara de injeção química&r usa &ecloreto de hidrogênio&r e faz &equatro fragmentos&r por minério. Os fragmentos seguem para a purificação e o resto da linha.'
            ''
            'O cloreto de hidrogênio sai do &einfusor químico&r com hidrogênio e cloro. O caminho do cloro (salmoura) está no JEI: aperte &eR&r no cloro.'
            ''
            'Objetivo: fazer a câmara de injeção química.'
        ); item = 'mekanism:chemical_injection_chamber' }
        @{ t = 'Fragmentos de ferro'; depois = 'Nível 3: quadruplicar'; d = @(
            'Objetivo: 16 fragmentos de ferro.'
        ); item = 'mekanism:shard_iron'; q = 16 }
        @{ t = 'Nível 4: quintuplicar'; depois = 'Fragmentos de ferro'; marco = $true; opcional = $true; sub = '5 lingotes por minério'; d = @(
            '{image:mekanism:textures/item/crystal_iron.png width:32 height:32 align:center}'
            'O último nível dissolve o minério em ácido: &ecâmara de dissolução química&r, &elavador químico&r e &ecristalizador químico&r. Cinco cristais por minério.'
            ''
            'Precisa de &eácido sulfúrico&r e muita energia. É projeto de base grande: veja a cadeia no JEI.'
            ''
            'Objetivo: fazer o cristalizador químico.'
        ); item = 'mekanism:chemical_crystallizer' }
        @{ t = 'Cristais de ferro'; depois = 'Nível 4: quintuplicar'; opcional = $true; d = @(
            'Objetivo: 20 cristais de ferro.'
        ); item = 'mekanism:crystal_iron'; q = 20 }
        @{ t = 'Linha automática'; depois = 'Nível 2: triplicar'; d = @(
            'Em vez de carregar itens na mão, o &etransportador logístico&r leva de uma máquina para a outra.'
            ''
            'Na aba de lados da máquina (ou com o configurador), escolha que lado recebe e que lado entrega.'
            ''
            'Objetivo: 16 transportadores.'
        ); item = 'mekanism:basic_logistical_transporter'; q = 16 }
        @{ t = 'Fábrica de enriquecimento'; depois = 'Linha automática'; opcional = $true; d = @(
            'O &einstalador de nível&r transforma a câmara em &efábrica&r: vários minérios ao mesmo tempo.'
        ); item = 'mekanism:basic_enriching_factory' }
        @{ t = 'Leitor sísmico'; depois = 'Nível 1: dobrar'; opcional = $true; d = @(
            'O &evibrador sísmico&r com o &eleitor sísmico&r mostra os minérios de baixo da terra, até o fundo. Bom para achar ferro e ósmio.'
        ); item = 'mekanism:seismic_reader' }
    ) }
    @{ t = 'Mekanism 3: avançado'; g = 'Tecnologia'; icone = 'mekanism:digital_miner'; sub = 'Mineradora, teletransporte e armadura'; m = @(
        @{ t = 'Circuito avançado'; marco = $true; d = @(
            'Os circuitos sobem de nível: &eavançado&r, &eelite&r, &eultimate&r. Cada um usa uma liga melhor do infusor.'
        ); item = 'mekanism:advanced_control_circuit'; q = 2 }
        @{ t = 'Liga reforçada'; depois = 'Circuito avançado'; d = @(
            'Liga infundida com &ediamante&r no infusor vira &eliga reforçada&r.'
        ); item = 'mekanism:alloy_reinforced'; q = 4 }
        @{ t = 'Mineradora digital'; depois = 'Liga reforçada'; marco = $true; sub = 'Minera sozinha'; d = @(
            'A &emineradora digital&r tira só os blocos que você filtrar (ex.: todos os minérios) em uma área grande.'
            'Gasta muita energia. Ponha um baú atrás dela.'
        ); item = 'mekanism:digital_miner' }
        @{ t = 'Desintegrador atômico'; depois = 'Circuito avançado'; d = @(
            'O &edesintegrador atômico&r é picareta, pá, machado e espada em um, carregado com energia.'
        ); item = 'mekanism:atomic_disassembler' }
        @{ t = 'Jetpack de hidrogênio'; depois = 'Circuito avançado'; d = @(
            'O &ejetpack&r do Mekanism voa com &ehidrogênio&r. Encha no separador eletrolítico.'
        ); item = 'mekanism:jetpack' }
        @{ t = 'Teletransporte'; depois = 'Liga reforçada'; marco = $true; d = @(
            'O &eteletransportador&r leva você entre bases. Monte a moldura (veja no JEI) e dê a mesma frequência aos dois.'
            'O &eteletransportador portátil&r vai no bolso.'
        ); item = 'mekanism:teleporter' }
        @{ t = 'Armazenamento QIO'; depois = 'Liga reforçada'; d = @(
            'O &eQIO&r guarda itens em discos e mostra tudo em um painel, até de longe.'
        ); item = 'mekanism:qio_drive_array' }
        @{ t = 'Liga atômica'; depois = 'Liga reforçada'; d = @(
            'Liga reforçada com &eobsidiana refinada&r vira &eliga atômica&r, para as coisas mais fortes.'
        ); item = 'mekanism:alloy_atomic'; q = 4 }
        @{ t = 'MekaSuit'; depois = 'Liga atômica'; marco = $true; opcional = $true; sub = 'O fim do Mekanism'; d = @(
            'A &eMekaSuit&r é a armadura mais forte do Mekanism, com módulos (voar, visão noturna, mais vida).'
            'Feita no &eformulário&r com muita energia. Projeto para o fim do jogo.'
        ); item = 'mekanism:mekasuit_helmet' }
    ) }
    @{ t = 'Mekanism 4: geradores'; g = 'Tecnologia'; icone = 'mekanismgenerators:wind_generator'; sub = 'Energia do calor à fusão'; m = @(
        @{ t = 'Gerador de calor'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O &egerador de calor&r queima carvão ou madeira e também esquenta com &elava&r encostada nele.'
            'É a primeira energia do Mekanism. Ligue com o cabo universal.'
        ); item = 'mekanismgenerators:heat_generator' }
        @{ t = 'Gerador solar'; depois = 'Gerador de calor'; d = @(
            'O &egerador solar&r faz energia de dia, sem gastar nada. Precisa de céu aberto.'
        ); item = 'mekanismgenerators:solar_generator' }
        @{ t = 'Gerador eólico'; depois = 'Gerador de calor'; d = @(
            'O &egerador eólico&r gira com o vento. Quanto mais alto, mais energia.'
        ); item = 'mekanismgenerators:wind_generator' }
        @{ t = 'Gerador a biocombustível'; depois = 'Gerador de calor'; opcional = $true; d = @(
            'O &egerador a biocombustível&r queima &ebioetanol&r, feito de plantas no triturador e no infusor.'
        ); item = 'mekanismgenerators:bio_generator' }
        @{ t = 'Solar avançado'; depois = 'Gerador solar'; opcional = $true; d = @(
            'O &egerador solar avançado&r ocupa mais espaço e faz bem mais energia.'
        ); item = 'mekanismgenerators:advanced_solar_generator' }
        @{ t = 'Gerador a gás'; depois = 'Gerador de calor'; marco = $true; sub = 'Hidrogênio ou etileno'; d = @(
            'O &egerador a gás&r queima &ehidrogênio&r (do separador eletrolítico) ou &eetileno&r, que rende muito mais.'
            'Cuidado: o separador gasta mais energia do que o hidrogênio devolve. Use etileno para lucrar.'
        ); item = 'mekanismgenerators:gas_burning_generator' }
        @{ t = 'Turbina industrial'; depois = 'Gerador a gás'; marco = $true; sub = 'Vapor vira energia'; d = @(
            'A &eturbina industrial&r é uma estrutura grande: carcaça, rotor, pás, bobinas e condensador.'
            'Recebe &evapor&r (de uma caldeira ou do reator) e faz muita energia. Monte com o JEI aberto.'
        ); item = 'mekanismgenerators:turbine_casing'; p = 'mekanismgenerators:turbine_blade'; n = 4 }
        @{ t = 'Reator de fissão'; depois = 'Turbina industrial'; marco = $true; sub = 'Muito cuidado'; d = @(
            'O &ereator de fissão&r queima combustível nuclear e esquenta água em vapor para a turbina.'
            'Se esquentar demais, &cexplode e deixa radiação&r. Use o adaptador lógico para desligar sozinho.'
        ); item = 'mekanismgenerators:fission_reactor_casing'; p = 'mekanismgenerators:fission_fuel_assembly'; n = 1 }
        @{ t = 'Reator de fusão'; depois = 'Reator de fissão'; marco = $true; opcional = $true; sub = 'O fim da energia'; d = @(
            'O &ereator de fusão&r usa &edeutério&r e &etrítio&r e é a maior fonte de energia do Mekanism.'
            'Liga com um laser forte no &ehohlraum&r. Projeto para o fim do jogo.'
        ); item = 'mekanismgenerators:fusion_reactor_controller' }
    ) }
    @{ t = 'Fornalhas'; g = 'Tecnologia'; icone = 'ironfurnaces:iron_furnace'; sub = 'Iron Furnaces: cozinhar mais rápido'; m = @(
        @{ t = 'Fornalha de ferro'; marco = $true; d = @(
            'A &efornalha de ferro&r cozinha mais rápido que a comum. As de ouro, diamante e acima são ainda mais rápidas.'
        ); item = 'ironfurnaces:iron_furnace' }
        @{ t = 'Melhorar sem quebrar'; depois = 'Fornalha de ferro'; d = @(
            'Clique com a &emelhoria&r na fornalha já colocada: ela sobe de nível sem perder o que está dentro.'
        ); item = 'ironfurnaces:upgrade_gold' }
        @{ t = 'Fornalha de diamante'; depois = 'Melhorar sem quebrar'; d = @(
            'Mais rápida ainda. Vale para quem cozinha muito.'
        ); item = 'ironfurnaces:diamond_furnace' }
        @{ t = 'Aumentos'; depois = 'Fornalha de ferro'; d = @(
            'Os &eaumentos&r dão poderes à fornalha: &evelocidade&r, &eeconomia de combustível&r, &ealto-forno&r ou &edefumador&r.'
        ); item = 'ironfurnaces:augment_speed' }
        @{ t = 'Fornalha geradora'; depois = 'Aumentos'; opcional = $true; d = @(
            'O &eaumento gerador&r faz a fornalha queimar combustível para gerar energia. Veja no JEI.'
        ); item = 'ironfurnaces:augment_generator' }
        @{ t = 'Fornalha de netherita'; depois = 'Fornalha de diamante'; opcional = $true; d = @(
            'A mais rápida de todas. Projeto para quem já tem netherita sobrando.'
        ); item = 'ironfurnaces:netherite_furnace' }
    ) }
    @{ t = 'Dimensões'; g = 'Dimensões'; icone = 'minecraft:ender_eye'; sub = 'Outros mundos para visitar'; m = @(
        @{ t = 'Além do mundo normal'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Além do Nether e do End, o pack tem vários &emundos novos&r, cada um com bichos, minérios, chefes e itens próprios.'
            ''
            'Cada mundo tem o seu &ecapítulo&r neste grupo, com o passo a passo do começo ao fim.'
            ''
            '&7Leve comida, cama e uma arma boa. Quem morre em outro mundo volta para a cama, mas os itens ficam lá.'
        ) }
        @{ t = 'Nether'; depois = 'Além do mundo normal'; d = @(
            'Moldura de &eobsidiana&r (4 de largura, 5 de altura) acesa com um &eisqueiro&r.'
            ''
            'Lá tem &aouro, quartzo e netherite&r, e os fortes do Nether.'
        ); dim = 'minecraft:the_nether' }
        @{ t = 'Aether'; depois = 'Além do mundo normal'; sub = 'O céu'; d = @(
            'Moldura de &eglowstone&r no formato do portal do Nether, acesa com um &ebalde de água&r.'
            ''
            'Ilhas flutuantes, três masmorras e chefes. Capítulo &eAether&r.'
        ); dim = 'aether:the_aether' }
        @{ t = 'Twilight Forest'; depois = 'Além do mundo normal'; sub = 'A floresta do crepúsculo'; d = @(
            'Faça uma poça de água &e2x2&r, cerque com &eflores&r e jogue um &ediamante&r dentro (tecla &eQ&r).'
            ''
            'Uma floresta em eterno pôr do sol, cheia de chefes. Capítulo &eTwilight Forest&r.'
        ); dim = 'twilightforest:twilight_forest' }
        @{ t = 'Undergarden'; depois = 'Além do mundo normal'; sub = 'O mundo de baixo'; d = @(
            'Moldura de &etijolos de pedra&r ativada com o &ecatalisador&r do mod.'
            ''
            'Escuro, perigoso e com metais novos. Capítulo &eUndergarden&r.'
        ); dim = 'undergarden:undergarden' }
        @{ t = 'Otherside'; depois = 'Além do mundo normal'; sub = 'Deeper Darker'; d = @(
            'Embaixo das &ecidades antigas&r tem um portal de &edeepslate reforçado&r. Ele abre com o &ecoração das profundezas&r, que o &eWarden&r deixa cair.'
            ''
            'Do outro lado fica o &eOtherside&r: escuro, silencioso e cheio de criaturas do sculk. Ande agachado.'
        ); dim = 'deeperdarker:otherside' }
        @{ t = 'Espaço'; depois = 'Além do mundo normal'; sub = 'Lua, planetas e foguetes'; d = @(
            'Com o &eAd Astra&r você monta foguetes e voa para a Lua e outros planetas.'
            ''
            'É o mundo mais demorado: precisa de energia, aço e combustível. Capítulo &eEspaço&r.'
        ); dim = 'ad_astra:moon' }
        @{ t = 'End'; depois = 'Nether'; marco = $true; sub = 'O fim do jogo normal'; d = @(
            'Faça &eolhos de ender&r (pérola de ender e pó de blaze do Nether) e jogue para cima: eles voam até a &efortaleza&r com o portal do End.'
            ''
            'Lá mora o &edragão&r. Leve muitos blocos, arco e poções.'
        ); dim = 'minecraft:the_end' }
    ) }
    @{ t = 'Aether'; g = 'Dimensões'; icone = 'aether:ambrosium_shard'; sub = 'Ilhas no céu, três masmorras e um chefe final'; m = @(
        @{ t = 'Chegar no Aether'; marco = $true; d = @(
            'Faça uma moldura de &eglowstone&r no formato do portal do Nether e despeje um &ebalde de água&r dentro.'
            ''
            'Cuidado com a beira das ilhas: cair do Aether leva de volta ao mundo normal, de bem alto. O mod dá um &eparaquedas&r na primeira visita.'
        ); dim = 'aether:the_aether' }
        @{ t = 'Livro do saber'; depois = 'Chegar no Aether'; opcional = $true; sub = 'Tutorial do mod'; d = @(
            'O &eLivro do saber&r do Aether explica qualquer item: coloque o item dentro do livro para ler sobre ele.'
            ''
            'Pegue o seu como prêmio desta missão.'
        ); p = 'aether:book_of_lore' }
        @{ t = 'Ferramentas do céu'; depois = 'Chegar no Aether'; d = @(
            'Ferramentas normais rendem pouco aqui. Faça as do Aether:'
            ''
            '&eskyroot&r (madeira) e depois &eholystone&r (pedra).'
        ); item = 'aether:holystone_pickaxe' }
        @{ t = 'Ambrosium'; depois = 'Ferramentas do céu'; d = @(
            'Os &efragmentos de ambrosium&r saem de um minério amarelo.'
            ''
            'Servem de &acombustível&r para as máquinas do Aether e &acuram&r um pouco quando comidos.'
        ); item = 'aether:ambrosium_shard'; q = 8 }
        @{ t = 'Zanite'; depois = 'Ferramentas do céu'; d = @(
            'A &egema de zanite&r é o ferro do Aether: ferramentas, armadura e anéis.'
            ''
            'Ferramentas de zanite ficam &amais rápidas&r quanto mais gastas.'
        ); conquista = 'aether:zanite' }
        @{ t = 'Altar'; depois = @('Ambrosium', 'Zanite'); d = @(
            'O &ealtar&r usa ambrosium para &aencantar&r itens do Aether e consertar ferramentas.'
            ''
            'Veja o que ele faz com &eU&r no JEI.'
        ); conquista = 'aether:craft_altar' }
        @{ t = 'Gravitite'; depois = 'Altar'; d = @(
            'O minério rosa de &egravitite&r fica nas ilhas mais altas. Encante no altar para ter a &egravitite encantada&r.'
            ''
            'Com ela vem a melhor armadura do Aether: a &aarmadura de gravitite&r dá pulo alto.'
        ); conquista = 'aether:enchanted_gravitite' }
        @{ t = 'Gelo nos acessórios'; depois = 'Altar'; opcional = $true; d = @(
            'O &econgelador&r usa &eicestone&r para transformar anéis e pingentes em versões de gelo.'
        ); conquista = 'aether:ice_accessory' }
        @{ t = 'Nuvem azul'; depois = 'Chegar no Aether'; opcional = $true; d = @(
            'Pule em uma &enuvem azul&r para ser lançado bem alto. Ótimo para chegar em ilhas.'
        ); conquista = 'aether:blue_aercloud' }
        @{ t = 'Ovo de moa'; depois = 'Nuvem azul'; d = @(
            'As &emoas&r são aves grandes do Aether. Pegue um &eovo&r e choque na &eincubadora&r.'
            ''
            'Uma moa domada vira &amontaria&r. A moa preta voa.'
        ); conquista = 'aether:incubate_moa' }
        @{ t = 'Voar de moa preta'; depois = 'Ovo de moa'; opcional = $true; conquista = 'aether:black_moa'; d = @(
            'Monte em uma &emoa preta&r: ela plana e pula várias vezes no ar.'
        ) }
        @{ t = 'Porco voador'; depois = 'Nuvem azul'; opcional = $true; d = @(
            'Coloque uma &esela&r em um &ephyg&r, o porco com asas, e voe com ele.'
        ); conquista = 'aether:mount_phyg' }
        @{ t = 'Masmorra de bronze'; depois = 'Gravitite'; marco = $true; sub = 'Primeiro chefe'; d = @(
            'A masmorra de bronze fica dentro de uma ilha. O chefe é o &eSlider&r, um bloco que desliza: ele só leva dano de &epicareta&r.'
            ''
            'Saia do caminho quando ele avançar. O baú do fim dá a &echave de bronze&r e itens fortes.'
        ); conquista = 'aether:bronze_dungeon' }
        @{ t = 'Martelo dos deuses'; depois = 'Masmorra de bronze'; opcional = $true; d = @(
            'O &eMartelo de Kingbdogz&r sai da masmorra de bronze e lança raios.'
        ); item = 'aether:hammer_of_kingbdogz' }
        @{ t = 'Masmorra de prata'; depois = 'Masmorra de bronze'; marco = $true; sub = 'A Rainha Valquíria'; d = @(
            'Um templo nas nuvens, guardado por &evalquírias&r. No fim está a &eRainha Valquíria&r.'
            ''
            'O prêmio inclui a &apedra de regeneração&r e equipamento de valquíria.'
        ); conquista = 'aether:silver_dungeon' }
        @{ t = 'Masmorra de ouro'; depois = 'Masmorra de prata'; marco = $true; sub = 'O chefe final do Aether'; d = @(
            'Uma ilha de fogo onde vive o &eEspírito do Sol&r. É o fim do Aether.'
            ''
            'Vencer ele libera &adormir no Aether&r e dá a armadura de fênix.'
        ); conquista = 'aether:gold_dungeon' }
        @{ t = 'Armadura de fênix'; depois = 'Masmorra de ouro'; opcional = $true; d = @(
            'A &earmadura de fênix&r protege do fogo e da lava.'
        ); conquista = 'aether:phoenix_armor' }
        @{ t = 'Vila do Aether'; mod = 'aether-villages'; depois = 'Ferramentas do céu'; opcional = $true; sub = 'Aether Villages'; d = @(
            'Pelas ilhas do Aether tem &evilas&r e &etemplos&r grandes, com moradores e baús.'
            ''
            '&7Clique em Concluir quando achar uma.'
        ) }
        @{ t = 'Deep Aether'; depois = 'Chegar no Aether'; sub = 'Mais Aether'; d = @(
            'O &eDeep Aether&r adiciona biomas, bichos e uma masmorra nova ao Aether.'
            ''
            'Visite todos os biomas do Aether para cumprir esta.'
        ); conquista = 'deep_aether:explore_aether' }
        @{ t = 'Masmorra de latão'; depois = @('Deep Aether', 'Masmorra de bronze'); sub = 'Deep Aether'; d = @(
            'A masmorra de latão do Deep Aether guarda o chefe das tempestades.'
        ); conquista = 'deep_aether:brass_dungeon' }
        @{ t = 'Armadura de stratus'; depois = @('Deep Aether', 'Gravitite'); opcional = $true; d = @(
            'O &elingote de stratus&r do Deep Aether faz uma armadura ainda melhor que a de gravitite.'
        ); conquista = 'deep_aether:stratus_armor' }
    ) }
    @{ t = 'Twilight Forest'; g = 'Dimensões'; icone = 'twilightforest:naga_scale'; sub = 'Chefes em ordem: cada um libera a próxima região'; m = @(
        @{ t = 'Entrar no crepúsculo'; marco = $true; d = @(
            'Faça uma poça de água &e2x2&r, cerque com &eflores&r e jogue um &ediamante&r dentro (tecla &eQ&r). Um raio cria o portal.'
            ''
            'Aqui as regiões têm &ebarreiras&r: tentar pular um chefe dá efeitos ruins. Siga a ordem deste capítulo.'
        ); dim = 'twilightforest:twilight_forest' }
        @{ t = 'Livro da cozinha do crepúsculo'; depois = 'Entrar no crepúsculo'; opcional = $true; sub = 'Tutorial do Twilight Delight'; d = @(
            'O livro do &eTwilight Delight&r ensina as comidas e truques com o que você acha na Twilight Forest.'
            ''
            'Pegue o seu como prêmio desta missão.'
        ); p = 'patchouli:guide_book'; livro = 'twilightdelight:twilight_guide' }
        @{ t = 'Caçar bichos'; depois = 'Entrar no crepúsculo'; d = @(
            'A floresta tem bichos próprios. Cace alguns para ter os materiais do mapa mágico.'
        ); conquista = 'twilightforest:twilight_hunter' }
        @{ t = 'Foco do mapa'; depois = 'Caçar bichos'; d = @(
            'O &efoco de mapa mágico&r usa uma pena de &ecorvo&r, &etorchberries&r e pó de glowstone (receita no JEI).'
        ); conquista = 'twilightforest:magic_map_focus' }
        @{ t = 'Mapa mágico'; depois = 'Foco do mapa'; d = @(
            'O &emapa mágico&r mostra os &abiomas e onde ficam os chefes&r. Fica muito mais fácil achar o próximo.'
        ); conquista = 'twilightforest:magic_map' }
        @{ t = 'Mesa de desmontar'; depois = 'Entrar no crepúsculo'; opcional = $true; d = @(
            'A &emesa de desmontar&r transforma um item de volta nos materiais dele. Cuidado: gasta XP.'
        ); item = 'twilightforest:uncrafting_table' }
        @{ t = 'Equipamento de viajante'; depois = 'Entrar no crepúsculo'; opcional = $true; d = @(
            'Faça uma peça de &earmadura de viajante&r, leve e barata para o começo.'
        ); conquista = 'twilightforest:craft_travellers_gear' }
        @{ t = 'Colinas ocas'; depois = 'Entrar no crepúsculo'; opcional = $true; d = @(
            'As &ecolinas ocas&r têm minério e baús, guardados por bichos. Vença o guardião de uma colina pequena.'
        ); conquista = 'twilightforest:hill1' }
        @{ t = 'Naga'; depois = 'Entrar no crepúsculo'; marco = $true; sub = 'Chefe 1'; d = @(
            'A &eNaga&r é uma cobra gigante que vive em um &epátio de pedra&r. Desvie das investidas e bata nas costas.'
            ''
            'Ela deixa &eescamas de naga&r, que abrem a barreira da torre do Lich.'
        ); conquista = 'twilightforest:progress_naga' }
        @{ t = 'Armadura de naga'; depois = 'Naga'; opcional = $true; d = @(
            'Com as escamas você faz &epeitoral e calças de naga&r.'
        ); conquista = 'twilightforest:naga_armors' }
        @{ t = 'Lich'; depois = 'Naga'; marco = $true; sub = 'Chefe 2'; d = @(
            'O &eLich&r mora no topo de uma torre. Quebre os escudos dele antes de atacar.'
            ''
            'Ele deixa um &ecetro&r. Ter um cetro libera o pântano, a floresta escura e a neve.'
        ); conquista = 'twilightforest:progress_lich' }
        @{ t = 'Quatro cetros'; depois = 'Lich'; opcional = $true; d = @(
            'Junte os &equatro cetros&r do Lich.'
        ); conquista = 'twilightforest:lich_scepters' }
        @{ t = 'Estrogonofe de Meef'; depois = 'Lich'; sub = 'Labirinto do pântano'; d = @(
            'No fundo do &elabirinto&r do pântano vive o &eMinoshroom&r. Ele deixa o &eestrogonofe de Meef&r.'
            ''
            'Comer o estrogonofe protege do calor do &epântano de fogo&r.'
        ); conquista = 'twilightforest:progress_labyrinth' }
        @{ t = 'Hidra'; depois = 'Estrogonofe de Meef'; marco = $true; sub = 'Chefe do pântano de fogo'; d = @(
            'A &eHidra&r tem três cabeças. Leve &eresistência ao fogo&r e acerte as cabeças quando abrirem a boca.'
        ); conquista = 'twilightforest:progress_hydra' }
        @{ t = 'Ferramentas de fogo'; depois = 'Hidra'; opcional = $true; d = @(
            'O sangue da Hidra faz os &elingotes de fogo&r: ferramentas e armadura que queimam o inimigo.'
        ); conquista = 'twilightforest:fiery_set' }
        @{ t = 'Cavaleiros fantasmas'; depois = 'Lich'; sub = 'Floresta escura'; d = @(
            'Na &efloresta escura&r fica a tumba dos &ecavaleiros fantasmas&r. Vença todos.'
            ''
            'Isso libera as máquinas da &etorre de carminita&r.'
        ); conquista = 'twilightforest:progress_knights' }
        @{ t = 'Ur-Ghast'; depois = 'Cavaleiros fantasmas'; marco = $true; sub = 'Chefe da torre escura'; d = @(
            'No topo da &etorre escura&r, mate os ghasts em volta da armadilha e ative ela para puxar o &eUr-Ghast&r do céu.'
        ); conquista = 'twilightforest:progress_ur_ghast' }
        @{ t = 'Yeti alfa'; depois = 'Lich'; sub = 'Floresta de neve'; d = @(
            'Na caverna da floresta de neve vive o &eYeti alfa&r. O pelo dele protege do frio do &eglaciar&r.'
        ); conquista = 'twilightforest:progress_yeti' }
        @{ t = 'Rainha da Neve'; depois = 'Yeti alfa'; marco = $true; sub = 'Palácio da Aurora'; d = @(
            'No topo do &ePalácio da Aurora&r, no glaciar, está a &eRainha da Neve&r.'
        ); conquista = 'twilightforest:progress_glacier' }
        @{ t = 'Planaltos'; depois = @('Hidra', 'Ur-Ghast', 'Rainha da Neve'); marco = $true; sub = 'Fim da chuva ácida'; d = @(
            'Vencer a Hidra, o Ur-Ghast e a Rainha da Neve limpa a chuva ácida e abre os &eplanaltos&r.'
        ); conquista = 'twilightforest:progress_merge' }
        @{ t = 'Pé de feijão'; depois = 'Planaltos'; d = @(
            'Nas cavernas dos trolls ache os &efeijões mágicos&r e plante na terra brilhante embaixo das nuvens. Suba até os &egigantes&r.'
        ); conquista = 'twilightforest:beanstalk' }
        @{ t = 'Lâmpada de cinzas'; depois = 'Pé de feijão'; marco = $true; d = @(
            'Pegue o que o gigante deixa, volte às cavernas dos trolls e ache a &elâmpada de cinzas&r: ela queima as barreiras de espinhos.'
            ''
            '&7Por enquanto este é o fim da história do Twilight. O resto dos planaltos ainda está em construção no mod.'
        ); conquista = 'twilightforest:progress_troll' }
    ) }
    @{ t = 'Undergarden'; g = 'Dimensões'; icone = 'undergarden:catalyst'; sub = 'Um mundo escuro embaixo de tudo'; m = @(
        @{ t = 'Catalisador'; marco = $true; d = @(
            'O &ecatalisador&r abre o portal. Veja a receita com &eR&r no JEI.'
            ''
            'Faça uma moldura de &etijolos de pedra&r no formato do portal do Nether e use o catalisador nela.'
        ); item = 'undergarden:catalyst' }
        @{ t = 'Entrar no Undergarden'; depois = 'Catalisador'; d = @(
            'Um mundo &eescuro&r e cheio de criaturas podres. Leve &etochas&r, comida e armadura.'
        ); dim = 'undergarden:undergarden' }
        @{ t = 'Estilingue'; depois = 'Entrar no Undergarden'; d = @(
            'O &eestilingue&r atira pedrinhas, frutas e outras coisas que você acha por lá.'
        ); item = 'undergarden:slingshot' }
        @{ t = 'Feijões'; depois = 'Entrar no Undergarden'; opcional = $true; d = @(
            'Colha um pé de &efeijões do Undergarden&r: comida para a viagem.'
        ); conquista = 'undergarden:undergarden/underbeans' }
        @{ t = 'Abóbora roxa'; depois = 'Entrar no Undergarden'; opcional = $true; d = @(
            'Plante uma semente de &egloomgourd&r, a abóbora roxa do Undergarden.'
        ); conquista = 'undergarden:undergarden/plant_gloomgourd' }
        @{ t = 'Negociar com Stoneborn'; depois = 'Entrar no Undergarden'; opcional = $true; d = @(
            'Os &eStoneborn&r são gigantes de pedra que negociam. Troque algo com um deles.'
        ); conquista = 'undergarden:undergarden/stoneborn_trade' }
        @{ t = 'Cloggrum'; depois = 'Entrar no Undergarden'; d = @(
            'O &ecloggrum&r é o primeiro metal do Undergarden: ferramentas e armadura.'
        ); item = 'undergarden:cloggrum_ingot'; q = 4 }
        @{ t = 'Froststeel'; depois = 'Cloggrum'; d = @(
            'O &efroststeel&r é um metal gelado: as armas &adeixam o inimigo lento&r.'
        ); item = 'undergarden:froststeel_ingot' }
        @{ t = 'Utherium'; depois = 'Cloggrum'; d = @(
            'O cristal de &eutherium&r faz armas &afortes contra as criaturas podres&r.'
            ''
            '&cCuidado:&r mexer com utherium pode passar a &einfecção utérica&r. Ache um jeito de segurar ela.'
        ); item = 'undergarden:utherium_crystal' }
        @{ t = 'Tocha de fragmento'; depois = 'Utherium'; opcional = $true; d = @(
            'A &etocha de fragmento&r machuca as criaturas podres que chegam perto.'
        ); item = 'undergarden:shard_torch' }
        @{ t = 'Catacumbas'; depois = 'Cloggrum'; d = @(
            'Ache as &ecatacumbas&r: corredores antigos guardados pelos &eesquecidos&r.'
        ); conquista = 'undergarden:undergarden/catacombs' }
        @{ t = 'Guardião esquecido'; depois = 'Catacumbas'; marco = $true; sub = 'Chefe'; d = @(
            'Vença um &eGuardião Esquecido&r. Ele deixa pepitas para o &elingote esquecido&r.'
        ); conquista = 'undergarden:undergarden/kill_forgotten_guardian' }
        @{ t = 'Lingote esquecido'; depois = 'Guardião esquecido'; d = @(
            'O &elingote esquecido&r melhora as ferramentas de cloggrum: as &aferramentas esquecidas&r são as melhores do Undergarden.'
        ); item = 'undergarden:forgotten_ingot' }
        @{ t = 'As profundezas'; depois = 'Lingote esquecido'; marco = $true; d = @(
            'Quebre a barreira de &edreadrock&r no fundo do Undergarden e entre nas &eprofundezas&r.'
        ); conquista = 'undergarden:undergarden/enter_depths' }
        @{ t = 'Infusor'; depois = 'As profundezas'; d = @(
            'O &einfusor&r é a máquina das profundezas. Veja o que ele faz com &eU&r no JEI.'
        ); item = 'undergarden:infuser' }
        @{ t = 'Acampamento dos Denizens'; depois = 'As profundezas'; opcional = $true; d = @(
            'Ache um acampamento dos &eDenizens&r, o povo das profundezas.'
        ); conquista = 'undergarden:undergarden/enter_denizen_camp' }
    ) }
    @{ t = 'Espaço'; g = 'Dimensões'; icone = 'ad_astra:tier_1_rocket'; sub = 'Foguetes, oxigênio e outros planetas'; m = @(
        @{ t = 'Gerador a carvão'; marco = $true; sub = 'Energia'; d = @(
            'As máquinas do &eAd Astra&r gastam energia. O começo mais simples é o &egerador a carvão&r.'
            ''
            'Ligue as máquinas com cabos e veja as receitas com &eR&r no JEI.'
        ); item = 'ad_astra:coal_generator' }
        @{ t = 'Astrodux'; depois = 'Gerador a carvão'; opcional = $true; sub = 'Tutorial do Ad Astra'; d = @(
            'O &eAstrodux&r é o manual do Ad Astra: foguetes, combustível, trajes, estações e cada planeta.'
            ''
            'Pegue o seu como prêmio desta missão.'
        ); p = 'patchouli:guide_book'; livro = 'ad_astra:astrodux' }
        @{ t = 'Compressor'; depois = 'Gerador a carvão'; d = @(
            'O &ecompressor&r transforma lingotes em &echapas&r, usadas em quase tudo do foguete.'
        ); item = 'ad_astra:compressor' }
        @{ t = 'Aço'; depois = 'Compressor'; d = @(
            'O &ealto-forno etriônico&r usa energia para fazer &elingote de aço&r.'
        ); item = 'ad_astra:steel_ingot'; q = 8 }
        @{ t = 'Bancada da NASA'; depois = 'Aço'; marco = $true; d = @(
            'A &ebancada da NASA&r monta os foguetes.'
        ); item = 'ad_astra:nasa_workbench' }
        @{ t = 'Petróleo'; depois = 'Gerador a carvão'; d = @(
            'Encha um balde com &epetróleo&r: ele aparece em poças no oceano.'
        ); item = 'ad_astra:oil_bucket' }
        @{ t = 'Combustível'; depois = 'Petróleo'; d = @(
            'A &erefinaria&r transforma petróleo em &ecombustível de foguete&r.'
        ); item = 'ad_astra:fuel_bucket' }
        @{ t = 'Traje espacial'; depois = 'Aço'; d = @(
            'Fora da Terra não tem ar. Faça o traje completo: &ecapacete, traje, calças e botas espaciais&r.'
            ''
            'O &ecarregador de oxigênio&r enche o traje.'
        ); item = 'ad_astra:space_suit' }
        @{ t = 'Carregador de oxigênio'; depois = 'Traje espacial'; d = @(
            'Encha o tanque do traje no &ecarregador de oxigênio&r antes de cada viagem.'
        ); item = 'ad_astra:oxygen_loader' }
        @{ t = 'Foguete nível 1'; depois = 'Bancada da NASA'; marco = $true; d = @(
            'Monte o &efoguete nível 1&r, ponha em uma &eplataforma de lançamento&r e abasteça com combustível.'
            ''
            'Entre e aperte espaço para decolar. Ele vai até a &eLua&r.'
        ); item = 'ad_astra:tier_1_rocket' }
        @{ t = 'Lua'; depois = 'Foguete nível 1'; marco = $true; sub = 'Um pequeno passo'; d = @(
            'Chegue na &eLua&r. A gravidade é baixa: os pulos ficam enormes.'
            ''
            'Lá tem &edesh&r, o metal do próximo foguete.'
        ); dim = 'ad_astra:moon' }
        @{ t = 'Vila lunar'; depois = 'Lua'; opcional = $true; d = @(
            'Os &elunarianos&r têm vilas na Lua e trocam itens como aldeões.'
        ); estrutura = 'ad_astra:lunarian_village' }
        @{ t = 'Painel solar'; depois = 'Lua'; opcional = $true; d = @(
            'O &epainel solar&r gera energia de graça com a luz do Sol.'
        ); item = 'ad_astra:solar_panel' }
        @{ t = 'Distribuidor de oxigênio'; depois = 'Painel solar'; opcional = $true; d = @(
            'O &edistribuidor de oxigênio&r enche uma sala fechada de ar: dá para morar em outro planeta sem traje.'
        ); item = 'ad_astra:oxygen_distributor' }
        @{ t = 'Desh'; depois = 'Lua'; d = @(
            'Com &edesh&r você faz o &efoguete nível 2&r.'
        ); item = 'ad_astra:desh_ingot' }
        @{ t = 'Marte'; depois = 'Desh'; marco = $true; d = @(
            'O foguete nível 2 leva até &eMarte&r. Lá tem &eostrum&r, o metal do nível 3.'
        ); dim = 'ad_astra:mars' }
        @{ t = 'Traje de netherite'; depois = 'Marte'; d = @(
            'O &etraje espacial de netherite&r aguenta calor extremo. É preciso para Vênus e Mercúrio.'
        ); item = 'ad_astra:netherite_space_suit' }
        @{ t = 'Foguete nível 3'; depois = 'Traje de netherite'; d = @(
            'Com &eostrum&r monte o &efoguete nível 3&r.'
        ); item = 'ad_astra:tier_3_rocket' }
        @{ t = 'Vênus'; depois = 'Foguete nível 3'; d = @(
            'Vênus é &equente e ácida&r. Lá tem &ecalorite&r, o metal do nível 4.'
        ); dim = 'ad_astra:venus' }
        @{ t = 'Mercúrio'; depois = 'Foguete nível 3'; opcional = $true; d = @(
            'O planeta mais perto do Sol.'
        ); dim = 'ad_astra:mercury' }
        @{ t = 'Traje a jato'; depois = 'Vênus'; opcional = $true; d = @(
            'O &etraje a jato&r empurra você para a frente com força.'
        ); item = 'ad_astra:jet_suit' }
        @{ t = 'Foguete nível 4'; depois = 'Vênus'; d = @(
            'Com &ecalorite&r monte o &efoguete nível 4&r, o mais forte.'
        ); item = 'ad_astra:tier_4_rocket' }
        @{ t = 'Glacio'; depois = 'Foguete nível 4'; marco = $true; sub = 'Outro sistema solar'; d = @(
            'O foguete nível 4 chega em &eGlacio&r, o planeta gelado de outro sistema solar.'
        ); dim = 'ad_astra:glacio' }
    ) }
    @{ t = 'Utilidades'; g = 'Começo'; icone = 'ironfurnaces:iron_furnace'; sub = 'Ferramentas e truques que facilitam a vida'; m = @(
        @{ t = 'Minerar em bloco'; mod = @('cf:386134'); marco = $true; sub = 'FTB Ultimine'; d = @(
            'Segure a &etecla ao lado do 1&r e quebre um bloco: todos os blocos iguais grudados vêm junto (até 64). Funciona com minério, tronco e o que mais quiser.'
            ''
            'Um contorno mostra o que vai quebrar. Com a tecla segurada, &erole o mouse&r para trocar o formato (veio, túnel, área).'
            ''
            'Quando tiver testado, clique em &aConcluir&r.'
        ) }
        @{ t = 'Ultimine cansa'; mod = @('cf:386134'); depois = 'Minerar em bloco'; d = @(
            'Quebrar muitos blocos de uma vez com o &eUltimine&r gasta &efome&r. Leve comida.'
            ''
            'Os itens e o XP caem juntos no lugar do primeiro bloco.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Fornalha rápida'; depois = 'Minerar em bloco'; sub = 'Iron Furnaces'; d = @(
            'Fornalhas de &eferro, ouro, diamante&r e mais: cozinham e derretem &amuito mais rápido&r que a comum.'
            ''
            'Dá para melhorar uma fornalha já colocada com os &eupgrades&r do mod, sem perder o que está dentro.'
            ''
            'Objetivo: fazer a fornalha de ferro. Aperte &eR&r no item para ver a receita.'
        ); item = 'ironfurnaces:iron_furnace'; p = 'minecraft:coal'; n = 16 }
        @{ t = 'Altura dos minérios'; mod = @('just-enough-resources-jer'); depois = 'Minerar em bloco'; sub = 'Just Enough Resources'; d = @(
            'No JEI, aperte &eU&r em cima de um minério: uma aba mostra &aem que altura ele aparece mais&r.'
            ''
            'Em cima de um bicho ou monstro, mostra o que ele deixa cair.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Encantamentos explicados'; mod = @('enchantment-descriptions'); depois = 'Minerar em bloco'; marco = $true; sub = 'Enchantment Descriptions'; d = @(
            'Passe o mouse em um livro encantado: aparece o que &ecada encantamento faz&r.'
            ''
            'A bigorna não tem mais o limite de "Caro demais" (&eEasy Anvils&r).'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Encantar sem surpresa'; mod = @('easy-magic', 'enchanted-book-redesign'); depois = 'Encantamentos explicados'; sub = 'Easy Magic'; d = @(
            'Na &emesa de encantamento&r, passe o mouse nas 3 opções: ela mostra &atodos os encantamentos&r que vão sair, não só o primeiro.'
            ''
            'Não gostou? O botão ao lado &etroca as opções&r. O item e o lápis-lazúli ficam guardados na mesa.'
            ''
            'Cada &elivro encantado&r tem uma cor conforme onde serve: arma, armadura ou ferramenta.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Tirar e passar encantamentos'; mod = @('grind-enchantments', 'enchantment-transfer'); depois = 'Encantar sem surpresa'; sub = 'Grind Enchantments'; d = @(
            'Ponha um item encantado e um &elivro comum&r no &erebolo&r: os encantamentos saem do item para o livro.'
            ''
            'Quer só um? Na &ebigorna&r, ponha o item e um livro comum: escolha &aqual encantamento&r passar.'
            ''
            'Depois junte o livro com outro item na bigorna. Clique em &aConcluir&r.'
        ) }
        @{ t = 'Saco de dormir'; depois = 'Minerar em bloco'; sub = 'Comforts'; d = @(
            'O &esaco de dormir&r passa a noite sem mudar o seu ponto de renascimento. Perfeito para viagens.'
            ''
            'A &erede&r faz o contrário: dorme de dia.'
            ''
            'Objetivo: fazer o saco de dormir.'
        ); item = 'comforts:sleeping_bag_white' }
        @{ t = 'Zoom'; mod = @('ok-zoomer'); depois = 'Minerar em bloco'; sub = 'Ok Zoomer'; d = @(
            'Segure &eC&r para dar zoom. Role o mouse para ajustar.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Tocha na mão'; depois = 'Minerar em bloco'; sub = 'Dynamic Torches'; d = @(
            'Segurar uma &etocha&r ou lanterna ilumina em volta de você. Ótimo para explorar caverna sem colocar tocha em todo lugar.'
            ''
            'Objetivo: 16 tochas.'
        ); item = 'minecraft:torch'; q = 16 }
        @{ t = 'Baús de saque'; depois = 'Minerar em bloco'; sub = 'Lootr'; d = @(
            'Baús de estruturas (templos, masmorras, vilas) têm &asaque próprio para cada jogador&r. Todo mundo pode abrir o mesmo baú e ganhar itens.'
            ''
            'Esses baús têm um brilho diferente.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Trocar ofertas do aldeão'; mod = @('trade-cycling'); depois = 'Minerar em bloco'; opcional = $true; sub = 'Trade Cycling'; d = @(
            'Aldeão com ofertas ruins? Na tela de troca tem um &ebotão&r que sorteia ofertas novas, enquanto ele ainda não negociou com ninguém.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Netherite melhor'; depois = 'Minerar em bloco'; marco = $true; sub = 'Advanced Netherite'; d = @(
            'Depois da netherite ainda tem mais: lingotes de netherite com ferro, ouro, esmeralda e diamante. Cada um dá ferramentas e armaduras com bônus próprios.'
            ''
            'Veja as receitas com &eU&r em cima do lingote de netherite.'
            ''
            'Objetivo: fazer o lingote de netherite com diamante.'
        ); item = 'advancednetherite:netherite_diamond_ingot' }
        @{ t = 'Lingote de netherita com ferro'; depois = 'Netherite melhor'; d = @(
            'O Advanced Netherite junta netherita com &eferro&r, &eouro&r, &eesmeralda&r ou &ediamante&r. Cada um dá um bônus diferente.'
            ''
            'Objetivo: fazer o lingote de netherita com ferro.'
        ); item = 'advancednetherite:netherite_iron_ingot' }
        @{ t = 'Picareta de netherita com diamante'; depois = 'Lingote de netherita com ferro'; opcional = $true; d = @(
            'Uma das picaretas mais fortes do jogo. Projeto para o fim.'
            ''
            'Objetivo: fazer a picareta de netherita com diamante.'
        ); item = 'advancednetherite:netherite_diamond_pickaxe' }
        @{ t = 'Construção gigante'; depois = 'Minerar em bloco'; opcional = $true; sub = 'Building Gadgets'; d = @(
            'O &egadget de construção&r coloca vários blocos de uma vez, e o de cópia copia e cola construções inteiras.'
            ''
            'Eles gastam energia (FE). Veja com &eU&r em cima deles como carregar.'
            ''
            'Objetivo: fazer o gadget de construção.'
        ); item = 'buildinggadgets2:gadget_building' }
        @{ t = 'Portal gun'; depois = 'Minerar em bloco'; opcional = $true; sub = 'Aperture Innovations'; d = @(
            'A &eportal gun&r do jogo Portal: atire um portal &bazul&r e um &6laranja&r e atravesse de um para o outro.'
            ''
            'Objetivo: fazer a portal gun.'
        ); item = 'aperture_innovations:portal_gun' }
        @{ t = 'Botas de queda longa'; depois = 'Portal gun'; d = @(
            'As &ebotas de queda longa&r tiram o dano de queda. Combinam com o portal gun.'
            ''
            'Objetivo: fazer as botas de queda longa.'
        ); item = 'aperture_innovations:long_fall_boots' }
        @{ t = 'Cubo companheiro'; mod = @('aperture-innovations'); depois = 'Portal gun'; opcional = $true; d = @(
            'Faça um &ecubo de armazenamento&r (aperte &eR&r no item). O cubo tem variantes, como o &ecubo companheiro&r com coração.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Fumar'; mod = @('cf:896915'); depois = 'Minerar em bloco'; opcional = $true; sub = 'Tobacconist'; d = @(
            'Plante tabaco, seque e fume no cachimbo. É só diversão: cada tipo de folha dá um efeito.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Cachimbo de madeira'; depois = 'Fumar'; d = @(
            'O &ecachimbo de madeira&r é o primeiro. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: fazer o cachimbo de madeira.'
        ); item = 'tobacconistmod:wooden_smoking_pipe' }
        @{ t = 'Plantar tabaco'; depois = 'Fumar'; d = @(
            'Plante &esementes de tabaco&r e seque as folhas (veja como no JEI). Cada tipo de folha tem um efeito.'
            ''
            'Objetivo: 4 sementes de tabaco.'
        ); item = 'tobacconistmod:virginia_tobacco_seeds'; q = 4 }
        @{ t = 'Guia do tabaco'; depois = 'Plantar tabaco'; d = @(
            'O &eguia do Tobacconist&r explica os tipos de tabaco, cachimbos, charutos e narguilé.'
            ''
            'Objetivo: pegar o guia do tabaco.'
        ); item = 'tobacconistmod:tobacco_guide' }
        @{ t = 'Cachimbo de ouro'; depois = 'Guia do tabaco'; opcional = $true; d = @(
            'Cachimbos melhores duram mais. Há de cobre, ferro, ouro, joias e até netherita.'
            ''
            'Objetivo: fazer o cachimbo de ouro.'
        ); item = 'tobacconistmod:gold_smoking_pipe' }
        @{ t = 'Charuto'; depois = 'Guia do tabaco'; opcional = $true; d = @(
            'O &echaruto&r usa várias folhas secas. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: fazer um charuto.'
        ); item = 'tobacconistmod:cigar' }
        @{ t = 'Cigarro'; depois = 'Plantar tabaco'; opcional = $true; d = @(
            'O &ecigarro&r é feito com folha seca e papel de enrolar. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: fazer um cigarro.'
        ); item = 'tobacconistmod:cigarette' }
        @{ t = 'Bancada que mostra'; depois = 'Minerar em bloco'; mod = @('visual-workbench'); sub = 'Visual Workbench'; d = @(
            'Os itens colocados na &ebancada de trabalho&r aparecem em cima dela.'
            ''
            'Objetivo: fazer uma mesa de trabalho.'
        ); item = 'minecraft:crafting_table' }
        @{ t = 'Atravessar a grama'; depois = 'Minerar em bloco'; mod = @('cut-through'); sub = 'Cut Through'; d = @(
            'Você &eataca através&r de grama, flores e plantas sem quebrar elas.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Posto de troca'; depois = 'Minerar em bloco'; marco = $true; sub = 'Bartering Station'; d = @(
            'O &eposto de troca&r faz a troca com &epiglins&r automaticamente, sem chegar perto deles.'
            ''
            'Objetivo: fazer o posto de troca.'
        ); item = 'barteringstation:bartering_station' }
        @{ t = 'Ouro na troca'; depois = 'Posto de troca'; mod = @('bartering-station'); d = @(
            'Coloque &elingotes de ouro&r no posto com um piglin por perto e pegue o que ele dá em troca.'
            ''
            'Objetivo: 16 lingotes de ouro.'
        ); item = 'minecraft:gold_ingot'; q = 16 }
        @{ t = 'Troca automática'; depois = 'Ouro na troca'; opcional = $true; mod = @('bartering-station'); d = @(
            'Ligue funis no posto de troca para colocar ouro e tirar os itens sozinho.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Novas profissões'; depois = 'Minerar em bloco'; marco = $true; sub = 'Villagers Plus'; d = @(
            'O &eVillagers Plus&r dá novas profissões aos aldeões. Cada uma tem a sua estação de trabalho.'
            ''
            'Faça uma &ebacia encantada&r, a estação do ocultista.'
            ''
            'Objetivo: fazer a bacia encantada.'
        ); item = 'villagersplus:occultist_table' }
        @{ t = 'Aquário'; depois = 'Novas profissões'; d = @(
            'O &eaquário&r é a estação do oceanógrafo.'
            ''
            'Objetivo: fazer o aquário.'
        ); item = 'villagersplus:oceanographer_table' }
        @{ t = 'Canteiro de flores'; depois = 'Aquário'; d = @(
            'O &ecanteiro de flores&r é a estação do horticultor.'
            ''
            'Objetivo: fazer o canteiro de flores.'
        ); item = 'villagersplus:oak_horticulturist_table' }
        @{ t = 'Alaúde'; depois = 'Minerar em bloco'; sub = 'Immersive Melodies'; d = @(
            'O &eImmersive Melodies&r tem instrumentos para tocar músicas de verdade, sozinho ou com os amigos.'
            ''
            'Faça um &ealaúde&r e segure o botão direito para escolher a música.'
            ''
            'Objetivo: fazer o alaúde.'
        ); item = 'immersive_melodies:lute' }
        @{ t = 'Flauta'; depois = 'Alaúde'; d = @(
            'Uma &eflauta&r.'
            ''
            'Objetivo: fazer a flauta.'
        ); item = 'immersive_melodies:flute' }
        @{ t = 'Piano'; depois = 'Flauta'; d = @(
            'Um &epiano&r para a sala de música.'
            ''
            'Objetivo: fazer o piano.'
        ); item = 'immersive_melodies:piano' }
        @{ t = 'Troféu de bicho'; depois = 'Minerar em bloco'; sub = 'Jonn''s Trophies'; d = @(
            'Às vezes um bicho derrotado solta um &etroféu&r com a miniatura dele.'
            ''
            'Objetivo: pegar um troféu.'
        ); item = 'trophymanager:trophy' }
        @{ t = 'Estante de troféus'; depois = 'Troféu de bicho'; mod = @('jonns-trophies'); d = @(
            'Coloque os troféus na parede ou em uma prateleira e monte a sua coleção.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Troféu de chefe'; depois = 'Estante de troféus'; opcional = $true; mod = @('jonns-trophies'); d = @(
            'Os &echefes&r também soltam troféus. Tente conseguir um.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Guardas da vila'; depois = 'Minerar em bloco'; marco = $true; mod = @('guard-villagers'); sub = 'Guard Villagers'; d = @(
            'As vilas têm &eguardas&r que lutam contra monstros e saqueadores.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Armar um guarda'; depois = 'Guardas da vila'; mod = @('guard-villagers'); d = @(
            'Agache e clique com o botão direito em um aldeão sem profissão segurando uma &eespada&r: ele vira guarda.'
            ''
            'Objetivo: ter uma espada de ferro na mão e armar um aldeão.'
        ); item = 'minecraft:iron_sword' }
        @{ t = 'Guarda ferido'; depois = 'Armar um guarda'; opcional = $true; mod = @('guard-villagers'); d = @(
            'Os &eclérigos&r curam os guardas e os ferreiros consertam o equipamento deles.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Folhas somem'; mod = @('leaves-be-gone'); depois = 'Minerar em bloco'; sub = 'Leaves Be Gone'; d = @(
            'Corte o tronco de uma árvore: as &efolhas&r somem logo depois, e as mudas e maçãs caem no chão.'
            ''
            'Corte uma árvore inteira e clique em &aConcluir&r.'
        ) }
        @{ t = 'Clique através da grama'; mod = @('reach-behind'); depois = 'Minerar em bloco'; sub = 'Reach Behind'; d = @(
            'Grama alta, flores e tochas não atrapalham mais: o clique &aatravessa&r e acerta o bloco ou o bicho de trás.'
            ''
            'Quebre um bloco atrás de grama alta e clique em &aConcluir&r.'
        ) }
        @{ t = 'Onde eu morri'; mod = @('death-finder'); depois = 'Minerar em bloco'; sub = 'Death Finder'; d = @(
            'Quando você morre, o jogo mostra as &ecoordenadas&r de onde ficaram os seus itens.'
            ''
            'Os itens somem depois de 5 minutos no chão: volte rápido. O mapa grande (&eM&r) também marca o lugar.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Barco e cama'; mod = @('boat-break-fix', 'better-beds'); depois = 'Minerar em bloco'; opcional = $true; sub = 'Correções pequenas'; d = @(
            'O &ebarco&r não quebra mais ao cair de certas alturas, e as &ecamas&r ficam mais leves e bonitas.'
            ''
            'Nada para fazer: só saber. Clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Create: energia'; g = 'Tecnologia'; icone = 'createaddition:electric_motor'; sub = 'Create Crafts and Additions: eletricidade'; m = @(
        @{ t = 'Giro vira energia'; marco = $true; sub = 'Alternador'; d = @(
            'O &ealternador&r recebe giro do Create e faz &eenergia elétrica&r (FE).'
            'É a energia que as máquinas do Mekanism e de outros mods usam.'
        ); item = 'createaddition:alternator' }
        @{ t = 'Laminador'; depois = 'Giro vira energia'; d = @(
            'O &elaminador&r gira e transforma lingotes em &ehastes&r e chapas em &efios&r.'
        ); item = 'createaddition:rolling_mill' }
        @{ t = 'Fio de cobre'; depois = 'Laminador'; d = @(
            'O &efio de cobre&r enrolado no &ecarretel&r liga os conectores e leva energia.'
        ); item = 'createaddition:copper_spool'; q = 2 }
        @{ t = 'Conectores'; depois = 'Fio de cobre'; d = @(
            'Ponha um &econector&r em cada máquina. Clique com o carretel em um e depois no outro: o fio liga os dois.'
            'O &econector grande&r leva mais energia e mais longe.'
        ); item = 'createaddition:connector'; q = 4 }
        @{ t = 'Acumulador'; depois = 'Conectores'; d = @(
            'O &eacumulador&r é uma bateria grande. Guarda energia para a noite e para quando o giro para.'
        ); item = 'createaddition:modular_accumulator' }
        @{ t = 'Motor elétrico'; depois = 'Conectores'; marco = $true; d = @(
            'O &emotor elétrico&r faz o contrário: energia vira giro. Dá para escolher a velocidade.'
            'Assim uma fábrica longe recebe força só por fio.'
        ); item = 'createaddition:electric_motor' }
        @{ t = 'Bobina de Tesla'; depois = 'Acumulador'; opcional = $true; d = @(
            'A &ebobina de Tesla&r carrega itens com energia que passam embaixo dela.'
        ); item = 'createaddition:tesla_coil' }
        @{ t = 'Biocombustível'; depois = 'Giro vira energia'; opcional = $true; d = @(
            'Sementes na prensa dão &eóleo de sementes&r; misturado vira &ebiocombustível&r.'
            'Com o &equeimador com canudo&r, o queimador de blaze é alimentado por líquido. Veja tudo no JEI.'
        ); item = 'createaddition:straw' }
        @{ t = 'Electrum'; depois = 'Laminador'; opcional = $true; d = @(
            'Ouro e prata no misturador viram &eelectrum&r, um fio melhor para levar energia.'
        ); item = 'createaddition:electrum_ingot'; q = 4 }
    ) }
    @{ t = 'Create: addons'; g = 'Tecnologia'; icone = 'create_jetpack:jetpack'; sub = 'Mais máquinas, encantos e equipamentos'; m = @(
        @{ t = 'Jetpack'; marco = $true; sub = 'Create Jetpack'; d = @(
            'O &ejetpack&r usa o ar do tanque de ar para &avoar&r. Feito a partir do tanque de ar de cobre.'
            'Encha de ar como o tanque normal. A versão de netherita aguenta mais.'
        ); item = 'create_jetpack:jetpack'; p = 'minecraft:copper_ingot'; n = 8 }
        @{ t = 'Capacete com óculos'; sub = 'Create Goggles'; depois = 'Jetpack'; d = @(
            'Junte os &eóculos de engenheiro&r com um capacete e use os dois de uma vez.'
            'Os &etanques de ar&r de ferro, ouro e diamante protegem como peitoral.'
        ); item = 'creategoggles:goggle_iron_helmet' }
        @{ t = 'Encantar com máquinas'; marco = $true; sub = 'Create Enchantment Industry'; solta = $true; d = @(
            'O &eencantador de blaze&r encanta itens sozinho, usando &eXP líquido&r.'
            'Veja no JEI e no Ponder (&eW&r) como juntar XP líquido e montar a linha.'
        ); item = 'create_enchantment_industry:blaze_enchanter' }
        @{ t = 'Esmeril mecânico'; depois = 'Encantar com máquinas'; d = @(
            'O &eesmeril mecânico&r tira encantos de itens e devolve o XP.'
        ); item = 'create_enchantment_industry:mechanical_grindstone' }
        @{ t = 'Impressora'; depois = 'Encantar com máquinas'; opcional = $true; d = @(
            'A &eimpressora&r copia livros encantados e livros escritos usando XP líquido.'
        ); item = 'create_enchantment_industry:printer' }
        @{ t = 'Lanterna de XP'; depois = 'Encantar com máquinas'; opcional = $true; d = @(
            'A &elanterna de experiência&r ilumina e guarda XP. Bonita na base.'
        ); item = 'create_enchantment_industry:experience_lantern' }
        @{ t = 'Minério infinito'; marco = $true; sub = 'Create Ore Excavation'; solta = $true; d = @(
            'Há &everos de minério&r escondidos embaixo dos chunks. O &elocalizador de veios&r diz o que tem no chunk.'
        ); item = 'createoreexcavation:vein_finder' }
        @{ t = 'Perfuratriz'; depois = 'Minério infinito'; d = @(
            'A &eperfuratriz&r em cima de um veio, com uma &ebroca&r e giro, tira minério &asem acabar&r.'
            'Veja no Ponder (&eW&r) como montar.'
        ); item = 'createoreexcavation:drilling_machine'; p = 'createoreexcavation:drill'; n = 1 }
        @{ t = 'Atlas de veios'; depois = 'Minério infinito'; opcional = $true; d = @(
            'O &eatlas&r guarda os veios que você já achou.'
        ); item = 'createoreexcavation:vein_atlas' }
        @{ t = 'Bateria cinética'; sub = 'Create Connected'; solta = $true; d = @(
            'O Create Connected traz peças que faltam: &ebateria cinética&r (guarda giro), freio, embreagens e caixas novas.'
        ); item = 'create_connected:kinetic_battery' }
        @{ t = 'Silo de itens'; depois = 'Bateria cinética'; opcional = $true; d = @(
            'O &esilo&r guarda muito item, empilhando em altura. O &evaso de fluido&r faz o mesmo com líquidos.'
        ); item = 'create_connected:item_silo' }
        @{ t = 'Caixa de 6 lados'; depois = 'Bateria cinética'; opcional = $true; d = @(
            'A &ecaixa de engrenagens de 6 lados&r leva o giro para todas as direções.'
        ); item = 'create_connected:six_way_gearbox' }
        @{ t = 'Cortadora'; sub = 'Slice and Dice'; solta = $true; d = @(
            'A &ecortadora&r segura uma faca e corta comida no depósito: as receitas da tábua do Farmer''s Delight sozinhas.'
            'O &eregador&r molha a plantação e faz crescer mais rápido.'
        ); item = 'sliceanddice:slicer' }
        @{ t = 'Cozinha automática'; mod = @('create-central-kitchen'); sub = 'Create Central Kitchen'; depois = 'Cortadora'; opcional = $true; d = @(
            'Com o Central Kitchen, &ebicos&r, &ebraços&r e &edeployers&r cozinham as receitas da panela e da frigideira dos mods de comida.'
            '&7Clique em Concluir quando montar algo.'
        ) }
        @{ t = 'Velas especiais'; sub = 'Dreams and Desires'; solta = $true; d = @(
            'As &evelas catalisadoras&r dão processos novos ao vento do ventilador: congelar, lixar, ferver e mais.'
            'Veja no Ponder (&eW&r).'
        ); item = 'dndesires:freezing_sail' }
        @{ t = 'Prensa hidráulica'; depois = 'Velas especiais'; opcional = $true; d = @(
            'A &eprensa hidráulica&r e o &eventilador industrial&r são versões mais fortes das máquinas do Create.'
        ); item = 'dndesires:hydraulic_press' }
        @{ t = 'Milk-shake'; depois = 'Velas especiais'; opcional = $true; d = @(
            'O Dreams and Desires tem &emilk-shakes&r. Misture no misturador e encha com o bico.'
        ); item = 'dndesires:vanilla_milkshake' }
        @{ t = 'Blocos que copiam'; sub = 'Copycats+'; solta = $true; d = @(
            'Os blocos &ecopycat&r copiam a textura de qualquer bloco: clique neles com o bloco na mão.'
            'Degraus, rampas, portas e cercas de qualquer material.'
        ); item = 'copycats:copycat_slope'; q = 4 }
        @{ t = 'Decoração industrial'; sub = 'Create Deco'; depois = 'Blocos que copiam'; d = @(
            'Passarelas, grades, janelas e chapas no estilo do Create. Veja tudo no JEI.'
        ); item = 'createdeco:andesite_catwalk'; q = 8 }
        @{ t = 'Cadeiras'; sub = 'Interiors'; depois = 'Blocos que copiam'; opcional = $true; d = @(
            'Cadeiras e sofás no estilo do Create. Funcionam também dentro de trens.'
        ); item = 'interiors:kelp_chair' }
        @{ t = 'Navegador'; sub = 'Create Railways Navigator'; solta = $true; opcional = $true; d = @(
            'O &enavegador&r acha a rota de trem entre duas estações, com horários.'
        ); item = 'createrailwaysnavigator:navigator' }
        @{ t = 'Terminal no trem'; mod = @('create-contraption-terminals'); sub = 'Contraption Terminals'; depois = 'Navegador'; opcional = $true; d = @(
            'O terminal do &eTom''s Storage&r funciona dentro de trens e máquinas que andam.'
            '&7Clique em Concluir quando testar.'
        ) }
        @{ t = 'Dirigíveis'; mod = @('create-aeronautics'); sub = 'Create Aeronautics'; solta = $true; marco = $true; d = @(
            'Com o Aeronautics, construções do Create &avoam&r: dirigíveis, aviões, barcos e carros.'
            'Veja os blocos novos no JEI e o Ponder (&eW&r) de cada um.'
            '&7Clique em Concluir quando montar seu primeiro veículo.'
        ) }
        @{ t = 'Jetpack de netherita'; depois = 'Jetpack'; opcional = $true; d = @(
            'Aguenta mais ar e protege como peitoral de netherita.'
        ); item = 'create_jetpack:netherite_jetpack' }
        @{ t = 'Voar com o jetpack'; mod = @('create-jetpack'); depois = 'Jetpack'; d = @(
            'Com o jetpack cheio no peito, segure &epular&r no ar para subir. Veja em &eControles&r a tecla do modo pairar.'
            '&7Clique em Concluir quando voar.'
        ) }
        @{ t = 'Tanque de diamante'; depois = 'Capacete com óculos'; d = @(
            'O &etanque de ar de diamante&r protege como peitoral de diamante e guarda ar.'
        ); item = 'creategoggles:diamond_backtank' }
        @{ t = 'Mergulho com óculos'; depois = 'Capacete com óculos'; opcional = $true; d = @(
            'O &ecapacete de mergulho com óculos&r: respira na água e mostra as máquinas.'
        ); item = 'creategoggles:goggle_diving_helmet' }
        @{ t = 'Forja de blaze'; depois = 'Encantar com máquinas'; opcional = $true; d = @(
            'A &eforja de blaze&r junta encantos e faz receitas especiais com XP líquido. Veja no JEI.'
        ); item = 'create_enchantment_industry:blaze_forger' }
        @{ t = 'Relógio de estação'; depois = 'Navegador'; opcional = $true; d = @(
            'O &erelógio de estação&r e os &epainéis avançados&r mostram horários e destinos dos trens.'
        ); item = 'createrailwaysnavigator:train_station_clock' }
        @{ t = 'Painel avançado'; depois = 'Relógio de estação'; opcional = $true; d = @(
            'Monte um painel de partidas igual ao de estação de verdade.'
        ); item = 'createrailwaysnavigator:advanced_display' }
        @{ t = 'Porta que copia'; depois = 'Blocos que copiam'; opcional = $true; d = @(
            'Portas e alçapões copycat ficam com a textura do bloco que você escolher.'
        ); item = 'copycats:copycat_door' }
        @{ t = 'Grades e janelas'; depois = 'Decoração industrial'; opcional = $true; d = @(
            'Grades de andesito e janelas de latão do Create Deco para fábricas bonitas.'
        ); item = 'createdeco:brass_window'; q = 4 }
        @{ t = 'Barras'; depois = 'Grades e janelas'; opcional = $true; d = @(
            'Barras de metal em vários materiais.'
        ); item = 'createdeco:andesite_bars'; q = 8 }
        @{ t = 'Motor Stirling'; depois = 'Velas especiais'; opcional = $true; d = @(
            'O &emotor Stirling&r gira com calor. Uma fonte de força pequena e simples.'
        ); item = 'dndesires:stirling_engine' }
        @{ t = 'Furadeira de mão'; depois = 'Velas especiais'; opcional = $true; d = @(
            'A &efuradeira&r e a &eserra de mão&r quebram blocos rápido com a força do Create.'
        ); item = 'dndesires:handheld_drill' }
    ) }
    @{ t = 'Explorar'; g = 'Aventura'; icone = 'naturescompass:naturescompass'; sub = 'Ferramentas para achar tudo pelo mundo'; m = @(
        @{ t = 'Pé na estrada'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O mundo do Minezada tem &ecentenas de estruturas&r novas e quase &e200 biomas&r. Os capítulos deste grupo mostram o que procurar.'
            ''
            'Os &ebaús de estruturas&r são de cada jogador (&eLootr&r): quem chega depois também ganha o tesouro.'
            ''
            '&7Leve cama, comida, tochas e blocos. Marque o caminho no mapa (tecla &fM&7).'
        ) }
        @{ t = 'Bússola de biomas'; depois = 'Pé na estrada'; d = @(
            'A &eNature''s Compass&r aponta para o bioma que você escolher.'
            ''
            'Clique com o botão direito para abrir a lista, escolha o bioma e siga a agulha.'
        ); item = 'naturescompass:naturescompass' }
        @{ t = 'Bússola de estruturas'; depois = 'Pé na estrada'; d = @(
            'A &eExplorer''s Compass&r faz o mesmo com &eestruturas&r: vilas, templos, masmorras e castelos.'
        ); item = 'explorerscompass:explorerscompass' }
        @{ t = 'Atlas'; depois = 'Pé na estrada'; opcional = $true; d = @(
            'O &eMap Atlases&r junta mapas de papel em um livro. Na mão secundária vira um mapa que se desenha sozinho.'
        ); item = 'map_atlases:atlas' }
        @{ t = 'Pergaminho de volta'; depois = 'Pé na estrada'; d = @(
            'O &epergaminho de retorno&r leva de volta para a última waystone ou cama. Bom para voltar de uma viagem longa.'
        ); item = 'waystones:return_scroll' }
        @{ t = 'Waystone'; depois = 'Pé na estrada'; sub = 'Waystones'; d = @(
            'As &ewaystones&r são pedras de teletransporte. Ache uma em uma vila ou faça a sua, e clique nela para ativar.'
            ''
            'Depois é só abrir qualquer waystone ativada e escolher para onde ir.'
        ); item = 'waystones:waystone' }
        @{ t = 'Pedra de teleporte'; depois = 'Waystone'; d = @('A &epedra de teleporte&r abre a lista de waystones de qualquer lugar.'); item = 'waystones:warp_stone' }
        @{ t = 'Placa de teleporte'; depois = 'Waystone'; opcional = $true; d = @('A &eplaca de teleporte&r liga dois pontos: pise em uma e saia na outra.'); item = 'waystones:warp_plate' }
        @{ t = 'Atlas na mão secundária'; depois = 'Atlas'; mod = @('map-atlases-forge'); opcional = $true; d = @('Segure o atlas na &emão secundária&r (tecla &eF&r troca de mão) para ver o mapa na tela enquanto anda.') }
        @{ t = 'Atlas em outra dimensão'; depois = 'Atlas'; mod = @('map-atlases-forge'); opcional = $true; d = @('Leve o atlas para o &eNether&r ou o &eEnd&r e faça mapas lá também. O desenho do atlas muda conforme a dimensão.') }
        @{ t = 'Ilha de cogumelos'; depois = 'Bússola de biomas'; mod = @('natures-compass'); d = @('Use a bússola de biomas para achar os &ecampos de cogumelo&r, onde não nasce monstro.'); bioma = 'minecraft:mushroom_fields' }
        @{ t = 'Bioma raro'; depois = 'Bússola de biomas'; mod = @('natures-compass'); opcional = $true; d = @('Escolha na bússola um bioma que você nunca viu e vá até ele.') }
        @{ t = 'Mansão da floresta'; depois = 'Bússola de estruturas'; mod = @('explorers-compass'); d = @('Use a bússola de estruturas para achar uma &emansão da floresta&r, cheia de illagers.'); estrutura = 'minecraft:mansion' }
        @{ t = 'Estrutura rara'; depois = 'Bússola de estruturas'; mod = @('explorers-compass'); opcional = $true; d = @('Escolha na bússola uma estrutura que você nunca visitou e vá até ela.') }
        @{ t = 'Saco de dormir'; depois = 'Pé na estrada'; sub = 'Comforts'; d = @(
            'O &esaco de dormir&r passa a noite em qualquer lugar &asem mudar o ponto de renascimento&r.'
        ); item = 'comforts:sleeping_bag_white' }
        @{ t = 'Rede'; depois = 'Saco de dormir'; d = @('A &erede&r é o contrário: deita durante o dia e pula até a noite. Também não muda o renascimento.'); item = 'comforts:hammock_white' }
        @{ t = 'Corda e prego'; depois = 'Rede'; d = @('A &ecorda e prego&r prende a rede na parede.'); item = 'comforts:rope_and_nail' }
        @{ t = 'Cochilo na rede'; depois = 'Corda e prego'; mod = @('comforts'); opcional = $true; d = @('Monte uma rede entre duas cordas e tire um cochilo de dia.') }
        @{ t = 'Chapéus'; depois = 'Pé na estrada'; mod = @('hats-renewed'); opcional = $true; sub = 'Hats Renewed'; d = @(
            'Os bichos andam de &echapéu&r. Derrote um para ganhar o chapéu dele.'
            ''
            'Para escolher qual usar, veja a tecla em Controles (busque &echapéu&r ou &ehat&r).'
        ) }
        @{ t = 'Coleção de chapéus'; depois = 'Chapéus'; mod = @('hats-renewed'); opcional = $true; d = @('Junte chapéus de cinco bichos diferentes.') }
        @{ t = 'Chapéu de mob raro'; depois = 'Chapéus'; mod = @('hats-renewed'); opcional = $true; d = @('Ganhe o chapéu de um bicho difícil, como um chefe ou um mob do Nether, e use ele.') }
        @{ t = 'Escova de ferro'; depois = 'Pé na estrada'; sub = 'Better Archeology'; d = @(
            'O &eBetter Archeology&r deixa a arqueologia maior: escovas melhores, fósseis e artefatos.'
            ''
            'Faça uma &eescova de ferro&r, que escova mais rápido.'
        ); item = 'betterarcheology:iron_brush' }
        @{ t = 'Mesa de arqueologia'; depois = 'Escova de ferro'; d = @('A &emesa de arqueologia&r identifica os artefatos que você acha.'); item = 'betterarcheology:archeology_table' }
        @{ t = 'Cacos de artefato'; depois = 'Escova de ferro'; d = @('Escove &eterra fossilífera&r e areia suspeita para achar &ecacos de artefato&r.'); item = 'betterarcheology:artifact_shards' }
        @{ t = 'Artefato identificado'; depois = 'Mesa de arqueologia'; mod = @('better-archeology'); d = @('Coloque os cacos na mesa e identifique um &eartefato&r. Cada um tem um poder diferente.') }
        @{ t = 'Totem do crescimento'; depois = 'Artefato identificado'; opcional = $true; d = @('O &etotem do crescimento&r acelera as plantas em volta.'); item = 'betterarcheology:growth_totem' }
        @{ t = 'Minecraft mais novo'; depois = 'Pé na estrada'; mod = @('vanillabackport'); sub = 'Vanilla Backport'; d = @(
            'O pack traz para a 1.21.1 coisas das versões mais novas do Minecraft: &eferramentas de cobre&r, o &ejardim pálido&r, o &eghast feliz&r e mais.'
        ) }
        @{ t = 'Picareta de cobre'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @('Faça uma &epicareta de cobre&r, entre a de pedra e a de ferro.'); item = 'minecraft:copper_pickaxe' }
        @{ t = 'Espada de cobre'; depois = 'Picareta de cobre'; mod = @('vanillabackport'); d = @('Uma &eespada de cobre&r.'); item = 'minecraft:copper_sword' }
        @{ t = 'Capacete de cobre'; depois = 'Picareta de cobre'; mod = @('vanillabackport'); d = @('A armadura de cobre começa pelo &ecapacete&r.'); item = 'minecraft:copper_helmet' }
        @{ t = 'Tocha de cobre'; depois = 'Picareta de cobre'; mod = @('vanillabackport'); d = @('A &etocha de cobre&r tem a chama verde.'); item = 'minecraft:copper_torch'; q = 8 }
        @{ t = 'Baú de cobre'; depois = 'Tocha de cobre'; mod = @('vanillabackport'); d = @('O &ebaú de cobre&r é onde o golem de cobre guarda as coisas.'); item = 'minecraft:copper_chest' }
        @{ t = 'Jardim pálido'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @('Ache o &ejardim pálido&r, uma floresta cinza e silenciosa, e pegue &etronco de carvalho pálido&r.'); item = 'minecraft:pale_oak_log'; q = 8 }
        @{ t = 'Coração do rangedor'; depois = 'Jardim pálido'; mod = @('vanillabackport'); d = @('À noite o jardim pálido tem &erangedores&r. Quebre o &ecoração&r dentro de um tronco para parar eles.'); item = 'minecraft:creaking_heart' }
        @{ t = 'Prateleira nova'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @('A &eprateleira&r mostra até três itens.'); item = 'minecraft:oak_shelf' }
        @{ t = 'Folhas caídas'; depois = 'Prateleira nova'; opcional = $true; mod = @('vanillabackport'); d = @('As &efolhas caídas&r enfeitam o chão da floresta.'); item = 'minecraft:leaf_litter'; q = 8 }
        @{ t = 'Ghast seco'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @('Ache um &eghast seco&r no Nether e ponha na água: ele vira um &eghast feliz&r, que você pode montar.'); item = 'minecraft:dried_ghast' }
        @{ t = 'Vilas e caminhos'; mod = @('mmv-moogs-missing-villages', 'mp-moogs-paths'); depois = 'Pé na estrada'; sub = 'Moog'; d = @(
            'Agora tem &evilas na selva e no pântano&r, e &ecaminhos de terra&r ligam vilas e estruturas.'
            ''
            'Perdido? Siga um caminho: ele leva a algum lugar.'
            ''
            'Objetivo: achar uma vila. Clique em &aConcluir&r quando achar.'
        ) }
        @{ t = 'Acampar'; mod = @('lets-do-camping'); depois = 'Pé na estrada'; marco = $true; sub = "Let's Do Camping"; d = @(
            '{image:camping:textures/item/marshmallow.png width:32 height:32 align:center}'
            'Barraca, mochila e churrasqueira para viagens longas. Aperte &eR&r em cada item para ver a receita.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Barraca'; depois = 'Acampar'; d = @(
            'A &ebarraca&r é uma cama grande que você monta longe de casa.'
            ''
            'Objetivo: 1 barraca de qualquer cor.'
        ); item = 'camping:tent_white' }
        @{ t = 'Mochila pequena'; depois = 'Barraca'; d = @(
            'A &emochila pequena&r guarda itens extras. Coloque no chão ou carregue nas costas.'
            ''
            'Objetivo: 1 mochila pequena.'
        ); item = 'camping:small_backpack' }
        @{ t = 'Mochila de trilha'; depois = 'Mochila pequena'; d = @(
            'A &emochila de trilha&r guarda bem mais.'
            ''
            'Objetivo: 1 mochila de trilha.'
        ); item = 'camping:large_backpack' }
        @{ t = 'Churrasqueira'; depois = 'Acampar'; d = @(
            'A &echurrasqueira&r assa comida sobre o carvão.'
            ''
            'Objetivo: 1 churrasqueira.'
        ); item = 'camping:grill' }
        @{ t = 'Marshmallow assado'; depois = 'Churrasqueira'; forma = 'heart'; d = @(
            'Espete um &emarshmallow&r em um graveto e segure perto do fogo.'
            ''
            'Objetivo: 1 marshmallow assado.'
        ); item = 'camping:roasted_marshmallow' }
        @{ t = 'Repelente'; depois = 'Acampar'; opcional = $true; d = @(
            'No pântano aparecem &cnuvens de mosquitos&r. O &erepelente&r espanta eles.'
            ''
            'Objetivo: 1 repelente.'
        ); item = 'camping:mosquito_repellent' }
    ) }
    @{ t = 'Masmorras e tesouros'; g = 'Aventura'; icone = 'artifacts:cloud_in_a_bottle'; sub = 'Masmorras, templos e minas reformulados'; m = @(
        @{ t = 'Baú só seu'; marco = $true; d = @(
            'Abra um baú de estrutura. Com o &eLootr&r cada jogador tem o próprio tesouro em cada baú.'
            ''
            'Baú do Lootr tem um contorno diferente. Não quebre: é só abrir.'
        ); conquista = 'lootr:1chest' }
        @{ t = 'Caçador de baús'; depois = 'Baú só seu'; opcional = $true; d = @(
            'Abra &e25 baús&r de estruturas diferentes.'
        ); conquista = 'lootr:25loot' }
        @{ t = 'Masmorra'; depois = 'Baú só seu'; d = @(
            'As masmorras pequenas (YUNG''s Better Dungeons) mudam conforme o bicho: zumbi, esqueleto ou aranha.'
            ''
            'Quebre o &egerador de monstros&r ou ponha tochas em volta para ele parar.'
        ); conquista = 'betterdungeons:small_dungeon' }
        @{ t = 'Todas as masmorras'; depois = 'Masmorra'; opcional = $true; d = @(
            'Visite todos os tipos de masmorra do YUNG''s Better Dungeons.'
        ); conquista = 'betterdungeons:all_dungeons' }
        @{ t = 'Mina abandonada'; depois = 'Baú só seu'; d = @(
            'As minas abandonadas mudam com o bioma: de gelo, de deserto, de selva, de cogumelo.'
            ''
            'Têm trilhos, carrinhos com baú e elevadores.'
        ); estrutura = 'bettermineshafts:mineshaft_oak' }
        @{ t = 'Templo do deserto'; depois = 'Baú só seu'; d = @(
            'O templo do deserto virou um &elabirinto com armadilhas&r e uma câmara do tesouro no fim.'
            ''
            '&cOlhe onde pisa.&r'
        ); conquista = 'betterdeserttemples:temple_clear' }
        @{ t = 'Templo da selva'; depois = 'Baú só seu'; d = @(
            'O templo da selva ficou maior, com quebra-cabeças.'
        ); estrutura = 'betterjungletemples:jungle_temple' }
        @{ t = 'Cabana da bruxa'; depois = 'Baú só seu'; opcional = $true; d = @(
            'Cada tipo de pântano tem a sua cabana de bruxa.'
        ); estrutura = 'betterwitchhuts:witch_hut' }
        @{ t = 'Taverna'; depois = 'Baú só seu'; d = @(
            'O &eDungeons and Taverns&r espalha &etavernas&r pelo mundo. Os aldeões de lá vendem &emapas de tesouro&r.'
        ); conquista = 'nova_structures:adventure/find_tavern' }
        @{ t = 'Artefato'; depois = 'Baú só seu'; marco = $true; d = @(
            'Os &eArtifacts&r são itens mágicos achados em baús de estruturas: &enuvem na garrafa&r (pulo duplo), &etênis de corrida&r, &eamuleto de fogo&r e muito mais.'
            ''
            'Eles vão nos espaços de acessório do inventário.'
        ); item = 'artifacts:cloud_in_a_bottle' }
        @{ t = 'Baú que morde'; depois = 'Artefato'; opcional = $true; d = @(
            'Às vezes um baú é um &emímico&r. Mate um: ele deixa artefatos.'
        ); conquista = 'artifacts:chest_slayer' }
        @{ t = 'Barril do tesouro'; depois = 'Baú só seu'; opcional = $true; d = @('O Lootr também vale para &ebarris&r. Abra um barril de estrutura.'); conquista = 'lootr:1barrel' }
        @{ t = 'Tênis de corrida'; depois = 'Artefato'; opcional = $true; d = @('O &etênis de corrida&r deixa você mais rápido.'); item = 'artifacts:running_shoes' }
        @{ t = 'Pingente de fogo'; depois = 'Artefato'; opcional = $true; d = @('O &ependente de chama&r põe fogo em quem bate em você.'); item = 'artifacts:flame_pendant' }
        @{ t = 'Garras de cavar'; depois = 'Artefato'; opcional = $true; d = @('As &egarras de cavar&r deixam você quebrar blocos mais rápido.'); item = 'artifacts:digging_claws' }
    ) }
    @{ t = 'Grandes estruturas'; g = 'Aventura'; icone = 'minecraft:netherite_sword'; sub = 'When Dungeons Arise: castelos, navios e torres gigantes'; m = @(
        @{ t = 'Estruturas gigantes'; marco = $true; d = @(
            'O &eWhen Dungeons Arise&r espalha construções enormes, cheias de inimigos e baús.'
            ''
            'Vá com &earmadura de ferro ou melhor&r, comida e amigos. A bússola de estruturas acha cada uma.'
        ) }
        @{ t = 'Moinho dos illagers'; depois = 'Estruturas gigantes'; d = @(
            'Um &emoinho dos illagers&r, guardado por saqueadores.'
        ); estrutura = 'dungeons_arise:illager_windmill' }
        @{ t = 'Forte illager'; depois = 'Moinho dos illagers'; d = @(
            'Um &eforte&r inteiro de illagers.'
        ); estrutura = 'dungeons_arise:illager_fort' }
        @{ t = 'Galé illager'; depois = 'Forte illager'; opcional = $true; d = @(
            'Os illagers também navegam: ache uma &egalé&r no mar.'
        ); estrutura = 'dungeons_arise:illager_galley' }
        @{ t = 'Vila dos bandidos'; depois = 'Estruturas gigantes'; d = @(
            'Uma &evila de bandidos&r no deserto.'
        ); estrutura = 'dungeons_arise:bandit_village' }
        @{ t = 'Palácio Shiraz'; depois = 'Vila dos bandidos'; d = @(
            'Um &epalácio&r enorme no deserto.'
        ); estrutura = 'dungeons_arise:shiraz_palace' }
        @{ t = 'Coliseu'; depois = 'Estruturas gigantes'; d = @(
            'Uma &earena&r gigante, cheia de inimigos.'
        ); estrutura = 'dungeons_arise:coliseum' }
        @{ t = 'Templo infestado'; depois = 'Coliseu'; d = @(
            'Um templo tomado por &etraças&r.'
        ); estrutura = 'dungeons_arise:infested_temple' }
        @{ t = 'Navio pirata fantasma'; depois = 'Estruturas gigantes'; d = @(
            'Um &enavio pirata morto-vivo&r no mar.'
        ); estrutura = 'dungeons_arise:undead_pirate_ship' }
        @{ t = 'Farol'; depois = 'Navio pirata fantasma'; opcional = $true; d = @(
            'Um &efarol&r na beira do mar.'
        ); estrutura = 'dungeons_arise:lighthouse' }
        @{ t = 'Dirigível'; depois = 'Estruturas gigantes'; d = @(
            'Um &edirigível&r voando alto no céu.'
        ); estrutura = 'dungeons_arise:small_blimp' }
        @{ t = 'Conquistador celeste'; depois = 'Dirigível'; d = @(
            'O &eHeavenly Conqueror&r é um navio voador gigante.'
        ); estrutura = 'dungeons_arise:heavenly_conqueror' }
        @{ t = 'Minas profundas'; depois = 'Estruturas gigantes'; d = @(
            'Um &ecomplexo de mineração&r abandonado.'
        ); estrutura = 'dungeons_arise:mining_system' }
        @{ t = 'Vila dos cogumelos'; depois = 'Estruturas gigantes'; opcional = $true; d = @(
            'Uma &evila de cogumelos&r gigantes.'
        ); estrutura = 'dungeons_arise:mushroom_village' }
        @{ t = 'Monastério'; depois = 'Estruturas gigantes'; opcional = $true; d = @(
            'Um &emonastério&r nas montanhas.'
        ); estrutura = 'dungeons_arise:monastery' }
        @{ t = 'Torres espinhosas'; depois = 'Templo infestado'; d = @(
            'As &eThornborn Towers&r ficam no mar, cheias de espinhos.'
        ); estrutura = 'dungeons_arise:thornborn_towers' }
        @{ t = 'Asilo da praga'; depois = 'Templo infestado'; marco = $true; sub = 'O lugar mais assustador do pack'; d = @(
            'O &eAsilo da Praga&r é a estrutura mais perigosa. Vá bem preparado.'
        ); estrutura = 'dungeons_arise:plague_asylum' }
    ) }
    @{ t = 'Pelo mundo'; g = 'Aventura'; icone = 'minecraft:filled_map'; sub = 'Vilas, ruínas, torres e acampamentos'; m = @(
        @{ t = 'Viajante'; marco = $true; d = @(
            'Vários mods espalham &eestruturas pequenas&r pelo mundo: ruínas, torres, acampamentos, pontes e vilas novas.'
            ''
            'Quase todas têm baú. Vale parar para olhar.'
        ) }
        @{ t = 'Vila nova'; depois = 'Viajante'; d = @(
            'O &eTowns and Towers&r traz vilas de estilos diferentes. Ache uma &evila sueca&r.'
        ); estrutura = 'towns_and_towers:exclusives/village_swedish' }
        @{ t = 'Vila mediterrânea'; depois = 'Vila nova'; opcional = $true; d = @(
            'Outra vila do Towns and Towers, com casas brancas.'
        ); estrutura = 'towns_and_towers:exclusives/village_mediterranean' }
        @{ t = 'Vila dos sapos'; depois = 'Viajante'; opcional = $true; d = @(
            'O &eRibbits&r tem vilas de sapos no pântano. Eles negociam.'
        ); estrutura = 'ribbits:ribbit_village' }
        @{ t = 'Torre do mago'; depois = 'Viajante'; d = @(
            'O &eStructory Towers&r espalha torres por bioma. Ache a &etorre do mago&r.'
        ); estrutura = 'structory_towers:wizard_tower' }
        @{ t = 'Mansão velha'; depois = 'Viajante'; d = @(
            'O &eStructory&r tem ruínas com história. Ache a &emansão velha&r.'
        ); estrutura = 'structory:old_manor' }
        @{ t = 'Cemitério'; depois = 'Mansão velha'; opcional = $true; d = @(
            'Um &ecemitério&r abandonado do Structory.'
        ); estrutura = 'structory:graveyard' }
        @{ t = 'Acampamento'; depois = 'Viajante'; d = @(
            'O &eExplorify&r tem acampamentos, mausoléus e torres de vigia. Ache um &eacampamento&r.'
        ); estrutura = 'explorify:campsite' }
        @{ t = 'Mausoléu'; depois = 'Acampamento'; opcional = $true; d = @(
            'Um &emausoléu&r do Explorify.'
        ); estrutura = 'explorify:mausoleum' }
        @{ t = 'Mansão illager'; depois = 'Viajante'; d = @(
            'O &eDungeons and Taverns&r tem uma &emansão illager&r nova.'
        ); conquista = 'nova_structures:adventure/find_illager_manor' }
        @{ t = 'Vila do pântano'; depois = 'Viajante'; opcional = $true; d = @(
            'Uma &evila no pântano&r do Dungeons and Taverns.'
        ); conquista = 'nova_structures:adventure/find_swamp_village' }
        @{ t = 'Ruínas de cristal'; depois = 'Viajante'; opcional = $true; d = @(
            'O &eGalosphere&r tem ruínas esquecidas nas cavernas de cristal.'
        ); conquista = 'galosphere:adventure/find_forgotten_ruins' }
        @{ t = 'Cidade antiga'; depois = 'Viajante'; marco = $true; d = @(
            'No subsolo escuro ficam as &ecidades antigas&r. Ande agachado: barulho chama o &eWarden&r.'
        ); estrutura = 'minecraft:ancient_city' }
        @{ t = 'Câmaras de desafio'; depois = 'Viajante'; d = @(
            'Salas com &egeradores de desafio&r. Vença as ondas para ganhar chaves e abrir os cofres.'
        ); estrutura = 'minecraft:trial_chambers' }
        @{ t = 'Monumento do oceano'; depois = 'Viajante'; d = @(
            'O monumento do oceano tem mais salas (YUNG''s). Leve poção de respirar na água.'
        ); estrutura = 'betteroceanmonuments:ocean_monument' }
        @{ t = 'Cem estruturas'; depois = 'Viajante'; mod = @('moogs-voyager-structures'); opcional = $true; sub = 'Moog''s Voyager Structures'; d = @(
            'O &eMoog''s Voyager Structures&r espalha mais de 130 estruturas pequenas no estilo do jogo. Ache três diferentes.'
        ) }
    ) }
    @{ t = 'Nether e End'; g = 'Aventura'; icone = 'minecraft:end_crystal'; sub = 'Fortalezas, castelos e a luta com o dragão'; m = @(
        @{ t = 'Fortaleza do Nether'; marco = $true; d = @(
            'A fortaleza do Nether ficou maior e mais bonita (YUNG''s). Lá nascem os &eblazes&r e os &eesqueletos wither&r.'
            ''
            'Os blazes deixam a &evara de blaze&r, que faz os olhos de ender.'
        ); estrutura = 'betterfortresses:fortress' }
        @{ t = 'Vara de blaze'; depois = 'Fortaleza do Nether'; d = @(
            'Mate blazes para pegar &evaras de blaze&r.'
        ); item = 'minecraft:blaze_rod'; q = 6 }
        @{ t = 'Castelo proibido'; depois = 'Fortaleza do Nether'; d = @(
            'O &eIncendium&r tem estruturas grandes no Nether. O &ecastelo proibido&r é a maior.'
        ); estrutura = 'incendium:forbidden_castle' }
        @{ t = 'Vila piglin'; depois = 'Fortaleza do Nether'; opcional = $true; d = @(
            'Uma &evila de piglins&r do Incendium. Use algo de ouro para eles não atacarem.'
        ); estrutura = 'incendium:piglin_village' }
        @{ t = 'Fortaleza dos piglins'; depois = 'Fortaleza do Nether'; opcional = $true; d = @(
            'O &eDungeons and Taverns&r tem um &edonjon&r dos piglins.'
        ); conquista = 'nova_structures:nether/find_donjon' }
        @{ t = 'Seguir o olho'; depois = 'Vara de blaze'; d = @(
            'Faça um &eolho de ender&r e jogue para cima: ele voa na direção da fortaleza do End.'
        ); conquista = 'minecraft:story/follow_ender_eye' }
        @{ t = 'Fortaleza do End'; depois = 'Seguir o olho'; d = @(
            'A fortaleza ficou &emaior e mais perigosa&r (YUNG''s), com bibliotecas e salas novas. O portal fica no fundo.'
        ); estrutura = 'betterstrongholds:stronghold' }
        @{ t = 'Dragão do Ender'; depois = 'Fortaleza do End'; marco = $true; sub = 'Ilha do dragão reformulada'; d = @(
            'A ilha do dragão ficou mais bonita (YUNG''s Better End Island). Destrua os &ecristais&r nas torres antes de bater no dragão.'
            ''
            'Leve arco, muitos blocos e um &ebalde de água&r.'
        ); mata = 'minecraft:ender_dragon'; p = 'minecraft:diamond'; n = 8 }
        @{ t = 'Cidade do End'; depois = 'Dragão do Ender'; d = @(
            'Depois do dragão, o portal pequeno leva às &eilhas de fora&r. Lá ficam as &ecidades do End&r, com baús e o navio.'
        ); estrutura = 'minecraft:end_city' }
        @{ t = 'Elytra'; depois = 'Cidade do End'; marco = $true; d = @(
            'O navio da cidade do End guarda as &eelytra&r: asas para planar. Com foguetes, você voa.'
        ); item = 'minecraft:elytra' }
        @{ t = 'Castelo do End'; depois = 'Dragão do Ender'; opcional = $true; d = @(
            'O &eDungeons and Taverns&r tem um &ecastelo&r nas ilhas do End.'
        ); conquista = 'nova_structures:end/find_end_castle' }
        @{ t = 'Navio gigante do End'; depois = 'Dragão do Ender'; opcional = $true; d = @(
            'O &eMES&r espalha estruturas pelo End. Ache um &enavio gigante&r.'
        ); estrutura = 'mes:mega_ship' }
        @{ t = 'Esqueleto de dragão'; depois = 'Dragão do Ender'; opcional = $true; d = @(
            'O &eNullscape&r deixa o End mais estranho. Ache um &eesqueleto de dragão&r gigante.'
        ); estrutura = 'nullscape:dragon_skeleton' }
        @{ t = 'Ilha do dragão nova'; depois = 'Fortaleza do End'; mod = @('yungs-better-end-island'); opcional = $true; sub = 'YUNG''s Better End Island'; d = @(
            'Chegando no End, olhe em volta: a ilha tem torres novas e um portal de volta mais bonito.'
        ) }
        @{ t = 'Castelo de pedra-negra'; depois = 'Fortaleza do Nether'; sub = 'Formations Nether'; mod = @('formations-nether'); d = @(
            'O Nether tem construções novas: castelos, templos e acampamentos.'
            ''
            'Ache um &ecastelo de pedra-negra&r.'
        ); estrutura = 'formationsnether:blackstone_castle' }
        @{ t = 'Nether mais cheio'; depois = 'Fortaleza do Nether'; mod = @('mns-moogs-nether-structures', 'repurposed-structures-forge'); d = @(
            'Além do castelo, o Nether ganhou &epontes, ruínas, cidades e fortalezas&r novas.'
            ''
            'Explore e ache pelo menos uma construção que você nunca viu.'
        ) }
    ) }
    @{ t = 'Caçador de chefes'; g = 'Aventura'; icone = 'minecraft:wither_skeleton_skull'; sub = 'Os monstros mais fortes do pack'; m = @(
        @{ t = 'Armado até os dentes'; marco = $true; d = @(
            'Chefes batem forte. Antes de ir: &earmadura de diamante&r ou melhor, comida boa, poções e um &etotem&r se tiver.'
            ''
            'Os chefes do Aether, da Twilight e do Undergarden estão nos capítulos de &eDimensões&r.'
        ) }
        @{ t = 'Guardião ancião'; depois = 'Armado até os dentes'; d = @(
            'Mora no &emonumento do oceano&r. Ele deixa você com &efadiga de mineração&r: mate os três para tirar.'
        ); mata = 'minecraft:elder_guardian'; p = 'minecraft:sponge'; n = 4 }
        @{ t = 'Wither'; depois = 'Armado até os dentes'; marco = $true; d = @(
            'Três &ecrânios de esqueleto wither&r em cima de &eareia das almas&r em forma de T. Faça &elonge de casa&r: ele explode tudo.'
        ); mata = 'minecraft:wither'; p = 'minecraft:diamond'; n = 8 }
        @{ t = 'Warden'; depois = 'Armado até os dentes'; d = @(
            'Mora nas &ecidades antigas&r. Ele é cego e acha você pelo barulho. Melhor fugir do que lutar.'
        ); mata = 'minecraft:warden'; p = 'minecraft:diamond'; n = 8; opcional = $true }
        @{ t = 'Cavaleiro de ferro'; depois = 'Armado até os dentes'; sub = 'Mowzie''s Mobs'; d = @(
            'O &eFerrous Wroughtnaut&r guarda uma câmara no subsolo. Desvie do machado e acerte as &ecostas&r depois que ele errar o golpe.'
        ); mata = 'mowziesmobs:ferrous_wroughtnaut' }
        @{ t = 'Frostmaw'; depois = 'Armado até os dentes'; sub = 'Mowzie''s Mobs'; d = @(
            'Um gigante de gelo que &edorme&r nos biomas de neve.'
        ); mata = 'mowziesmobs:frostmaw' }
        @{ t = 'Umvuthi'; depois = 'Armado até os dentes'; sub = 'Mowzie''s Mobs'; d = @(
            'O pássaro do sol que lidera o povo da &esavana&r.'
        ); mata = 'mowziesmobs:umvuthi' }
        @{ t = 'Escultor'; depois = 'Armado até os dentes'; sub = 'Mowzie''s Mobs'; opcional = $true; d = @(
            'O &eEscultor&r espera no topo de um monastério nas montanhas.'
        ); mata = 'mowziesmobs:sculptor' }
        @{ t = 'Capitã Cornélia'; depois = 'Armado até os dentes'; sub = 'Aquamirae'; d = @(
            'O fantasma da capitã mora nos &enavios piratas&r do oceano gelado.'
        ); mata = 'aquamirae:captain_cornelia' }
        @{ t = 'Maw'; depois = 'Capitã Cornélia'; sub = 'Aquamirae'; opcional = $true; d = @(
            'Um monstro das &eáguas geladas&r.'
        ); mata = 'aquamirae:maw' }
        @{ t = 'Chefes das estruturas'; depois = 'Armado até os dentes'; sub = 'Dungeons and Taverns'; d = @(
            'Várias estruturas do Dungeons and Taverns têm um &eminichefe&r. Vença todos.'
        ); conquista = 'nova_structures:adventure/kill_all_minibosses' }
    ) }
    @{ t = 'Volta ao mundo'; g = 'Aventura'; icone = 'minecraft:compass'; sub = 'Biomas novos do Terralith, Biomes O'' Plenty e mais'; m = @(
        @{ t = 'Mundo novo'; marco = $true; d = @(
            'O &eTerralith&r, o &eBiomes O'' Plenty&r e o &eTectonic&r mudaram o mundo: montanhas altas, vales, ilhas no céu e cavernas novas.'
            ''
            'Use a &ebússola de biomas&r para achar cada um.'
        ) }
        @{ t = 'Cerejeiras'; depois = 'Mundo novo'; d = @('Um vale de &ecerejeiras&r rosa.'); bioma = 'terralith:sakura_valley' }
        @{ t = 'Cânion vermelho'; depois = 'Mundo novo'; d = @('O cânion de &epedra vermelha&r.'); bioma = 'terralith:bryce_canyon' }
        @{ t = 'Vulcão'; depois = 'Mundo novo'; d = @('A cratera de um &evulcão&r.'); bioma = 'terralith:volcanic_crater' }
        @{ t = 'Ilhas no céu'; depois = 'Mundo novo'; marco = $true; d = @('Ilhas que &eflutuam&r acima das nuvens.'); bioma = 'terralith:skylands_summer' }
        @{ t = 'Penhascos brancos'; depois = 'Mundo novo'; opcional = $true; d = @('Penhascos de pedra branca no mar.'); bioma = 'terralith:white_cliffs' }
        @{ t = 'Oásis'; depois = 'Mundo novo'; opcional = $true; d = @('Um oásis no meio do deserto.'); bioma = 'terralith:desert_oasis' }
        @{ t = 'Floresta de sequoias'; depois = 'Mundo novo'; d = @('Árvores gigantes do &eBiomes O'' Plenty&r.'); bioma = 'biomesoplenty:redwood_forest' }
        @{ t = 'Bosque místico'; depois = 'Mundo novo'; d = @('Um bosque mágico e colorido do Biomes O'' Plenty.'); bioma = 'biomesoplenty:mystic_grove' }
        @{ t = 'Campo de lavanda'; depois = 'Mundo novo'; opcional = $true; d = @('Tudo roxo de lavanda.'); bioma = 'biomesoplenty:lavender_field' }
        @{ t = 'Fontes termais'; depois = 'Mundo novo'; opcional = $true; d = @('Fontes de água quente nas montanhas.'); bioma = 'biomesoplenty:hot_springs' }
        @{ t = 'Selva subterrânea'; depois = 'Mundo novo'; sub = 'Cavernas'; d = @('Uma &eselva inteira&r dentro de uma caverna.'); bioma = 'terralith:cave/underground_jungle' }
        @{ t = 'Cânion de cristal'; depois = 'Selva subterrânea'; sub = 'Galosphere'; d = @(
            'O &eGalosphere&r tem cavernas de cristal. Lá tem &eallurite&r e &elumiere&r, cristais para itens de exploração.'
        ); bioma = 'galosphere:crystal_canyons' }
        @{ t = 'Cristal de allurite'; depois = 'Cânion de cristal'; opcional = $true; d = @('Pegue um fragmento de &eallurite&r.'); item = 'galosphere:allurite_shard' }
        @{ t = 'Cavernas de gelo'; depois = 'Selva subterrânea'; sub = 'YUNG''s Cave Biomes'; d = @('Cavernas congeladas com gelo encantado.'); bioma = 'yungscavebiomes:frosted_caves' }
        @{ t = 'Cavernas perdidas'; depois = 'Selva subterrânea'; sub = 'YUNG''s Cave Biomes'; d = @('Um deserto embaixo da terra, com tempestades de areia.'); bioma = 'yungscavebiomes:lost_caves' }
        @{ t = 'Floresta invertida'; depois = 'Mundo novo'; sub = 'Nether'; d = @('No Nether, o &eIncendium&r tem uma floresta de cabeça para baixo.'); bioma = 'incendium:inverted_forest' }
        @{ t = 'Vale do choro'; depois = 'Floresta invertida'; opcional = $true; d = @('Outro bioma do Nether do Incendium.'); bioma = 'incendium:weeping_valley' }
        @{ t = 'Vale da origem'; depois = 'Mundo novo'; opcional = $true; d = @('Um bioma com a grama verde-viva das versões antigas.'); bioma = 'biomesoplenty:origin_valley' }
        @{ t = 'Vulcão do Biomes'; depois = 'Mundo novo'; opcional = $true; d = @('Um &evulcão&r do Biomes O'' Plenty, com lava escorrendo.'); bioma = 'biomesoplenty:volcano' }
        @{ t = 'Sequoia'; depois = 'Floresta de sequoias'; d = @('Pegue um &etronco de sequoia&r, madeira nova para construir.'); item = 'biomesoplenty:redwood_log'; q = 16 }
        @{ t = 'Quartzo rosa'; depois = 'Mundo novo'; opcional = $true; d = @('O &equartzo rosa&r aparece em cristais no subsolo e faz blocos de decoração.'); item = 'biomesoplenty:rose_quartz_chunk' }
        @{ t = 'Cavernas de sal rosa'; depois = 'Cânion de cristal'; d = @('Cavernas de &esal rosa&r do Galosphere.'); bioma = 'galosphere:pink_salt_caves' }
        @{ t = 'Paládio'; depois = 'Cânion de cristal'; d = @('O &epaládio&r é o metal do Galosphere.'); item = 'galosphere:palladium_ingot' }
        @{ t = 'Capacete de sterling'; depois = 'Paládio'; d = @('O &ecapacete de sterling&r protege de explosões.'); item = 'galosphere:sterling_helmet' }
        @{ t = 'Sinalizador brilhante'; depois = 'Cânion de cristal'; opcional = $true; d = @('O &esinalizador brilhante&r ilumina cavernas quando jogado.'); item = 'galosphere:glow_flare' }
        @{ t = 'Arenito antigo'; depois = 'Cavernas perdidas'; d = @('O &earenito antigo&r das cavernas perdidas é bom para construir.'); item = 'yungscavebiomes:ancient_sandstone'; q = 16 }
        @{ t = 'Lírio de gelo'; depois = 'Cavernas de gelo'; opcional = $true; d = @('O &elírio de gelo&r nasce nas cavernas congeladas.'); item = 'yungscavebiomes:frost_lily' }
        @{ t = 'Pêssego espinhoso'; depois = 'Cavernas perdidas'; opcional = $true; d = @('O &epêssego espinhoso&r é o fruto do cacto das cavernas perdidas.'); item = 'yungscavebiomes:prickly_peach' }
        @{ t = 'Calendário'; depois = 'Mundo novo'; sub = 'Serene Seasons'; d = @(
            'O mundo tem &eestações do ano&r. O &ecalendário&r mostra a estação e quantos dias faltam para a próxima.'
        ); item = 'sereneseasons:calendar' }
    ) }
    @{ t = 'Colecionador'; g = 'Aventura'; icone = 'minecraft:diamond'; sub = 'Os itens mais raros do jogo'; m = @(
        @{ t = 'Montinho de diamante'; marco = $true; d = @(
            'Junte &e64 diamantes&r. Segure a tecla &eao lado do 1&r para minerar o veio inteiro (FTB Ultimine).'
        ); item = 'minecraft:diamond'; q = 64; p = 'minecraft:diamond_block'; n = 1 }
        @{ t = 'Netherite'; depois = 'Montinho de diamante'; d = @(
            'Os &erestos antigos&r ficam no fundo do Nether. Derreta, junte com ouro e vire &elingote de netherite&r.'
        ); item = 'minecraft:netherite_ingot' }
        @{ t = 'Totem'; depois = 'Montinho de diamante'; d = @(
            'O &etotem da imortalidade&r salva da morte uma vez. Vem dos &eevocadores&r das mansões.'
        ); item = 'minecraft:totem_of_undying' }
        @{ t = 'Tridente'; depois = 'Montinho de diamante'; opcional = $true; d = @(
            'Os &eafogados&r às vezes deixam cair um tridente.'
        ); item = 'minecraft:trident' }
        @{ t = 'Cabeça de dragão'; depois = 'Montinho de diamante'; opcional = $true; d = @(
            'Fica na proa dos navios das cidades do End.'
        ); item = 'minecraft:dragon_head' }
        @{ t = 'Estrela do Nether'; depois = 'Montinho de diamante'; d = @(
            'O prêmio do &eWither&r.'
        ); item = 'minecraft:nether_star' }
        @{ t = 'Sinalizador'; depois = 'Estrela do Nether'; marco = $true; d = @(
            'Um &esinalizador&r em cima de uma pirâmide de blocos de ferro, ouro ou diamante dá efeitos bons para quem está perto.'
        ); item = 'minecraft:beacon' }
        @{ t = 'Catálogo de itens'; mod = @('completionists-index'); depois = 'Montinho de diamante'; sub = 'Completionist''s Index'; d = @(
            'O &ecatálogo&r mostra todos os itens do jogo e dos mods, separados por mod, com uma barra de quanto você já pegou.'
            'Abra pelo &ebotão no inventário&r ou no &emenu de pausa&r. Tem busca.'
            ''
            '&7Clique em Concluir quando abrir o catálogo.'
        ) }
    ) }
)

# Confere os ids nos jars do pack (tools/jars, baixados pelo montar-pack): item que nao existe deixaria a missao
# impossivel. Ids do Minecraft (minecraft:) ficam de fora. Sem tools/jars, avisa e segue.
$jarsDir = Join-Path $root 'tools/jars'
if (Test-Path $jarsDir) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $existe = New-Object 'Collections.Generic.HashSet[string]'
    # Item vale pelo nome item.<mod>.<id> ou block.<mod>.<id> no idioma do mod e pelo modelo do item (so o nome nao basta: nether_atlas do Map Atlases; modelo interno, como
    # refurbished_furniture:fridge, nao e item). Mod sem idioma: vale o modelo.
    $nomes = New-Object 'Collections.Generic.HashSet[string]'; $comNome = New-Object 'Collections.Generic.HashSet[string]'
    $usados = New-Object 'Collections.Generic.HashSet[string]'
    $compDe = @{}; $semComp = New-Object 'Collections.Generic.HashSet[string]'
    # Itens reais que nenhum arquivo de dados cita (balde com bicho), conferidos no jogo.
    $semDados = @('crittersandcompanions:koi_fish_bucket', 'crittersandcompanions:sea_bunny_bucket', 'easy_villagers:villager')
    foreach ($j in Get-ChildItem $jarsDir -Filter *.jar) {
        try { $z = [IO.Compression.ZipFile]::OpenRead($j.FullName) } catch { continue }
        foreach ($e in $z.Entries) {
            if ($e.FullName -match '^assets/([a-z0-9_.-]+)/models/item/([a-z0-9_/.-]+)\.json$') { [void]$existe.Add("$($matches[1]):$($matches[2])") }
            elseif ($e.FullName -match '^data/([a-z0-9_.-]+)/(dimension|worldgen/structure|worldgen/biome|advancement)/([a-z0-9_/.-]+)\.json$') { [void]$existe.Add("$($matches[1]):$($matches[3])") }
            # Item desligado no mod (yungscavebiomes:marble, hats:hat_launcher) tem nome e modelo, mas nenhum arquivo de
            # dados (receita, loot, tag) cita ele. Guarda todo id citado em data/ para conferir isso.
            if ($e.FullName -match '^data/.+\.json$') {
                $r = New-Object IO.StreamReader $e.Open(); $txt = $r.ReadToEnd(); $r.Dispose()
                foreach ($k in [regex]::Matches($txt, '"([a-z0-9_.-]+:[a-z0-9_/.-]+)"')) { [void]$usados.Add($k.Groups[1].Value) }
                # Item que so sai de receita com componente (bau do Sophisticated Storage com madeira): sem o componente
                # o JEI nao acha a receita ao clicar na missao. Guarda o menor componente (ordem igual em todo sistema).
                if ($e.FullName -match '^data/[^/]+/recipes?/' -and $txt.Contains('"result"')) {
                    try { $res = ($txt | ConvertFrom-Json).result } catch { $res = $null }
                    if ($res -is [psobject] -and ($res.id -or $res.item)) {
                        $rid = if ($res.id) { $res.id } else { $res.item }
                        if ($res.components) {
                            # Receita generic_* (a de carvalho) ganha das outras madeiras.
                            $cj = $(if ($e.Name -like 'generic_*') { '0' } else { '1' }) + ($res.components | ConvertTo-Json -Compress -Depth 10)
                            if (-not $compDe.ContainsKey($rid) -or [string]::CompareOrdinal($cj, $compDe[$rid]) -lt 0) { $compDe[$rid] = $cj }
                        }
                        else { [void]$semComp.Add($rid) }
                    }
                }
            }
            elseif ($e.FullName -match '^assets/([a-z0-9_.-]+)/lang/en_us\.json$') {
                # Bichos: o id vem das chaves entity.<mod>.<nome> do arquivo de idioma.
                [void]$comNome.Add($matches[1])
                $r = New-Object IO.StreamReader $e.Open(); $txt = $r.ReadToEnd(); $r.Dispose()
                foreach ($k in [regex]::Matches($txt, '"entity\.([a-z0-9_]+)\.([a-z0-9_]+)"')) { [void]$existe.Add("$($k.Groups[1].Value):$($k.Groups[2].Value)") }
                foreach ($k in [regex]::Matches($txt, '"(?:item|block)\.([a-z0-9_]+)\.([a-z0-9_/]+)"')) { [void]$nomes.Add("$($k.Groups[1].Value):$($k.Groups[2].Value)") }
            }
        }
        $z.Dispose()
    }
    $faltam = @(foreach ($c in $capitulos) {
        foreach ($id in @($c.icone) + @($c.m | ForEach-Object { $_['item']; $_['p'] })) {
            if ($id -and $id -notlike 'minecraft:*' -and -not $(if ($comNome.Contains($id.Split(':')[0])) { $nomes.Contains($id) -and $existe.Contains($id) } else { $existe.Contains($id) })) { "$($c.t): $id" } }
        foreach ($id in @($c.m | ForEach-Object { $_['dim']; $_['mata']; $_['estrutura']; $_['bioma']; $_['conquista']; $_['olhaBicho'] })) {
            if ($id -and $id -notlike 'minecraft:*' -and -not $existe.Contains($id)) { "$($c.t): $id" } } })
    $faltam += @(foreach ($c in $capitulos) {
        foreach ($id in @($c.icone) + @($c.m | ForEach-Object { $_['item']; $_['p'] })) {
            if ($id -and $id -notlike 'minecraft:*' -and -not $usados.Contains($id) -and $semDados -notcontains $id) { "$($c.t): $id (nenhuma receita, loot ou tag cita: item desligado no mod?)" } } })
    if ($faltam) { throw "Ids que nao existem no pack:`n$($faltam -join "`n")" }
}
else { Write-Warning 'Sem tools/jars (rode o montar-pack): ids nao conferidos.' }

# Id fixo pelo nome (16 hex), para o progresso dos jogadores nao se perder quando o livro for gerado de novo.
# O nome entra sem acento: acentuar um titulo antigo nao muda o id.
$md5 = [Security.Cryptography.MD5]::Create()
function Sem($s) { -join ($s.Normalize([Text.NormalizationForm]::FormD).ToCharArray() | Where-Object { [Globalization.CharUnicodeInfo]::GetUnicodeCategory($_) -ne 'NonSpacingMark' }) }
# Primeiro byte abaixo de 0x80: id que comeca com 8 a F vira numero negativo e o jogo nao acha o texto dele no lang.
function Id($s) { $h = $md5.ComputeHash([Text.Encoding]::UTF8.GetBytes((Sem $s)))[0..7]; $h[0] = $h[0] -band 0x7F; -join ($h | ForEach-Object { $_.ToString('X2') }) }
function Txt($s) { '"' + $s.Replace('\', '\\').Replace('"', '\"') + '"' }

$utf8 = New-Object Text.UTF8Encoding $false
if (Test-Path $destino) { Remove-Item -Recurse -Force $destino }
New-Item -ItemType Directory -Force (Join-Path $destino 'chapters'), (Join-Path $destino 'lang') | Out-Null
[IO.File]::WriteAllText((Join-Path $destino 'data.snbt'), "{`n`tdefault_quest_shape: `"circle`"`n`tdefault_reward_team: false`n`tdisable_gui: false`n`tgrid_scale: 0.5d`n`tpause_game: false`n`tprogression_mode: `"flexible`"`n`tversion: 13`n}`n", $utf8)
$lang = @()
# Grupos: titulos na lateral do livro que juntam os capitulos.
$gids = @{}
$gs = foreach ($g in $grupos) { $gids[$g.t] = Id "grupo/$($g.t)"; $lang += "`tchapter_group.$($gids[$g.t]).title: $(Txt $g.t)"; "`t`t{ icon: { id: `"$($g.icone)`" }, id: `"$($gids[$g.t])`" }" }
[IO.File]::WriteAllText((Join-Path $destino 'chapter_groups.snbt'), "{`n`tchapter_groups: [`n$($gs -join "`n")`n`t]`n}`n", $utf8)
# Conferencia dos textos: titulo e descricao em toda missao, sem titulo repetido no capitulo (o id sai do titulo).
$erros = @()
foreach ($c in $capitulos) {
    if (-not $c.t -or -not $c.icone) { $erros += "Capitulo sem titulo ou icone: $($c.t)" }
    $vistos = @{}
    foreach ($m in $c.m) {
        if (-not "$($m.t)".Trim()) { $erros += "$($c.t): missao sem titulo" }
        if (-not $m['link'] -and -not (@($m.d) -join '').Trim()) { $erros += "$($c.t): '$($m.t)' sem descricao" }
        if ($vistos[$m.t]) { $erros += "$($c.t): titulo repetido '$($m.t)'" }
        # & so como codigo de cor (&e, &r, &l...). Qualquer outro & (Friends&Foes, "A & B") da "invalid formatting" no jogo.
        foreach ($txt in @($c.t, $c['sub'], $m.t, $m['sub']) + @($m.d)) { if ("$txt" -cmatch '&(?![0-9a-fk-or])') { $erros += "$($c.t): '$($m.t)' tem & que nao e codigo de cor: $txt" } }
        $vistos[$m.t] = $true
    }
}
# Ligacao entre capitulos: 'Capitulo > Missao' em depois (dependencia de outro capitulo, sem linha no desenho)
# ou em link (no que mostra a missao do outro capitulo e abre ela ao clicar; sempre folha).
$todas = @{}; foreach ($c in $capitulos) { foreach ($m in $c.m) { if (-not $m['link']) { $todas["$($c.t) > $($m.t)"] = Id "missao/$($c.t)/$($m.t)" } } }
foreach ($c in $capitulos) { if (-not $eraDe.ContainsKey($c.t)) { throw "Capitulo $($c.t) sem era em `$eraDe" } }
foreach ($k in $eraDe.Keys) { if (-not ($capitulos | Where-Object { $_.t -eq $k })) { throw "`$eraDe tem '$k', que nao e capitulo" } }
$ordem = 0
foreach ($c in $capitulos) {
    $cid = Id "capitulo/$($c.t)"; $nome = ((Sem $c.t).ToLower() -replace '[^a-z0-9]+', '_').Trim('_')
    if ($c['g'] -and -not $gids[$c['g']]) { throw "Capitulo $($c.t): grupo '$($c['g'])' nao esta em `$grupos" }
    $grupo = if ($c['g']) { $gids[$c['g']] } else { '' }
    $lang += "`tchapter.$cid.title: $(Txt $c.t)"
    if ($c['sub']) { $lang += "`tchapter.$cid.chapter_subtitle: [$(Txt $c['sub'])]" }
    # Desenho em arvore: x pela profundidade (missao depois da outra vai para a direita). Cada ramo ganha uma faixa
    # propria na vertical e o pai fica no meio dos filhos, assim as linhas nao se cruzam. Com mais de um pai, o ramo
    # segue o primeiro. Soltas (sem dependencia) ficam em grade embaixo da arvore.
    $qs = @(); $antT = $null; $tit = @{}; $paisDe = @{}; $prof = @{}; $posY = @{}; $filhos = @{}; $raizes = @(); $links = New-Object Collections.Generic.HashSet[string]
    foreach ($m in $c.m) {
        $qid = Id "missao/$($c.t)/$($m.t)"
        $q = if ($m['q']) { $m['q'] } else { 1 }
        $comp = if ($m['item'] -and $compDe -and $compDe.ContainsKey($m['item']) -and -not $semComp.Contains($m['item'])) { ", components: $($compDe[$m['item']].Substring(1))" } else { '' }
        $tarefa = if ($m['item'] -and $comp) { "{ id: `"$(Id "tarefa/$qid")`", item: { count: $q$comp, id: `"$($m['item'])`" }, match_components: `"none`", type: `"item`" }" }
            elseif ($m['item']) { "{ id: `"$(Id "tarefa/$qid")`", item: { count: $q, id: `"$($m['item'])`" }, type: `"item`" }" }
            elseif ($m['mata']) { "{ entity: `"$($m['mata'])`", id: `"$(Id "tarefa/$qid")`", type: `"kill`", value: $($q)L }" }
            elseif ($m['estrutura']) { "{ id: `"$(Id "tarefa/$qid")`", structure: `"$($m['estrutura'])`", type: `"structure`" }" }
            elseif ($m['bioma']) { "{ biome: `"$($m['bioma'])`", id: `"$(Id "tarefa/$qid")`", type: `"biome`" }" }
            elseif ($m['conquista']) { "{ advancement: `"$($m['conquista'])`", criterion: `"`", id: `"$(Id "tarefa/$qid")`", type: `"advancement`" }" }
            elseif ($m['observa']) { "{ id: `"$(Id "tarefa/$qid")`", observe_type: 0, timer: 20L, to_observe: `"$($m['observa'])`", type: `"observation`" }" }
            elseif ($m['olhaBicho']) { "{ id: `"$(Id "tarefa/$qid")`", observe_type: 5, timer: 20L, to_observe: `"$($m['olhaBicho'])`", type: `"observation`" }" }
            elseif ($m['dim']) { "{ dimension: `"$($m['dim'])`", id: `"$(Id "tarefa/$qid")`", type: `"dimension`" }" }
            else { "{ id: `"$(Id "tarefa/$qid")`", type: `"checkmark`" }" }
        $era = if ($eraDe.ContainsKey($c.t)) { $eraDe[$c.t] } else { 2 }
        $xp = if ($m['xp']) { $m['xp'] } elseif ($m['marco']) { 5 * $eraXp[$era] } else { $eraXp[$era] }
        $premios = @("{ id: `"$(Id "xp/$qid")`", type: `"xp`", xp: $xp }")
        if ($m['marco'] -and -not $m['p'] -and -not $m['link']) { $premios += "{ id: `"$(Id "premio/$qid")`", table_id: $([Convert]::ToInt64((Id "tabela/era/$era"), 16))L, type: `"choice`" }" }
        if ($m['p']) { $premios += "{ id: `"$(Id "premio/$qid")`", item: { count: $(if ($m['n']) { $m['n'] } else { 1 })$(if ($m['livro']) { ', components: { "patchouli:book": "' + $m['livro'] + '" }' }), id: `"$($m['p'])`" }, type: `"item`" }" }
        $extra = "`n`t`t`trewards: [$($premios -join ', ')]"
        if ($m['marco']) { $extra += "`n`t`t`tshape: `"$(if ($m['forma']) { $m['forma'] } else { 'gear' })`"`n`t`t`tsize: 1.5d" }
        elseif ($m['forma']) { $extra += "`n`t`t`tshape: `"$($m['forma'])`"" }
        if (@($m.d).Count -gt 6) { $extra += "`n`t`t`tmin_width: 220" }
        if ($m['opcional']) { $extra += "`n`t`t`toptional: true" }
        $pais = if ($m.ContainsKey('depois')) { @(@($m['depois']) | Where-Object { $_ }) } elseif ($m['solta'] -or -not $antT) { @() } else { @($antT) }
        $pais = @($pais)  # um pai so viraria texto, e $pais[0] seria a primeira letra
        $fora = @($pais | Where-Object { $_ -like '* > *' }); $pais = @($pais | Where-Object { $_ -notlike '* > *' })
        foreach ($pai in $fora) { if (-not $todas.ContainsKey($pai)) { throw "Capitulo $($c.t), missao $($m.t): depois de '$pai', que nao existe" } }
        foreach ($pai in $pais) {
            if (-not $tit.ContainsKey($pai)) { throw "Capitulo $($c.t), missao $($m.t): depois de '$pai', que nao vem antes dela" }
            if ($links.Contains($pai)) { throw "Capitulo $($c.t), missao $($m.t): depois de '$pai', que e link (link e sempre folha)" }
        }
        $lista = (@($pais | ForEach-Object { '"' + $tit[$_] + '"' }) + @($fora | ForEach-Object { '"' + $todas[$_] + '"' })) -join ', '
        $dep = if ($pais) { "`n`t`t`tdependencies: [$lista]" } else { '' }
        if ($pais -or (-not $m['solta'] -and (-not $tit.Count -or $m.ContainsKey('depois')))) {
            $prof[$m.t] = if ($pais) { 1 + ($pais | ForEach-Object { $prof[$_] } | Measure-Object -Maximum).Maximum } else { 0 }
            if ($pais) { $filhos[$pais[0]] = @($filhos[$pais[0]]) + $m.t | Where-Object { $_ } } else { $raizes += $m.t }
            $pos = "arvore|$($m.t)"
        }
        else { $prof[$m.t] = 0; $pos = "solta|$($m.t)" }
        if ($m['link']) {
            if (-not $todas.ContainsKey($m['link'])) { throw "Capitulo $($c.t): link para '$($m['link'])', que nao existe" }
            [void]$links.Add($m.t)
            $qs += "`t`t{ id: `"$(Id "link/$qid")`", linked_quest: `"$($todas[$m['link']])`", @POS@ }@@SEP@@$pos"
            $tit[$m.t] = $qid; $antT = $m.t; $paisDe[$m.t] = $pais
            continue
        }
        $qs += "`t`t{$dep`n`t`t`tid: `"$qid`"$extra`n`t`t`ttasks: [$tarefa]`n`t`t`t@POS@`n`t`t}@@SEP@@$pos"
        $lang += "`tquest.$qid.title: $(Txt $m.t)"
        if ($m['sub']) { $lang += "`tquest.$qid.quest_subtitle: $(Txt $m['sub'])" }
        $lang += "`tquest.$qid.quest_desc: [$((@($m.d) | ForEach-Object { Txt $_ }) -join ', ')]"
        $tit[$m.t] = $qid; $antT = $m.t; $paisDe[$m.t] = $pais
    }
    $script:proxY = 0
    # Folhas (sem filhos) do mesmo pai ficam em grade de 4 colunas, sem linha (a linha ate a ultima passaria por cima
    # das outras). Raiz com muitos ramos quebra em colunas de ate ~14 de altura: a pagina cabe na tela sem arrastar.
    $posX = @{}; $grade = @{}; $script:dx = 0
    function Pos-Ramo($n) {
        $f = @($filhos[$n])
        $posX[$n] = $script:dx + $prof[$n] * 2
        if (-not $filhos[$n]) { $posY[$n] = $script:proxY; $script:proxY += 1.5; return }
        $folhas = @($f | Where-Object { -not $filhos[$_] }); $internos = @($f | Where-Object { $filhos[$_] })
        $ini = $script:proxY
        if ($folhas.Count -gt 2) {
            for ($i = 0; $i -lt $folhas.Count; $i++) {
                $posX[$folhas[$i]] = $script:dx + ($prof[$n] + 1) * 2 + ($i % 4) * 1.5
                $posY[$folhas[$i]] = $ini + [math]::Floor($i / 4) * 1.5
                $grade[$folhas[$i]] = $true
            }
            $script:proxY = $ini + [math]::Ceiling($folhas.Count / 4) * 1.5
        }
        else { foreach ($k in $folhas) { Pos-Ramo $k } }
        if ($prof[$n] -eq 0 -and $internos.Count -gt 3) {
            $topo = $script:proxY; $dx0 = $script:dx; $fim = $script:proxY
            foreach ($k in $internos) {
                if ($script:proxY - $topo -gt 14) { $script:dx += 12; $script:proxY = $topo }
                Pos-Ramo $k; $grade[$k] = $true; $script:proxY += 0.5; $fim = [math]::Max($fim, $script:proxY)
            }
            $script:dx = $dx0; $script:proxY = $fim; $posY[$n] = $ini
        }
        else {
            foreach ($k in $internos) { Pos-Ramo $k }
            $posY[$n] = ($ini + $script:proxY - 1.5) / 2
        }
    }
    # Solta com filhos vira raiz de arvore: senao os filhos ficam sem posicao (y vazio, um em cima do outro).
    # Ordem das missoes (nao a do hashtable, que muda entre o PowerShell 5.1 e o 7).
    foreach ($n in @($c.m | ForEach-Object { $_.t } | Where-Object { $filhos.ContainsKey($_) })) { if ($raizes -notcontains $n -and -not ($filhos.Values | Where-Object { $_ -contains $n })) { $raizes += $n } }
    # Muitas arvores no capitulo: passada a altura de ~16, a proxima vai para uma coluna nova a direita.
    foreach ($r in $raizes) {
        if ($script:proxY -gt 16) { $script:dx = ($posX.Values | Measure-Object -Maximum).Maximum + 3; $script:proxY = 0 }
        Pos-Ramo $r; $script:proxY += 0.5
    }
    $script:proxY = ($posY.Values | Measure-Object -Maximum).Maximum + 1.5
    $base = $script:proxY + 1
    $k = 0; $pontos = @()
    $qs = for ($i = 0; $i -lt $qs.Count; $i++) {
        $texto, $pos = $qs[$i] -split '@@SEP@@'
        if ($pos -like 'solta|*' -and $posY.ContainsKey($pos.Substring(6))) { $n = $pos.Substring(6); $pos = "$($posX[$n])d|$($posY[$n])d|$n" }
        elseif ($pos -like 'solta|*') { $pos = "$(($k % 5) * 2)d|$($base + [math]::Floor($k / 5) * 1.75)d"; $k++ }
        elseif ($pos -like 'arvore|*') { $n = $pos.Substring(7); $pos = "$($posX[$n])d|$($posY[$n])d|$n" }
        $px, $py, $n = $pos -split '\|'
        $m = $c.m[$i]
        $pontos += ,@([double]$px.TrimEnd('d'), [double]$py.TrimEnd('d'), $(if ($m['marco']) { 1.5 } else { 1 }), $m.t)
        if ($m['link']) { $texto.Replace('@POS@', "x: $px, y: $py"); continue }
        $extra = if ($n -and $grade[$n]) { "`n`t`t`thide_dependency_lines: true" } else { '' }
        $texto.Replace('@POS@', "x: $px`n`t`t`ty: $py$extra")
    }
    # Conferencia do desenho: nenhuma missao em cima de outra e nenhuma linha visivel passando por cima de missao.
    $onde = @{}; foreach ($pt in $pontos) { $onde[$pt[3]] = $pt }
    for ($a = 0; $a -lt $pontos.Count; $a++) {
        for ($b = $a + 1; $b -lt $pontos.Count; $b++) {
            $p1 = $pontos[$a]; $p2 = $pontos[$b]; $lim = ($p1[2] + $p2[2]) / 2
            if ([math]::Abs($p1[0] - $p2[0]) -lt $lim -and [math]::Abs($p1[1] - $p2[1]) -lt $lim) { $erros += "$($c.t): '$($p1[3])' em cima de '$($p2[3])'" }
        }
    }
    foreach ($m in $c.m) {
        if ($grade[$m.t] -or $m['link']) { continue }
        foreach ($pai in @($paisDe[$m.t])) {
            $p1 = $onde[$pai]; $p2 = $onde[$m.t]; $dx = $p2[0] - $p1[0]; $dy = $p2[1] - $p1[1]; $l2 = $dx * $dx + $dy * $dy
            foreach ($q in $pontos) {
                if ($q[3] -eq $pai -or $q[3] -eq $m.t -or $l2 -eq 0) { continue }
                $t = [math]::Max(0.0, [math]::Min(1.0, (($q[0] - $p1[0]) * $dx + ($q[1] - $p1[1]) * $dy) / $l2))
                $ex = $p1[0] + $t * $dx - $q[0]; $ey = $p1[1] + $t * $dy - $q[1]
                if ([math]::Sqrt($ex * $ex + $ey * $ey) -lt $q[2] * 0.45) { $erros += "$($c.t): linha '$pai' -> '$($m.t)' passa por cima de '$($q[3])'" }
            }
        }
    }
    $cap = "{`n`tdefault_hide_dependency_lines: false`n`tdefault_quest_shape: `"`"`n`tfilename: `"$nome`"`n`tgroup: `"$grupo`"`n`ticon: { id: `"$($c.icone)`" }`n`tid: `"$cid`"`n`torder_index: $ordem`n`tquest_links: [$(if ($ql = @($qs | Where-Object { $_ -match 'linked_quest' })) { "`n$($ql -join "`n")`n`t" } else { " " })]`n`tquests: [`n$(@($qs | Where-Object { $_ -notmatch 'linked_quest' }) -join "`n")`n`t]`n}`n"
    [IO.File]::WriteAllText((Join-Path $destino "chapters/$nome.snbt"), $cap, $utf8)
    $ordem++
}
if ($erros) { throw "Livro com problemas:`n$($erros -join "`n")" }
# pt_br para o jogo em portugues; en_us igual, para quem trocou o idioma nao ver chaves no lugar do texto.
New-Item -ItemType Directory -Force (Join-Path $destino 'reward_tables') | Out-Null
foreach ($e in 1..5) {
    $tid = Id "tabela/era/$e"; $lang += "`treward_table.$tid.title: $(Txt $eraNome[$e])"
    $rs = foreach ($it in $eraEscolha[$e]) { "`t`t{ count: $($it[1]), id: `"$(Id "tabela/era/$e/$($it[0])")`", item: { count: 1, id: `"$($it[0])`" } }" }
    [IO.File]::WriteAllText((Join-Path $destino "reward_tables/$tid.snbt"), "{`n`tid: `"$tid`"`n`tloot_size: 1`n`torder_index: $e`n`trewards: [`n$($rs -join "`n")`n`t]`n}`n", $utf8)
}
foreach ($l in 'pt_br', 'en_us') { [IO.File]::WriteAllText((Join-Path $destino "lang/$l.snbt"), "{`n$($lang -join "`n")`n}`n", $utf8) }
Write-Host "$($capitulos.Count) capitulos, $(@($capitulos | ForEach-Object { $_.m }).Count) missoes -> $destino"

# Cobertura: quantas missoes cada mod do mods.txt tem, em docs/missoes.md. Missao conta para um mod quando
# um id dela (item, bicho, estrutura, bioma, dimensao, conquista) e do mod, ou quando ela tem mod = 'slug'.
# Mod que nao precisa de missao fica em $semMissao com o motivo. Mod novo no mods.txt aparece como "falta".
$semMissao = @{
    'desempenho' = 'sodium', 'lithium', 'ferrite-core', 'modernfix', 'immediatelyfast', 'entityculling', 'moreculling', 'createbetterfps', 'cf:1091339', 'clumps', 'yeetus-experimentus', 'c2me-neoforge', 'noisium'
    'visual ou som' = 'iris', 'distanthorizons', 'fresh-animations', 'entity-model-features', 'entity-texture-features', '3dskinlayers', 'ambientsounds', 'sound-physics-remastered', 'not-enough-animations', 'cubes-without-borders', 'chat-heads', 'pick-up-notifier'
    'servidor, login ou skin' = 'modflared', 'mixauth', 'skinrestorer', 'customskinloader', 'crash-assistant', 'bluemap'
    'biblioteca' = 'guideme', 'modonomicon', 'cf:404465', 'cf:404468', 'cf:885449', 'cf:943925', 'cf:889915'
    'o proprio livro' = 'cf:289412'
    'funciona sozinho ou so muda a tela' = 'guide-shelf', 'bettersearch', 'appleskin', 'better-advancements', 'yungs-menu-tweaks', 'polymorph', 'travelers-titles', 'dynamic-torches', 'tectonic', 'yungs-bridges', 'yungs-extras', 'easy-anvils', 'mac-input-fixes-neoforged', 'double-doors', 'cf:1834655'
    'ajuda no JEI' = 'just-enough-effect-descriptions-jeed', 'justenoughbreeding', 'advanced-loot-info', 'just-enough-professions-jep', 'just-enough-archaeology', 'just-enough-beacons-reforged', 'just-enough-mekanism-multiblocks', 'jea', 'jei-crafting-tree', 'cf:1733311', 'durability-tooltip', 'tips', 'more-overlays-updated', 'betterf3', 'searchables', 'trashslot', 'netherportalfix', 'fast-ip-ping', 'packet-fixer', 'ksyxis', 'reeses-sodium-options'
}
# Meta fixa para mod com muitas variantes (madeira, cor) que inflam a contagem de itens.
$metaFixa = @{ 'storage-delight' = 3; 'botany-pots' = 4; 'cf:415438' = 8; 'macaws-furniture' = 4; 'macaws-roofs' = 2; 'macaws-windows' = 2; 'macaws-doors' = 2; 'macaws-bridges' = 2; 'macaws-fences-and-walls' = 2; 'handcrafted' = 4; 'sophisticated-storage' = 6; 'createdeco' = 3; 'create-deco' = 3; 'copycats' = 2; 'advanced-netherite' = 3; 'interiors' = 2; 'biomes-o-plenty' = 6; 'galosphere' = 6; 'cf:896915' = 4; 'cf:386134' = 2; 'underlay' = 1; 'akashic-tome' = 1; 'cf:630272' = 1; 'easy-villagers' = 3; 'easy-mob-farm' = 4; 'item-descriptions' = 1; 'macaws-holidays' = 4; 'macaws-paths-and-pavings' = 4; 'rechiseled' = 2; 'twigs' = 5 }
$motivo = @{}; foreach ($k in $semMissao.Keys) { foreach ($s in $semMissao[$k]) { $motivo[$s] = $k } }
if (Test-Path $jarsDir) {
    # slug -> jar (sha1 do .pw.toml) -> modIds do neoforge.mods.toml (com os mods embutidos).
    $pwDir = Join-Path $root 'modpack/pack'
    $porCf = @{}; $porSlug = @{}; $nomeMod = @{}
    foreach ($f in Get-ChildItem $pwDir -Recurse -Filter *.pw.toml) {
        $t = [IO.File]::ReadAllText($f.FullName)
        $sha = [regex]::Match($t, 'hash = "([0-9a-f]{40})"').Groups[1].Value
        $porSlug[$f.Name -replace '\.pw\.toml$', ''] = $sha; $nomeMod[$f.Name -replace '\.pw\.toml$', ''] = [regex]::Match($t, '(?m)^name = "(.*)"').Groups[1].Value
        $cf = [regex]::Match($t, 'project-id = (\d+)'); if ($cf.Success) { $porCf["cf:$($cf.Groups[1].Value)"] = $sha; $nomeMod["cf:$($cf.Groups[1].Value)"] = $nomeMod[$f.Name -replace '\.pw\.toml$', ''] }
    }
    # Traducao: chaves pt_br que existem para cada namespace, juntando o jar, o nosso pacote minezada-pt-br e o
    # Brazilian Project (zip baixado uma vez para tools/, pelo sha1 do .pw.toml).
    $ptK = @{}
    function Somar-Pt($ns, $txt) { if (-not $ptK[$ns]) { $ptK[$ns] = New-Object Collections.Generic.HashSet[string] }; foreach ($k in [regex]::Matches($txt, '"([^"\\]+)"\s*:')) { [void]$ptK[$ns].Add($k.Groups[1].Value) } }
    foreach ($f in Get-ChildItem (Join-Path $root 'modpack/arquivos/resourcepacks/minezada-pt-br/assets') -Recurse -Filter pt_br.json -ErrorAction SilentlyContinue) { Somar-Pt $f.Directory.Parent.Name ([IO.File]::ReadAllText($f.FullName)) }
    $bpToml = [IO.File]::ReadAllText((Join-Path $root 'modpack/pack/resourcepacks/brazilian-project.pw.toml'))
    $bpZip = Join-Path $root "tools/brazilian-project-$([regex]::Match($bpToml, 'hash = "([0-9a-f]+)"').Groups[1].Value).zip"
    if (-not (Test-Path $bpZip)) { Invoke-WebRequest ([regex]::Match($bpToml, 'url = "([^"]+)"').Groups[1].Value) -OutFile $bpZip -UseBasicParsing -Headers @{ 'User-Agent' = 'minezada-pack' } }
    $z = [IO.Compression.ZipFile]::OpenRead($bpZip)
    foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^assets/([^/]+)/lang/pt_br\.json$' }) { $ns = $e.FullName.Split("/")[1]; $r = New-Object IO.StreamReader $e.Open(); Somar-Pt $ns $r.ReadToEnd(); $r.Dispose() }
    $z.Dispose()
    $enK = @{}
    $modIds = @{}; $itens = @{}
    foreach ($sha in @($porSlug.Values) + @($porCf.Values) | Sort-Object -Unique) {
        $j = Join-Path $jarsDir "$sha.jar"; if (-not (Test-Path $j)) { continue }
        $z = [IO.Compression.ZipFile]::OpenRead($j); $ids = @(); $qtd = 0
        foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^META-INF/(neoforge\.)?mods\.toml$' }) {
            $r = New-Object IO.StreamReader $e.Open(); $ids += [regex]::Matches($r.ReadToEnd(), 'modId\s*=\s*"([^"]+)"') | ForEach-Object { $_.Groups[1].Value }; $r.Dispose() }
        foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^assets/[^/]+/lang/en_us\.json$' }) {
            $r = New-Object IO.StreamReader $e.Open(); $qtd += [regex]::Matches($r.ReadToEnd(), '"(?:item|block)\.[a-z0-9_]+\.[a-z0-9_]+"\s*:').Count; $r.Dispose() }
        $itens[$sha] = $qtd
        # Chaves em ingles (en_us) e quantas tem pt_br em algum lugar.
        $tot = 0; $trad = 0
        $ptJar = @{}; foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^assets/([^/]+)/lang/pt_br\.json$' }) { $r = New-Object IO.StreamReader $e.Open(); $ptJar[$e.FullName.Split("/")[1]] = $r.ReadToEnd(); $r.Dispose() }
        foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^assets/([^/]+)/lang/en_us\.json$' }) {
            $ns = $e.FullName.Split("/")[1]; $r = New-Object IO.StreamReader $e.Open(); $txt = $r.ReadToEnd(); $r.Dispose()
            $tem = New-Object Collections.Generic.HashSet[string]
            if ($ptJar[$ns]) { foreach ($k in [regex]::Matches($ptJar[$ns], '"([^"\\]+)"\s*:')) { [void]$tem.Add($k.Groups[1].Value) } }
            foreach ($k in [regex]::Matches($txt, '"([^"\\]+)"\s*:')) { $tot++; if ($tem.Contains($k.Groups[1].Value) -or ($ptK[$ns] -and $ptK[$ns].Contains($k.Groups[1].Value))) { $trad++ } }
        }
        $enK[$sha] = @($tot, $trad)
        # Namespaces dos assets e data contam tambem (mod com id diferente do namespace, como o Aeronautics).
        $ids += $z.Entries | ForEach-Object { if ($_.FullName -match '^(?:assets|data)/([a-z0-9_.-]+)/') { $matches[1] } }
        $z.Dispose()
        $modIds[$sha] = @($ids | Where-Object { $_ -notin 'minecraft', 'neoforge', 'c', 'forge' } | Sort-Object -Unique)
    }
    # Linhas por categoria e mod em ordem alfabetica (sem acento; ordinal para dar igual no PS 5.1 e 7).
    $chave = { param($s) (($s.Normalize([Text.NormalizationForm]::FormD) -replace '\p{Mn}', '').ToLowerInvariant()) }
    $dl = New-Object 'Collections.Generic.SortedDictionary[string,string]' ([StringComparer]::Ordinal)
    $linhas = @(); $cat = ''; $resumo = @{ falta = 0; pouco = 0; ok = 0; nao = 0; semTrad = 0 }
    foreach ($l in [IO.File]::ReadAllLines((Join-Path $root 'modpack/mods.txt'))) {
        if ($l -match '^## (.+)') { $cat = $matches[1]; continue }
        if ($cat -match '^(Pacotes de recursos|Shaders|Desempenho)') { $resumo.nao++; continue }
        if ($l -match '^\s*(#|$)') { continue }
        $slug, $desc = $l -split '\s*\|\s*', 2; $slug = $slug.Trim()
        $sha = if ($slug -like 'cf:*') { $porCf[$slug] } else { $porSlug[$slug] }
        # Namespace usado por outro mod do pack (ex.: create) so conta para o dono do jar.
        $ns = if ($sha -and $modIds[$sha]) { $modIds[$sha] } else { @() }
        if ($slug -ne 'create') { $ns = @($ns | Where-Object { $_ -ne 'create' }) }
        $caps = @{}; $n = 0
        foreach ($c in $capitulos) { foreach ($m in $c.m) {
            $ids = @($m['item'], $m['mata'], $m['estrutura'], $m['bioma'], $m['dim'], $m['conquista'], $m['observa'], $m['olhaBicho']) | Where-Object { $_ }
            if (@($m['mod']) -contains $slug -or @($ids | Where-Object { $ns -contains $_.Split(':')[0] }).Count) { $n++; $caps[$c.t] = 1 } } }
        # Meta pelo tamanho do mod: itens com nome no idioma do jar.
        $qi = if ($sha) { [int]$itens[$sha] } else { 0 }
        $meta = if ($metaFixa[$slug]) { $metaFixa[$slug] } elseif ($qi -eq 0) { 1 } elseif ($qi -le 30) { 3 } elseif ($qi -le 150) { 5 } else { 10 }
        $st = if ($motivo[$slug] -and $n -eq 0) { $resumo.nao++; "nao precisa ($($motivo[$slug]))" } elseif ($n -eq 0) { $resumo.falta++; '**falta**' } elseif ($n -lt $meta) { $resumo.pouco++; 'pouco' } else { $resumo.ok++; 'ok' }
        $nm = if ($nomeMod[$slug]) { $nomeMod[$slug] } else { $slug }
        # Traducao em %: arredonda para baixo, para 99,9% nao virar 100%.
        $tr = if ($sha -and $enK[$sha] -and $enK[$sha][0]) { $pct = [math]::Floor(100 * $enK[$sha][1] / $enK[$sha][0]); if ($pct -lt 100) { $resumo.semTrad++ }; "$pct%" } else { '-' }
        $dl["$(& $chave $cat)`0$(& $chave $nm)`0$slug"] = "| $cat | $nm (``$slug``) | $qi | $n/$meta | $st | $tr | $(($caps.Keys | Sort-Object) -join ', ') |"
    }
    $linhas = @($dl.Values)
    $doc = @(
        '# Painel do pack: missoes e traducao'
        ''
        'Gerado pelo `scripts/missoes.ps1`. Nao edite a mao: rode o script depois de mexer no livro, no `mods.txt` ou na traducao. A Action Pack abre a issue "Pack incompleto" com o que falta.'
        ''
        "$($capitulos.Count) capitulos, $(@($capitulos | ForEach-Object { $_.m }).Count) missoes. Mods: $($resumo.ok) ok, $($resumo.pouco) abaixo da meta, $($resumo.falta) faltando, $($resumo.nao) sem necessidade de missao. Traducao: $($resumo.semTrad) mods abaixo de 100% em pt-BR."
        ''
        'Meta de missoes pelo tamanho do mod: sem itens 1, ate 30 itens 3, ate 150 itens 5, mais que isso 10 (menos os de $metaFixa no missoes.ps1, com muitas variantes de madeira ou cor).'
        ''
        'pt-BR: textos do mod (en_us) com traducao no proprio mod, no Brazilian Project ou no pacote `minezada-pt-br` (modpack/arquivos/resourcepacks).'
        ''
        '| Categoria | Mod | Itens | Missoes/meta | Status | pt-BR | Capitulos |'
        '|---|---|---|---|---|---|---|'
    ) + $linhas
    [IO.File]::WriteAllText((Join-Path $root 'docs/missoes.md'), ($doc -join "`n") + "`n", (New-Object Text.UTF8Encoding $false))
    Write-Host "Cobertura: $($resumo.ok) ok, $($resumo.pouco) pouco, $($resumo.falta) falta, $($resumo.nao) nao precisa -> docs/missoes.md"
}
