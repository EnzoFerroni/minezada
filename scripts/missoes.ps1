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
    'Cozinha e fazenda 1: o básico' = 1; 'Cozinha e fazenda 2: receitas e armários' = 1; 'Cozinha e fazenda 3: vinho, sushi e pesca' = 1; 'Construir' = 1; 'Decorar 1: móveis e interior' = 1; 'Decorar 2: telhados, janelas e vidros' = 1; 'Decorar 3: portas, pontes e gadgets' = 1; 'Decorar 4: cercas, luzes e festas' = 1; 'Animais' = 1; 'Bichos do mundo 1: domar e caçar' = 1; 'Bichos do mundo 2: monstros e perigos' = 1; 'Utilidades 1: mineração e ajudas' = 2; 'Utilidades 2: trocas, vilas e música' = 2; 'Explorar' = 1
    'Create 1: o básico' = 2; 'Create 2: primeiras máquinas' = 2; 'Create 3: era do latão' = 3; 'Create 4: fluidos e vapor' = 3
    'Create 5: trens' = 3; 'Create 6: logística' = 4; 'Create: ferramentas' = 3; 'Create: energia' = 3; 'Create: addons' = 3
    'Mekanism 1: começo' = 3; 'Mekanism 2: processar minério' = 3; 'Mekanism 3: avançado' = 4; 'Mekanism 4: geradores' = 4; 'Mekanism 5: reatores' = 4; 'Create: encantamento' = 3; 'Create: minério' = 3; 'Create: Connected' = 3; 'Create: Dreams and Desires' = 3; 'Create: decoração' = 2; 'Create: trens extras' = 3; 'Create: Aeronautics' = 4
    'Agricultura mística' = 3; 'Bichos em um bloco' = 2; 'Fornalhas' = 2
    'Dimensões' = 3; 'Aether' = 3; 'Twilight Forest' = 3; 'Undergarden' = 3; 'Espaço' = 4; 'Espaço: outros planetas' = 5; 'Deep Aether' = 4; 'Twilight Forest 2: torres e gelo' = 4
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
            'Abra quando quiser pelo &ebotão do livro&r, na lateral da tela do inventário (tecla &eE&r abre o inventário). Se preferir uma tecla, procure &eAbrir Missões&r em Opções > Controles.'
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
            'Use a barra de busca da lista para achar um item pelo nome. Comece o texto com &e@&r para ver só os itens de um mod (exemplo: &e@create&r).'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'O que é isso?'; mod = @('jade', 'jade-addons-forge'); depois = 'Bem-vindo ao Minezada'; sub = 'Jade'; d = @(
            'Mire em qualquer bloco ou bicho: o nome e o mod de onde ele vem aparecem no &etopo da tela&r.'
            ''
            'Serve para saber de qual mod é um item, a vida de um bicho ou o que tem dentro de uma máquina.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Mesa de trabalho'; depois = 'Bem-vindo ao Minezada'; d = @(
            'O começo de sempre: bata em um tronco de árvore (segure o botão esquerdo do mouse) para juntar madeira e faça uma &emesa de trabalho&r no seu inventário. Você pode ver a receita com &eR&r.'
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
            'Outros jogadores aparecem no minimapa como cabecinhas. Se uma tecla não funcionar, veja Opções > Controles.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Mochila'; depois = 'Mesa de trabalho'; d = @(
            'Faça uma &eMochila&r: ela guarda muito mais que o inventário. Aperte &eR&r nela no JEI para ver a receita (precisa de couro, barbante e um baú de madeira).'
            ''
            'Para abrir, use a tecla &eAbrir Mochila&r (padrão &eB&r) com ela equipada nas costas.'
            ''
            'Ela aceita &amódulos&r, como o &eMódulo de Coleta&r (pega itens do chão) e o &eMódulo de Alimentação&r (come por você), e vira &eMochila de Ferro&r, de &eOuro&r e de &eDiamante&r para ficar maior. Aperte &eU&r na mochila no JEI para ver.'
            ''
            'Objetivo: fazer a mochila.'
        ); item = 'sophisticatedbackpacks:backpack'; p = 'minecraft:leather'; n = 4 }
        @{ t = 'Waystone'; depois = 'Mesa de trabalho'; sub = 'Teleporte'; d = @(
            'Waystones (no jogo, pode aparecer como &eObelisco&r) são pedras de teleporte. Elas aparecem nas vilas e pelo mundo.'
            ''
            'Clique com o botão direito em uma para &aativar&r. Depois, de qualquer waystone, você viaja para as que já ativou.'
            ''
            'Para fazer a sua, aperte &eR&r no item no JEI: ela usa uma &ePedra de Teletransporte&r (esmeralda, pérolas do Ender e fragmentos de ametista), blocos de tijolo de pedra e obsidiana. Coloque perto de casa para sempre voltar rápido.'
            ''
            'Objetivo: fazer uma waystone.'
        ); item = 'waystones:waystone'; p = 'minecraft:ender_pearl'; n = 2 }
        @{ t = 'Se você morrer'; mod = @('corpse'); depois = 'Bem-vindo ao Minezada'; d = @(
            'Morreu? Seus itens ficam guardados em um &ecorpo&r no lugar da morte.'
            ''
            'Volte lá e clique no corpo com o botão direito para pegar tudo.'
            ''
            'Esqueceu onde foi? &eAlt + U&r abre o histórico de mortes, com o lugar de cada uma.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Cozinha'; depois = 'Mesa de trabalho'; d = @(
            '&eFarmer''s Delight&r traz &ePanela&r, &eFrigideira&r, &eTábua de corte&r e dezenas de comidas.'
            ''
            'Comer comidas &ediferentes&r dá &acorações extras de vida&r (Spice of Life): você ganha 1 coração a mais ao provar 2, 7, 13 comidas diferentes e assim por diante, até 40 corações extras.'
            ''
            'O capítulo &eCozinha e fazenda 1: o básico&r explica tudo. Aperte &eR&r na panela para ver a receita.'
            ''
            'Objetivo: fazer a panela de cozinha.'
        ); item = 'farmersdelight:cooking_pot'; p = 'minecraft:golden_carrot'; n = 4 }
        @{ t = 'Carregar baús e bichos'; mod = @('carry-on'); depois = 'Bem-vindo ao Minezada'; sub = 'Carry On'; opcional = $true; d = @(
            'Com as &emãos vazias&r, segure &eShift&r (a tecla &eCarry&r, em Controles) e clique com o botão direito em um baú: você carrega ele inteiro, com os itens dentro. Para soltar, clique com o botão direito em um bloco.'
            ''
            'Funciona com alguns bichos também. Alguns blocos de mods não podem ser carregados.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Avisar os amigos'; mod = @('ping-wheel'); depois = 'Mapa'; sub = 'Ping Wheel'; opcional = $true; d = @(
            'Clique com o &ebotão do meio do mouse&r para marcar um ponto que os outros jogadores veem na tela deles.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Jogo lento?'; depois = 'Bem-vindo ao Minezada'; sub = 'Perfis de gráfico'; opcional = $true; d = @(
            'Em &eOpções > Perfis&r tem 7 perfis prontos: do &e1 - Mínimo&r (computador fraco) ao &e7 - Ultra&r (com shader). Comece pelo Mínimo se o jogo estiver travando.'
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
            'Achou um item, bloco ou bicho e não sabe para que serve? Passe o mouse no item e segure &eCtrl&r: aparece uma explicação curta.'
            ''
            'Para a receita, aperte &eR&r no mesmo item (JEI).'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Um livro para todos'; depois = 'Para que serve?'; sub = 'Tomo Akáshico'; opcional = $true; d = @(
            'Muitos mods têm um &elivro de guia&r. Em vez de carregar todos, faça o &eAkashic Tome&r (receita: um livro e uma estante de livros, sem forma fixa) e junte os livros de guia nele na mesa de trabalho.'
            ''
            'Depois, &eShift&r + clique direito com o Tome na mão troca o livro que ele abre.'
            ''
            'Objetivo: fazer o Tomo Akáshico.'
        ); item = 'akashictome:tome' }
    ) }
    @{ t = 'Jornada'; g = 'Começo'; icone = 'minecraft:filled_map'; sub = 'Um caminho sugerido pelo pack inteiro'; m = @(
        @{ t = 'O caminho'; marco = $true; sub = 'Comece por aqui se não sabe para onde ir'; d = @(
            'Este capítulo é a &elinha principal&r: as eras do Minecraft, da madeira ao End.'
            ''
            'Cada era tem, logo depois dela, missões que começam com &e>&r. Elas são &aatalhos&r: clique em uma para ir direto para o capítulo que faz sentido nessa era.'
            '{@pagebreak}'
            'Nada fica trancado: todos os capítulos estão abertos desde o começo. A Jornada só diz &e"isso fica mais fácil agora"&r.'
            ''
            'Joga em grupo? Cada um pode seguir uma era diferente e trocar o que achar.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Era da madeira'; marco = $true; sub = 'Ferramentas, comida e um lugar para guardar'; d = @(
            'Para começar: junte madeira, faça uma mesa de trabalho e depois uma picareta (aperte &eR&r na picareta no JEI para ver a receita). Nesta era vale ver:'
            ''
            '&aMochila e baús&r para não perder tempo com inventário cheio, &aConstruir&r para a primeira casa, &aCozinha e fazenda 1: o básico&r para comer bem e &aAnimais&r para conhecer os bichos novos.'
            ''
            'Objetivo: 1 picareta de madeira.'
        ); item = 'minecraft:wooden_pickaxe' }
        @{ t = '> Mochila e baús'; link = 'Mochila e baús > Mochila'; depois = 'Era da madeira' }
        @{ t = '> Construir'; link = 'Construir > Varinha de construção'; depois = 'Era da madeira' }
        @{ t = '> Cozinha e fazenda'; link = 'Cozinha e fazenda 1: o básico > Variedade dá vida'; depois = 'Era da madeira' }
        @{ t = '> Animais'; link = 'Animais > Dicionário animal'; depois = 'Era da madeira' }
        @{ t = 'Era da pedra'; depois = 'Era da madeira'; sub = 'Minerar e sair por aí'; d = @(
            'Com pedra você já minera de verdade. Segure a tecla &eao lado do 1&r (acento grave) enquanto quebra um minério para pegar o veio inteiro de uma vez.'
            ''
            'Bom momento para &aUtilidades 1: mineração e ajudas&r (ferramentas que poupam tempo), &aExplorar&r (bússolas que ajudam a achar estruturas) e &aDecorar 1: móveis e interior&r.'
            ''
            'Objetivo: 1 picareta de pedra.'
        ); item = 'minecraft:stone_pickaxe' }
        @{ t = '> Utilidades'; link = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; depois = 'Era da pedra' }
        @{ t = '> Explorar'; link = 'Explorar > Pé na estrada'; depois = 'Era da pedra' }
        @{ t = '> Decorar'; link = 'Decorar 1: móveis e interior > Casa com cara de casa'; depois = 'Era da pedra' }
        @{ t = 'Era do ferro'; marco = $true; depois = 'Era da pedra'; sub = 'Primeiras máquinas'; d = @(
            'Ferro é a porta da tecnologia. O &aCreate&r começa aqui: engrenagens, rotação e máquinas que você vê funcionando. Aperte &eW&r em um item do Create no JEI para ver uma animação de como usar.'
            ''
            'Também é hora de &aFornalhas&r melhores, de procurar &aBichos do mundo 1: domar e caçar&r e de abrir os primeiros baús de &aMasmorras e tesouros&r.'
            ''
            'Objetivo: 1 picareta de ferro.'
        ); item = 'minecraft:iron_pickaxe'; p = 'minecraft:iron_ingot'; n = 4 }
        @{ t = '> Create'; link = 'Create 1: o básico > O que é o Create'; depois = 'Era do ferro' }
        @{ t = '> Fornalhas'; link = 'Fornalhas > Fornalha de ferro'; depois = 'Era do ferro' }
        @{ t = '> Bichos do mundo'; link = 'Bichos do mundo 1: domar e caçar > Safári'; depois = 'Era do ferro' }
        @{ t = '> Masmorras'; link = 'Masmorras e tesouros > Baú só seu'; depois = 'Era do ferro' }
        @{ t = 'Era do latão'; depois = 'Era do ferro'; sub = 'Máquinas que se ajudam'; d = @(
            'Latão abre as máquinas espertas do Create. Ele sai da &eBatedeira Mecânica&r com uma barra de cobre e uma de zinco, com fogo embaixo (aquecido). Aperte &eR&r na barra de latão no JEI para ver a receita.'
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
            'No Nether você acha blaze, quartzo e fortalezas. Vale ver &aNether e End&r, a segunda parte do &aMekanism&r (minério em dobro e em triplo) e os &atubos e tanques de fluido do Create&r.'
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
            'Com o &eMecanismo de Precisão&r (aperte &eR&r nele no JEI), dá para automatizar quase tudo: &atrens&r que levam carga, &alogística&r que separa os itens e o &aMekanism avançado&r.'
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
            'A &eEstrela da Minezada&r é a meta final do livro. Para ganhar, junte &eum item-chave de cada caminho&r: tecnologia, dimensões e aventura.'
            ''
            'São três trilhas: &etecnologia&r, &edimensões&r e &eaventura&r, com três itens cada. Cada missão diz de qual capítulo o item vem. Faça os capítulos na ordem que quiser, guarde o item e volte aqui para entregar: a missão pede o item no inventário.'
            ''
            'Jogando em grupo, cada amigo pode buscar uma parte. Não sabe fazer um item? Aperte &eR&r nele no JEI para ver a receita e &eU&r para ver para que ele serve.'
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
            'Tecla &eK&r liga e desliga o shader. Para trocar: &eOpções > Vídeo > Shader Packs&r.'
            ''
            'Vêm cinco: &aComplementary&r (o padrão, bonito e leve), &aBSL&r, &aPhoton&r, &aBliss&r e &aMakeUp&r (o mais leve). Em Mac ou computador fraco, comece pelo perfil &e5 - Shader Leve&r. Ficou travando? Desligue o shader com &eK&r.'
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
            'Tecla &eM&r abre o mapa do mundo. Clique com o botão direito em um ponto: abre um menu para &acriar um marcador&r ali. Arraste para mexer no mapa e use a roda do mouse para o zoom.'
            ''
            'Tecla &eN&r marca onde você está. Quando você morre, o mapa guarda o lugar da morte. Procure o marcador para pegar suas coisas de volta.'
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
            'No PC fica bonito com shader. &cNo Mac fica desligado&r, porque ele fechou o jogo nos testes.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Opções de cada mod'; depois = 'Do seu jeito'; sub = 'Opções > Mods'; d = @(
            'Quase todo mod tem opções. No menu, &eMods&r lista todos; escolha um e clique em &eConfig&r.'
            ''
            'Mudou algo e ficou estranho? Rode o comando de jogar de novo: ele reaplica o que o pack precisa.'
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
            'Objetivo: ligar as informações e ver pelo menos uma na tela.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Câmera no ombro'; mod = @('shoulder-surfing-reloaded'); depois = 'Do seu jeito'; sub = 'Shoulder Surfing'; d = @(
            'Aperte &eF5&r: a câmera em terceira pessoa fica &apor cima do ombro&r, boa para construir e lutar.'
            ''
            'Para trocar de ombro e ajustar a distância da câmera, procure &eShoulder Surfing&r em &eOpções > Controles&r (use a busca).'
            ''
            'Objetivo: apertar &eF5&r e ver a câmera mudar.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Descrição dos itens'; mod = @('legendary-tooltips', 'item-borders'); depois = 'Do seu jeito'; sub = 'Cor da raridade'; d = @(
            'Passe o mouse em um item: a moldura da descrição e a borda do espaço no inventário mudam de cor conforme a &araridade&r.'
            ''
            'Branco é comum, amarelo é incomum, ciano é raro e roxo é épico.'
            ''
            'Objetivo: ver um item com borda colorida no inventário.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Estatísticas'; mod = @('better-stats'); depois = 'Do seu jeito'; sub = 'Better Stats'; d = @(
            'Na pausa (&eEsc&r), o botão &eEstatísticas&r abre uma tela mais completa: blocos quebrados, bichos mortos, distância andada e muito mais.'
            ''
            'Tem busca e filtro para achar o número que você quer.'
            ''
            'Objetivo: abrir a tela de estatísticas.'
            ''
            'Clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Jogar junto'; g = 'Começo'; icone = 'minecraft:player_head'; sub = 'Terreno protegido, grupo com os amigos e emotes'; m = @(
        @{ t = 'Servidor de amigos'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O Minezada é um mundo dividido com os amigos. Estas missões mostram como proteger o que é seu, jogar em grupo e se divertir junto.'
            ''
            'Cada missão diz qual tecla apertar. Se a tecla estiver diferente no seu jogo, procure o nome do mod em &eOpções > Controles&r.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Seu terreno'; marco = $true; mod = @('open-parties-and-claims'); depois = 'Servidor de amigos'; sub = 'Open Parties and Claims'; d = @(
            'Aperte a tecla &e,&r (vírgula) para abrir o menu &eOpen Parties and Claims&r. É nele que você cuida do seu terreno e do seu grupo.'
            ''
            'O terreno é dividido em quadrados chamados chunks. O botão &eClaim&r marca um chunk como seu e o botão &eUnclaim&r solta o chunk de novo.'
            ''
            'Se a tecla não abrir nada, procure &eOpen Parties and Claims Menu&r em &eOpções > Controles&r.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Grupo com os amigos'; marco = $true; sub = 'Jogar em grupo'; mod = @('open-parties-and-claims'); depois = 'Seu terreno'; d = @(
            'Abra o menu com &e,&r (vírgula) e use o botão &eCriar&r para fazer o seu grupo. Depois convide os amigos pelo nome.'
            ''
            'Quem recebe o convite vê no chat uma mensagem com o botão &e[ACCEPT]&r. É só clicar nele para entrar.'
            ''
            'A tela &eMeu grupo&r tem as abas &eMembros&r, &eOnline&r e &eConvites&r. O amigo precisa estar online para ser convidado.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Emotes'; marco = $true; mod = @('emotecraft'); depois = 'Servidor de amigos'; sub = 'Emotecraft'; d = @(
            'Aperte a tecla &e.&r (ponto) para abrir a &eroda de emotes&r. Escolha um emote nela, como acenar ou dançar.'
            ''
            'Para parar o emote, use a tecla &eParar de executar emote&r. Você acha as teclas em &eOpções > Controles > Emotecraft&r.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Marcar um lugar'; mod = @('ping-wheel'); depois = 'Servidor de amigos'; opcional = $true; d = @(
            'Aponte para um bloco ou bicho e use a tecla &ePing Location&r. Aparece uma marca nesse ponto para você e para os amigos.'
            ''
            'Neste pack a tecla é o &ebotão do meio&r do mouse. A lista de teclas fica em &eOpções > Controles > Ping Wheel&r.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Desmaiado, não morto'; depois = 'Servidor de amigos'; mod = @('hardcore-revival'); sub = 'Hardcore Revival'; d = @(
            'Quando a vida acaba, você fica &enocauteado&r em vez de morrer na hora. A tela mostra os segundos que faltam para ser resgatado.'
            ''
            'Um amigo precisa chegar perto e &asegurar o clique&r em você, como a tela dele indica (&eAguarde ... para resgatar&r). Aparece &eResgatando&r até acabar.'
            ''
            'Sem ninguém por perto, a tela diz qual tecla apertar para morrer de vez (&ePressione ... para morrer&r).'
            ''
            'Clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Create 1: o básico'; g = 'Tecnologia'; icone = 'create:cogwheel'; sub = 'Máquinas que funcionam com rotação'; m = @(
        @{ t = 'O que é o Create'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O &eCreate&r é um mod de máquinas movidas por &erotação&r, como um moinho de verdade. Algo gira (água, vento, vapor), &eeixos&r e &eengrenagens&r levam o giro, e as máquinas trabalham sozinhas.'
            ''
            'Ele entra na &eera do ferro&r. Este capítulo ensina a gerar e levar o giro. Os próximos usam esse giro para fazer máquinas.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Ponder'; depois = 'O que é o Create'; d = @(
            'Todo item do Create tem uma animação que mostra como ele funciona: o &aPonder&r. Ponha o mouse em cima de um item do Create na lista do JEI e aperte &eW&r.'
            ''
            'Use o Ponder sempre que uma missão deixar uma dúvida. É a melhor aula do mod.'
            ''
            'Objetivo: abrir um Ponder e clicar em &aConcluir&r.'
        ) }
        @{ t = 'Zinco'; depois = 'Ponder'; d = @(
            'O &ezinco&r é o minério novo do Create. Aparece em cavernas, mais fundo, como blocos verde-claros. Derreta o minério bruto na fornalha.'
            ''
            'Você só vai usar zinco na era do latão, mas é bom guardar já.'
            ''
            'Objetivo: 4 lingotes de zinco.'
        ); item = 'create:zinc_ingot'; q = 4 }
        @{ t = 'Liga de andesito'; depois = 'Ponder'; marco = $true; sub = 'O material de quase tudo'; d = @(
            'A &eliga de andesito&r está na receita de quase todas as peças do começo. Aperte &eR&r no item para ver como fazer.'
            ''
            'Faça bastante: eixos, engrenagens e revestimentos gastam muita.'
            ''
            'Objetivo: 16 ligas de andesito.'
        ); item = 'create:andesite_alloy'; q = 16; p = 'create:andesite_alloy'; n = 16 }
        @{ t = 'Chave inglesa'; depois = 'Liga de andesito'; d = @(
            'A &echave inglesa&r é a ferramenta do Create. &eBotão direito&r gira o bloco para o outro lado.'
            ''
            '&eShift + botão direito&r em uma máquina pega ela de volta na hora, sem quebrar nem perder o que está dentro.'
            ''
            'Objetivo: fazer a chave inglesa.'
        ); item = 'create:wrench' }
        @{ t = 'Revestimento de andesito'; depois = 'Liga de andesito'; d = @(
            'O &erevestimento de andesito&r é a carcaça de várias máquinas. Ele sai de um tronco descascado com a liga: aperte &eR&r no item para ver o passo a passo.'
            ''
            'Objetivo: 4 revestimentos de andesito.'
        ); item = 'create:andesite_casing'; q = 4 }
        @{ t = 'Eixos'; depois = 'Liga de andesito'; d = @(
            'O &eeixo&r leva a rotação em linha reta. Encaixe um atrás do outro, na mesma direção.'
            ''
            'Dá para colocar eixo ao lado de máquina: ela recebe o giro por ele.'
            ''
            'Objetivo: 8 eixos.'
        ); item = 'create:shaft'; q = 8 }
        @{ t = 'Engrenagens'; depois = 'Eixos'; d = @(
            'A &eengrenagem&r passa o giro para os lados. Duas encostadas giram em &esentidos opostos&r.'
            ''
            'Ponha uma no meio de um eixo: o eixo gira junto com ela.'
            ''
            'Objetivo: 4 engrenagens.'
        ); item = 'create:cogwheel'; q = 4 }
        @{ t = 'Engrenagem grande'; depois = 'Engrenagens'; d = @(
            'A &eengrenagem grande&r faz curvas e muda a velocidade junto com a pequena. Da grande para a pequena &aaumenta&r a velocidade, da pequena para a grande &adiminui&r.'
            ''
            'Objetivo: 2 engrenagens grandes.'
        ); item = 'create:large_cogwheel'; q = 2 }
        @{ t = 'Caixa de engrenagens'; depois = 'Engrenagens'; d = @(
            'A &ecaixa de engrenagens&r faz curvas de 90 graus em pouco espaço e pode dividir um giro em até quatro saídas.'
            ''
            'Objetivo: fazer uma caixa de engrenagens.'
        ); item = 'create:gearbox' }
        @{ t = 'Manivela'; depois = 'Eixos'; d = @(
            'A &emanivela&r gira as máquinas com a mão: segure o botão direito. Boa para testar. Cansa: gasta fome.'
            ''
            'Objetivo: fazer uma manivela.'
        ); item = 'create:hand_crank' }
        @{ t = 'Roda d''água'; depois = 'Eixos'; marco = $true; sub = 'Primeira fonte de força'; d = @(
            'Coloque a &eroda d''água&r encostada em &eágua corrente&r: a água empurra a roda e ela gira o eixo. Ela funciona sem combustível, para sempre.'
            ''
            'Mais rodas no mesmo eixo, mais força. A &eroda d''água grande&r dá ainda mais.'
            ''
            'Objetivo: fazer uma roda d''água.'
        ); item = 'create:water_wheel' }
        @{ t = 'Óculos de engenheiro'; depois = 'Roda d''água'; d = @(
            'Com os &eóculos&r na cabeça, olhe para uma máquina: aparecem a &evelocidade&r e o &eesforço&r dela.'
            ''
            'Objetivo: fazer os óculos de engenheiro.'
        ); item = 'create:goggles' }
        @{ t = 'Stress'; depois = 'Óculos de engenheiro'; marco = $true; sub = 'Por que a máquina parou?'; d = @(
            '{image:create:textures/item/goggles.png width:32 height:32 align:center}'
            'Cada máquina gasta &eesforço&r (SU) e cada fonte de giro aguenta um tanto de SU. Passou do limite, &ctudo para&r.'
            ''
            'Ponha mais fontes de giro ou baixe a velocidade. O &emedidor de stress&r mostra quanto da rede está em uso.'
            ''
            'Objetivo: fazer um medidor de stress.'
        ); item = 'create:stressometer' }
        @{ t = 'Velocímetro'; depois = 'Stress'; d = @(
            'O &evelocímetro&r mostra a velocidade do giro em RPM. Coloque em um eixo da rede e olhe com os óculos.'
            ''
            'Objetivo: fazer um velocímetro.'
        ); item = 'create:speedometer' }
        @{ t = 'Embreagem'; depois = 'Stress'; opcional = $true; d = @(
            'A &eembreagem&r corta o giro quando recebe sinal de redstone. Serve para ligar e desligar uma parte da rede.'
            ''
            'Objetivo: fazer uma embreagem.'
        ); item = 'create:clutch' }
        @{ t = 'Câmbio'; depois = 'Embreagem'; opcional = $true; d = @(
            'O &ecâmbio&r inverte o sentido do giro quando recebe sinal de redstone. Bom para portas e elevadores que sobem e descem.'
            ''
            'Objetivo: fazer um câmbio.'
        ); item = 'create:gearshift' }
        @{ t = 'Correia'; depois = 'Stress'; opcional = $true; d = @(
            'A &ecaixa de correia&r leva o giro para os lados sem engrenagem. A versão ajustável muda a velocidade com redstone.'
            ''
            'Objetivo: 2 caixas de correia.'
        ); item = 'create:encased_chain_drive'; q = 2 }
    ) }
    @{ t = 'Create 2: primeiras máquinas'; g = 'Tecnologia'; icone = 'create:mechanical_press'; sub = 'Esteiras, prensa, moedor e ventilador'; m = @(
        @{ t = 'Primeiras máquinas'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Com o giro pronto, é hora das &emáquinas&r. Aqui você vai amassar, moer, cortar, mover itens e até fazer uma fazenda que se colhe sozinha.'
            ''
            'Todas precisam de giro. Se uma máquina não funcionar, confira a rede com os óculos (capítulo &aCreate 1&r).'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Depósito'; depois = 'Primeiras máquinas'; d = @(
            'O &edepósito&r segura itens embaixo das máquinas, como uma mesa. Clique com um item para pôr e com a mão vazia para tirar.'
            ''
            'Objetivo: fazer um depósito.'
        ); item = 'create:depot' }
        @{ t = 'Prensa'; depois = 'Depósito'; marco = $true; sub = 'Lingotes em chapas'; d = @(
            'A &eprensa&r fica em cima de um depósito (ou esteira) e amassa &elingotes em chapas&r. Precisa de giro. Chapas aparecem em muitas receitas.'
            ''
            'Aperte &eW&r na prensa para ver o Ponder.'
            ''
            'Objetivo: fazer uma prensa.'
        ); item = 'create:mechanical_press' }
        @{ t = 'Chapa de ferro'; depois = 'Prensa'; d = @(
            'Jogue um lingote de ferro no depósito sob a prensa. Faça bastante: as chapas são a base do Create.'
            ''
            'Objetivo: 16 chapas de ferro.'
        ); item = 'create:iron_sheet'; q = 16; p = 'minecraft:iron_ingot'; n = 16 }
        @{ t = 'Chapa de ouro'; depois = 'Chapa de ferro'; opcional = $true; d = @(
            'A chapa de ouro serve no &emecanismo de precisão&r, lá na era do latão.'
            ''
            'Objetivo: 4 chapas de ouro.'
        ); item = 'create:golden_sheet'; q = 4 }
        @{ t = 'Esteira'; depois = 'Depósito'; marco = $true; sub = 'Mover itens'; d = @(
            'A &eesteira&r leva itens de uma máquina para outra e também passa o giro. Clique em um eixo e depois em outro, na mesma linha: a esteira liga os dois.'
            ''
            'Ela é feita de &ealga seca&r. Veja a receita no JEI com &eR&r.'
            ''
            'Objetivo: 4 esteiras.'
        ); item = 'create:belt_connector'; q = 4 }
        @{ t = 'Funil'; depois = 'Esteira'; d = @(
            'O &efunil&r põe itens em esteiras e baús e tira de volta. Ponha ele ao lado de um baú, olhando para a esteira.'
            ''
            'Objetivo: 2 funis.'
        ); item = 'create:andesite_funnel'; q = 2 }
        @{ t = 'Calha'; depois = 'Funil'; d = @(
            'A &ecalha&r é um cano de itens: leva para baixo e, com giro, também para cima.'
            ''
            'Objetivo: 4 calhas.'
        ); item = 'create:chute'; q = 4 }
        @{ t = 'Serra'; depois = 'Esteira'; d = @(
            'A &eserra&r corta tronco em tábuas no caminho da esteira. Em uma estrutura que anda, ela derruba árvores.'
            ''
            'Objetivo: fazer uma serra.'
        ); item = 'create:mechanical_saw' }
        @{ t = 'Moedor'; depois = 'Prensa'; d = @(
            'O &emoedor&r faz farinha de trigo, cascalho de pedregulho e corante de flores. Ponha itens por cima e pegue o resultado com a mão ou com um funil.'
            ''
            'Objetivo: fazer um moedor.'
        ); item = 'create:millstone' }
        @{ t = 'Ventilador'; depois = 'Moedor'; marco = $true; sub = 'Cozinhar, assar e lavar em massa'; d = @(
            'O &eventilador&r sopra itens. O que estiver no vento passa por um processo, de acordo com o que está na frente dele:'
            '&eágua&r lava (cascalho dá pepitas), &efogo&r cozinha, &elava&r derrete e &efogo de alma&r assombra.'
            ''
            'Veja cada receita no JEI, aba &eVentilador&r.'
            ''
            'Objetivo: fazer um ventilador.'
        ); item = 'create:encased_fan' }
        @{ t = 'Massa e pão'; depois = 'Ventilador'; opcional = $true; d = @(
            'Farinha do moedor com água dá &emassa&r. O ventilador com fogo assa a massa e vira pão: uma fazenda de pão sem tocar em nada.'
            ''
            'Objetivo: 8 massas.'
        ); item = 'create:dough'; q = 8 }
        @{ t = 'Broca'; depois = 'Prensa'; d = @(
            'A &ebroca&r quebra o bloco da frente. Junto de rolamentos e pistões vira uma máquina de minerar.'
            ''
            'Objetivo: fazer uma broca.'
        ); item = 'create:mechanical_drill' }
        @{ t = 'Moinho de vento'; depois = 'Prensa'; marco = $true; sub = 'Força sem água'; d = @(
            'O &erolamento de moinho&r com &evelas&r (ou lã) coladas nele gira sem água. Mais velas, mais força. Clique no rolamento com a mão vazia para montar.'
            ''
            'Longe de rios, essa é a sua fonte de giro.'
            ''
            'Objetivo: fazer um rolamento de moinho.'
        ); item = 'create:windmill_bearing'; p = 'create:white_sail'; n = 16 }
        @{ t = 'Cola'; depois = 'Moinho de vento'; d = @(
            'A &esuper cola&r junta blocos para eles se moverem juntos. Clique em dois cantos para colar a área.'
            ''
            'Objetivo: fazer uma super cola.'
        ); item = 'create:super_glue' }
        @{ t = 'Pistão mecânico'; depois = 'Cola'; d = @(
            'O &epistão mecânico&r empurra uma estrutura inteira para a frente e para trás. Use &eextensões de pistão&r para ir mais longe.'
            ''
            'Objetivo: fazer um pistão mecânico.'
        ); item = 'create:mechanical_piston' }
        @{ t = 'Rolamento mecânico'; depois = 'Cola'; d = @(
            'O &erolamento mecânico&r gira uma estrutura inteira: roda-gigante, porta, ponte levadiça.'
            ''
            'Objetivo: fazer um rolamento mecânico.'
        ); item = 'create:mechanical_bearing' }
        @{ t = 'Colheitadeira'; depois = 'Rolamento mecânico'; d = @(
            'A &ecolheitadeira&r em uma estrutura que anda colhe plantações e replanta. Com um pistão ou rolamento, a fazenda se colhe sozinha.'
            ''
            'Objetivo: fazer uma colheitadeira.'
        ); item = 'create:mechanical_harvester' }
        @{ t = 'Arado'; depois = 'Colheitadeira'; opcional = $true; d = @(
            'O &earado&r ara a terra e quebra grama e plantas na frente da estrutura. Combina com a colheitadeira.'
            ''
            'Objetivo: fazer um arado.'
        ); item = 'create:mechanical_plough' }
        @{ t = 'Polia de corda'; depois = 'Cola'; opcional = $true; d = @(
            'A &epolia de corda&r desce e sobe uma estrutura pela corda. Boa para elevador e para minerar para baixo.'
            ''
            'Objetivo: fazer uma polia de corda.'
        ); item = 'create:rope_pulley' }
    ) }
    @{ t = 'Create 3: era do latão'; g = 'Tecnologia'; icone = 'create:brass_ingot'; sub = 'Misturar, aquecer e montar peças'; m = @(
        @{ t = 'Latão e precisão'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Nesta era você mistura materiais em uma &ebacia&r, aquece com &equeimadores de blaze&r e faz o &elatão&r. Com ele vêm os &edeployers&r, o &ebraço mecânico&r e a automação de verdade.'
            ''
            'Precisa de zinco (capítulo &aCreate 1&r) e de uma viagem ao Nether por um blaze.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Bacia'; depois = 'Latão e precisão'; d = @(
            'A &ebacia&r guarda ingredientes para o misturador e a prensa trabalharem. Ela recebe e solta itens pelos lados e por cima.'
            ''
            'Objetivo: fazer uma bacia.'
        ); item = 'create:basin' }
        @{ t = 'Misturador'; depois = 'Bacia'; d = @(
            'O &emisturador&r fica &edois blocos acima da bacia&r (um de espaço). Ele mistura o que está na bacia.'
            ''
            'Aperte &eW&r no item para ver o posicionamento no Ponder.'
            ''
            'Objetivo: fazer um misturador.'
        ); item = 'create:mechanical_mixer' }
        @{ t = 'Compactar'; depois = 'Bacia'; opcional = $true; d = @(
            'A &eprensa em cima da bacia&r compacta: 9 itens viram um bloco, e há receitas novas (veja no JEI).'
            ''
            'Objetivo: compactar algo e clicar em &aConcluir&r.'
        ) }
        @{ t = 'Queimador vazio'; depois = 'Misturador'; d = @(
            'O &equeimador vazio&r ainda não tem fogo. Ele precisa de um &eblaze&r preso, no Nether (fortaleza).'
            ''
            'Objetivo: fazer um queimador vazio.'
        ); item = 'create:empty_blaze_burner' }
        @{ t = 'Queimador de blaze'; depois = 'Queimador vazio'; marco = $true; sub = 'Calor para a bacia'; d = @(
            'Clique com o queimador vazio em um &eblaze&r para prendê-lo dentro. Debaixo da bacia, o queimador &aaquece&r as receitas. Alimente com carvão ou madeira.'
            ''
            'Objetivo: ter um queimador de blaze.'
        ); item = 'create:blaze_burner' }
        @{ t = 'Superaquecido'; depois = 'Queimador de blaze'; opcional = $true; d = @(
            'Com &ebolo de blaze&r o queimador fica &csuperaquecido&r, para receitas difíceis. O bolo sai do creme de magma com açúcar e ovo (veja no JEI).'
            ''
            'Objetivo: ter um bolo de blaze.'
        ); item = 'create:blaze_cake' }
        @{ t = 'Latão'; depois = 'Queimador de blaze'; marco = $true; sub = 'O metal da automação'; d = @(
            'Ponha &ecobre&r e &ezinco&r na bacia aquecida e ligue o misturador: saem lingotes de &elatão&r. Receita no JEI com &eR&r.'
            ''
            'Objetivo: 16 lingotes de latão.'
        ); item = 'create:brass_ingot'; q = 16; p = 'create:brass_ingot'; n = 8 }
        @{ t = 'Revestimento de latão'; depois = 'Latão'; d = @(
            'O &erevestimento de latão&r é a carcaça das máquinas avançadas. Sai do mesmo jeito que o de andesito, mas com latão.'
            ''
            'Objetivo: 4 revestimentos de latão.'
        ); item = 'create:brass_casing'; q = 4 }
        @{ t = 'Quartzo rosa'; depois = 'Bacia'; d = @(
            'O &equartzo rosa&r nasce de quartzo com redstone. Lixe com a &elixa&r para deixar polido.'
            ''
            'Objetivo: 4 quartzos rosa polidos.'
        ); item = 'create:polished_rose_quartz'; q = 4 }
        @{ t = 'Tubo de elétrons'; depois = 'Quartzo rosa'; d = @(
            'O &etubo de elétrons&r é a peça eletrônica do Create. Usa o quartzo rosa polido e a chapa de ferro.'
            ''
            'Objetivo: 4 tubos de elétrons.'
        ); item = 'create:electron_tube'; q = 4 }
        @{ t = 'Deployer'; depois = 'Tubo de elétrons'; marco = $true; sub = 'Uma mão de máquina'; d = @(
            'O &edeployer&r usa o item da mão dele no bloco da frente, como um jogador. Põe blocos, usa ferramentas, até ataca.'
            ''
            'É a base da montagem automática.'
            ''
            'Objetivo: fazer um deployer.'
        ); item = 'create:deployer' }
        @{ t = 'Mecanismo de precisão'; depois = @('Deployer', 'Latão'); marco = $true; sub = 'Montagem em sequência'; d = @(
            'Esta peça sai de uma &emontagem em sequência&r: uma esteira passa o item por vários deployers e uma prensa. Aperte &eR&r no item e veja as etapas no JEI.'
            ''
            'Algumas peças saem quebradas: é normal, recicle.'
            ''
            'Objetivo: 2 mecanismos de precisão.'
        ); item = 'create:precision_mechanism'; q = 2; p = 'create:precision_mechanism'; n = 2 }
        @{ t = 'Funil de latão'; depois = 'Revestimento de latão'; d = @(
            'O &efunil de latão&r tem &efiltro&r: escolha qual item passa. Também tira a quantidade exata.'
            ''
            'Objetivo: 2 funis de latão.'
        ); item = 'create:brass_funnel'; q = 2 }
        @{ t = 'Túnel de latão'; depois = 'Funil de latão'; d = @(
            'O &etúnel de latão&r em cima da esteira divide os itens entre várias saídas, com filtro.'
            ''
            'Objetivo: 2 túneis de latão.'
        ); item = 'create:brass_tunnel'; q = 2 }
        @{ t = 'Braço mecânico'; depois = @('Mecanismo de precisão', 'Funil de latão'); marco = $true; sub = 'Pega de um lugar, põe em outro'; d = @(
            'O &ebraço mecânico&r move itens entre baús, bacias, esteiras e máquinas.'
            ''
            'Segure o braço e clique nos lugares de entrada (azul) e de saída (laranja) antes de colocar.'
            ''
            'Objetivo: fazer um braço mecânico.'
        ); item = 'create:mechanical_arm' }
        @{ t = 'Crafter mecânico'; depois = 'Latão'; d = @(
            'Vários &ecrafters&r juntos fazem receitas grandes sozinhos. Use a chave inglesa para virar as setas.'
            ''
            'Objetivo: 9 crafters mecânicos.'
        ); item = 'create:mechanical_crafter'; q = 9 }
        @{ t = 'Britadores'; depois = 'Latão'; marco = $true; sub = 'Mais minério por minério'; d = @(
            'Duas &erodas trituradoras&r girando para dentro moem minério e dão &aminério moído&r e extras.'
            ''
            'Lave o minério moído com o ventilador e água para ganhar pepitas a mais.'
            ''
            'Objetivo: 2 rodas trituradoras.'
        ); item = 'create:crushing_wheel'; q = 2 }
        @{ t = 'Cofre'; depois = 'Revestimento de latão'; d = @(
            'O &ecofre&r guarda muito item. Vários juntos viram um cofre grande, e funis e braços tiram e põem itens nele.'
            ''
            'Objetivo: 4 cofres.'
        ); item = 'create:item_vault'; q = 4 }
        @{ t = 'Calha inteligente'; depois = 'Funil de latão'; opcional = $true; d = @(
            'A &ecalha inteligente&r é uma calha com filtro, que também controla quantos itens descem por vez.'
            ''
            'Objetivo: fazer uma calha inteligente.'
        ); item = 'create:smart_chute' }
        @{ t = 'Lançador'; depois = 'Funil de latão'; opcional = $true; d = @(
            'O &elançador&r joga itens (ou você) até um alvo. Segure e clique no destino antes de colocar.'
            ''
            'Objetivo: fazer um lançador.'
        ); item = 'create:weighted_ejector' }
    ) }
    @{ t = 'Create 4: fluidos e vapor'; g = 'Tecnologia'; icone = 'create:steam_engine'; sub = 'Canos, tanques e muita força'; m = @(
        @{ t = 'Líquidos e vapor'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O Create também move &bfluidos&r: água, lava, leite, mel e outros. Você vai ligar tanques com canos, encher itens e, no fim, fazer vapor, a fonte de giro mais forte do mod.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Canos'; depois = 'Líquidos e vapor'; d = @(
            'Os &ecanos&r levam líquidos de um lugar a outro. Sozinhos não empurram nada: precisam de bomba.'
            ''
            'Objetivo: 8 canos.'
        ); item = 'create:fluid_pipe'; q = 8 }
        @{ t = 'Bomba'; depois = 'Canos'; marco = $true; sub = 'Empurrar o líquido'; d = @(
            'A &ebomba&r gira e empurra o líquido pelo cano, no sentido das setas. Gire a bomba com a chave inglesa para inverter.'
            ''
            'Objetivo: fazer uma bomba.'
        ); item = 'create:mechanical_pump' }
        @{ t = 'Tanque'; depois = 'Canos'; d = @(
            'O &etanque&r guarda líquido. Vários tanques juntos viram um tanque grande, com mais espaço.'
            ''
            'Objetivo: 4 tanques.'
        ); item = 'create:fluid_tank'; q = 4 }
        @{ t = 'Bico'; depois = 'Bomba'; d = @(
            'O &ebico&r enche itens com líquido: garrafas, baldes e receitas especiais no depósito.'
            ''
            'Objetivo: fazer um bico.'
        ); item = 'create:spout' }
        @{ t = 'Ralo'; depois = 'Bomba'; d = @(
            'O &eralo&r esvazia itens com líquido (baldes, poções) jogados nele.'
            ''
            'Objetivo: fazer um ralo.'
        ); item = 'create:item_drain' }
        @{ t = 'Mangueira'; depois = 'Bomba'; marco = $true; sub = 'Água que nunca acaba'; d = @(
            'A &epolia de mangueira&r tira ou põe líquido em uma área. Em um lago bem grande, a água &anunca acaba&r.'
            ''
            'Objetivo: fazer uma polia de mangueira.'
        ); item = 'create:hose_pulley' }
        @{ t = 'Válvula'; depois = 'Canos'; opcional = $true; d = @(
            'A &eválvula&r abre e fecha o cano com giro. O &ecano inteligente&r tem filtro de líquido.'
            ''
            'Objetivo: fazer uma válvula.'
        ); item = 'create:fluid_valve' }
        @{ t = 'Caldeira'; depois = @('Tanque', 'Bomba'); d = @(
            'Uma &ecaldeira&r é um tanque com um &equeimador de blaze&r embaixo. Bombeie &eágua&r para dentro e ela vira vapor.'
            ''
            'Olhe a caldeira com os óculos: ela diz quanto calor falta.'
            ''
            'Objetivo: montar uma caldeira com água e clicar em &aConcluir&r.'
        ) }
        @{ t = 'Motor a vapor'; depois = 'Caldeira'; marco = $true; sub = 'A fonte de força mais forte'; d = @(
            'Coloque o &emotor a vapor&r na lateral do tanque e um eixo nele. Mais queimadores e mais tanque, mais motores.'
            ''
            'Veja o Ponder (&eW&r) para o posicionamento certo.'
            ''
            'Objetivo: fazer um motor a vapor.'
        ); item = 'create:steam_engine'; p = 'minecraft:coal_block'; n = 8 }
        @{ t = 'Apito'; depois = 'Motor a vapor'; opcional = $true; d = @(
            'O &eapito&r na caldeira toca com redstone. Empilhe vários para mudar a nota.'
            ''
            'Objetivo: fazer um apito de vapor.'
        ); item = 'create:steam_whistle' }
        @{ t = 'Chocolate e mel'; depois = 'Bico'; opcional = $true; d = @(
            'O Create tem &echocolate&r e &emel&r líquidos. O bico cobre doces com eles: veja no JEI.'
            ''
            'Objetivo: 4 barras de chocolate.'
        ); item = 'create:bar_of_chocolate'; q = 4 }
    ) }
    @{ t = 'Create 5: trens'; g = 'Tecnologia'; icone = 'create:track_station'; sub = 'Linhas de trem entre as bases'; m = @(
        @{ t = 'Linhas de trem'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Com o Create você faz trens de verdade: trilhos que fazem curvas, estações com nome e vagões que você monta do jeito que quiser.'
            ''
            'É a melhor forma de ligar duas bases distantes. Mande o trem sozinho entre as estações.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Trilhos'; depois = 'Linhas de trem'; d = @(
            'Os &etrilhos do Create&r fazem curvas grandes e subidas. Clique em um ponto e depois no outro para a curva aparecer.'
            ''
            'Objetivo: 32 trilhos.'
        ); item = 'create:track'; q = 32; p = 'create:track'; n = 32 }
        @{ t = 'Revestimento de trem'; depois = 'Trilhos'; d = @(
            'O &erevestimento de trem&r vem da chapa reforçada (feita com o ventilador e lava). Aperte &eR&r no item para ver.'
            ''
            'Objetivo: 4 revestimentos de trem.'
        ); item = 'create:railway_casing'; q = 4 }
        @{ t = 'Truque'; depois = 'Revestimento de trem'; d = @(
            'O &etruque&r (bogie) são as rodas do trem. Todo vagão precisa de pelo menos um, apoiado no trilho.'
            ''
            'Clique com o &erevestimento de trem&r em um trilho: o truque aparece. Em outros cliques ele troca de tamanho.'
            ''
            'Objetivo: colocar um truque em um trilho e clicar em &aConcluir&r.'
        ) }
        @{ t = 'Estação'; depois = 'Truque'; marco = $true; sub = 'Onde o trem para'; d = @(
            'A &eestação&r fica ao lado do trilho. É onde o trem para e onde ele é montado.'
            ''
            'Clique nela para dar um nome. Nomes diferentes deixam cada parada fácil de achar.'
            ''
            'Objetivo: fazer uma estação.'
        ); item = 'create:track_station' }
        @{ t = 'Controles'; depois = 'Estação'; d = @(
            'Os &econtroles&r são o volante do trem. Sem eles, o trem não anda. Sente neles e use &eW A S D&r.'
            ''
            'Objetivo: fazer os controles.'
        ); item = 'create:controls' }
        @{ t = 'Montar um trem'; depois = 'Controles'; marco = $true; sub = 'Seu primeiro trem'; d = @(
            'Na estação, clique em &eMontar&r para entrar no modo de montagem. Ponha os truques no trilho e construa os blocos em cima.'
            ''
            'Cole tudo com &esuper cola&r, ponha os controles e clique em &eMontar&r de novo.'
            ''
            'Objetivo: ver o trem andar e clicar em &aConcluir&r.'
        ) }
        @{ t = 'Horário'; depois = 'Montar um trem'; marco = $true; sub = 'Trem que anda sozinho'; d = @(
            'Com um &ehorário&r na mão, clique em quem está nos controles (pode ser um bicho sentado). O trem anda sozinho entre as estações da lista.'
            ''
            'Objetivo: fazer um horário.'
        ); item = 'create:schedule' }
        @{ t = 'Sinais'; depois = 'Montar um trem'; d = @(
            'Os &esinais&r dividem a linha em partes. Dois trens nunca ficam na mesma parte: &asem batida&r.'
            ''
            'Objetivo: 2 sinais de trilho.'
        ); item = 'create:track_signal'; q = 2 }
        @{ t = 'Observador de trilho'; depois = 'Sinais'; opcional = $true; d = @(
            'O &eobservador de trilho&r dá sinal de redstone quando um trem passa. Bom para cancelas e luzes.'
            ''
            'Objetivo: fazer um observador de trilho.'
        ); item = 'create:track_observer' }
        @{ t = 'Porta de trem'; depois = 'Montar um trem'; opcional = $true; d = @(
            'A &eporta de trem&r abre sozinha quando o trem para na estação.'
            ''
            'Objetivo: fazer uma porta de trem.'
        ); item = 'create:train_door' }
    ) }
    @{ t = 'Create 6: logística'; g = 'Tecnologia'; icone = 'create:packager'; sub = 'Pacotes, estoque e entregas'; m = @(
        @{ t = 'Logística'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Aqui o Create vira uma central de entregas: itens viajam em &epacotes&r, o estoque fica à vista e o jogo pede o que falta, sozinho.'
            ''
            'Você precisa de uma boa rede de baús, esteiras e braços (capítulo &aCreate 3&r).'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Ligação de redstone'; depois = 'Logística'; marco = $true; sub = 'Sinal sem fio'; d = @(
            'A &eligação de redstone&r manda sinal sem fio. Ponha dois itens nas casas dela: só ligações com os mesmos itens conversam.'
            ''
            'Objetivo: 2 ligações de redstone.'
        ); item = 'create:redstone_link'; q = 2 }
        @{ t = 'Painel e link'; depois = 'Ligação de redstone'; d = @(
            'O &elink de display&r lê uma máquina, baú ou trem e escreve no &epainel&r, em placas ou em tubos nixie.'
            ''
            'Mostre o estoque do armazém ou o horário do trem.'
            ''
            'Objetivo: fazer um link de display.'
        ); item = 'create:display_link'; p = 'create:display_board'; n = 6 }
        @{ t = 'Prancheta'; depois = 'Ligação de redstone'; opcional = $true; d = @(
            'Anote listas na &eprancheta&r. Clique em uma máquina para copiar a configuração dela e em outra para colar.'
            ''
            'Objetivo: fazer uma prancheta.'
        ); item = 'create:clipboard' }
        @{ t = 'Empacotador'; depois = 'Ligação de redstone'; marco = $true; sub = 'Itens em caixas'; d = @(
            '{image:create:textures/block/packager_frame.png width:32 height:32 align:center}'
            'O &eempacotador&r encostado em um baú põe os itens em &epacotes de papelão&r. Um pacote com &eendereço&r vai sozinho pelas esteiras e é aberto no lugar certo.'
            ''
            'Aperte &eW&r no item para ver o Ponder.'
            ''
            'Objetivo: fazer um empacotador.'
        ); item = 'create:packager' }
        @{ t = 'Reempacotador'; depois = 'Empacotador'; opcional = $true; d = @(
            'O &ereempacotador&r junta pacotes que chegam aos pedaços em um só, antes de entregar.'
            ''
            'Objetivo: fazer um reempacotador.'
        ); item = 'create:repackager' }
        @{ t = 'Sapo-porto'; depois = 'Empacotador'; d = @(
            'O &esapo-porto&r pega e entrega pacotes pelas &ecorrentes transportadoras&r, mesmo longe.'
            ''
            'Objetivo: fazer um sapo-porto.'
        ); item = 'create:package_frogport' }
        @{ t = 'Corrente transportadora'; depois = 'Sapo-porto'; d = @(
            'Ligue duas engrenagens com a corrente: pacotes viajam pendurados nela. Dá para ligar vários pontos em rede.'
            ''
            'Objetivo: 2 correntes transportadoras.'
        ); item = 'create:chain_conveyor'; q = 2 }
        @{ t = 'Link de estoque'; depois = 'Empacotador'; d = @(
            'O &elink de estoque&r junta os baús e máquinas ao redor em uma rede de estoque. Ponha um em cada baú que você quer enxergar.'
            ''
            'Objetivo: 2 links de estoque.'
        ); item = 'create:stock_link'; q = 2 }
        @{ t = 'Painel de estoque'; depois = 'Link de estoque'; marco = $true; sub = 'Todo o armazém na tela'; d = @(
            '{image:create:textures/block/stock_ticker.png width:32 height:32 align:center}'
            'O &epainel de estoque&r (botão direito) mostra tudo da rede e &apede itens&r: eles chegam empacotados até você.'
            ''
            'Objetivo: fazer um painel de estoque.'
        ); item = 'create:stock_ticker' }
        @{ t = 'Medidor de fábrica'; depois = 'Painel de estoque'; opcional = $true; d = @(
            'O &emedidor de fábrica&r pede ingredientes sozinho quando falta algo e manda produzir. Uma fábrica que se gerencia.'
            ''
            'Objetivo: fazer um medidor de fábrica.'
        ); item = 'create:factory_gauge' }
    ) }
    @{ t = 'Create: ferramentas'; g = 'Tecnologia'; icone = 'create:copper_backtank'; sub = 'Equipamentos e construções prontas'; m = @(
        @{ t = 'Ferramentas do Create'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Além das máquinas, o Create tem &eequipamentos&r para você usar (ar comprimido, mergulho, alcance) e uma forma de &econstruir casas inteiras&r de arquivos prontos.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Tanque de ar'; depois = 'Ferramentas do Create'; marco = $true; sub = 'Equipamento'; d = @(
            '{image:create:textures/block/copper_backtank.png width:32 height:32 align:center}'
            'O &etanque de ar&r nas costas guarda ar comprimido. Encha colocando ele no chão ligado a um giro.'
            ''
            'Objetivo: fazer um tanque de ar.'
        ); item = 'create:copper_backtank' }
        @{ t = 'Capacete de mergulho'; depois = 'Tanque de ar'; d = @(
            'Com o tanque nas costas, o &ecapacete de mergulho&r deixa respirar embaixo da água.'
            ''
            'Objetivo: fazer o capacete de mergulho.'
        ); item = 'create:copper_diving_helmet' }
        @{ t = 'Botas de mergulho'; depois = 'Capacete de mergulho'; d = @(
            'As &ebotas de mergulho&r deixam andar no fundo da água sem boiar e sem lentidão.'
            ''
            'Objetivo: fazer as botas de mergulho.'
        ); item = 'create:copper_diving_boots' }
        @{ t = 'Canhão de batata'; depois = 'Tanque de ar'; opcional = $true; d = @(
            'O &ecanhão de batata&r atira comida e outros itens usando o ar do tanque.'
            ''
            'Objetivo: fazer um canhão de batata.'
        ); item = 'create:potato_cannon' }
        @{ t = 'Braço extensor'; depois = 'Tanque de ar'; d = @(
            'Com o &ebraço extensor&r em uma mão, você alcança blocos bem mais longe.'
            ''
            'Objetivo: fazer um braço extensor.'
        ); item = 'create:extendo_grip' }
        @{ t = 'Caixa de ferramentas'; depois = 'Ferramentas do Create'; opcional = $true; d = @(
            'A &ecaixa de ferramentas&r guarda itens em 8 compartimentos. Clique com o botão direito para abrir e guarde ali o que você usa junto.'
            ''
            'Objetivo: fazer uma caixa de ferramentas.'
        ); item = 'create:white_toolbox' }
        @{ t = 'Varinha de simetria'; depois = 'Ferramentas do Create'; opcional = $true; d = @(
            'Construa um lado e a &evarinha de simetria&r copia do outro lado. Ótima para castelos.'
            ''
            'Objetivo: fazer uma varinha de simetria.'
        ); item = 'create:wand_of_symmetry' }
        @{ t = 'Mesa de esquemas'; depois = 'Ferramentas do Create'; marco = $true; sub = 'Construções prontas'; d = @(
            '{image:create:textures/item/schematic.png width:32 height:32 align:center}'
            'A &emesa de esquemas&r carrega construções prontas (arquivos .nbt). Ponha os arquivos na pasta &eschematics&r do jogo. Há muitas no site createmod.com.'
            ''
            'Objetivo: fazer uma mesa de esquemas.'
        ); item = 'create:schematic_table' }
        @{ t = 'Esquema e pena'; depois = 'Mesa de esquemas'; opcional = $true; d = @(
            'Com o &eesquema e pena&r você grava uma construção sua: marque dois cantos e salve. Depois dá para usar em outro mundo.'
            ''
            'Objetivo: fazer um esquema e pena.'
        ); item = 'create:schematic_and_quill' }
        @{ t = 'Canhão de esquemas'; depois = 'Mesa de esquemas'; marco = $true; sub = 'Construir sozinho'; d = @(
            'O &ecanhão de esquemas&r constrói o esquema inteiro sozinho, usando os blocos de um baú ao lado dele.'
            ''
            'Objetivo: fazer um canhão de esquemas.'
        ); item = 'create:schematicannon' }
    ) }
    @{ t = 'Mochila e baús'; g = 'Começo'; icone = 'sophisticatedbackpacks:backpack'; sub = 'Guardar muito e achar tudo rápido'; m = @(
        @{ t = 'Arrumar o inventário'; marco = $true; mod = @('mouse-tweaks', 'inventory-essentials'); sub = 'Mouse Tweaks e Inventory Essentials'; d = @(
            'Truques com o mouse que economizam tempo (Mouse Tweaks):'
            '&eRoda do mouse&r em cima de um item: passa ele para o outro lado (baú e inventário).'
            '&eSegure o botão direito e arraste&r: espalha um item por várias casas.'
            '&eShift + arrastar com o botão esquerdo&r: move vários itens de uma vez.'
            'Em &eControles&r, na categoria &eInventory Essentials&r, há teclas para ordenar o inventário, repor e despejar itens no baú. Escolha as suas.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Mochila'; depois = 'Arrumar o inventário'; marco = $true; sub = 'Sophisticated Backpacks'; d = @(
            'A &emochila&r é um baú que vai com você. Receita: 1 baú, 4 couros e 4 fios na mesa de trabalho.'
            'Ela fica no espaço &eCostas&r (Curios). Abra com a tecla &eAbrir Mochila&r (veja em Controles) ou clique com o botão direito segurando ela.'
            '&eShift + botão direito&r no chão coloca a mochila como bloco. Quebre para pegar de volta: os itens continuam dentro.'
            ''
            'Objetivo: 1 mochila.'
        ); item = 'sophisticatedbackpacks:backpack'; p = 'minecraft:leather'; n = 8 }
        @{ t = 'Base de melhoria'; depois = 'Mochila'; d = @(
            'Todo módulo da mochila parte desta base: 4 fios, 4 barras de ferro e 1 couro. No jogo o nome é &eBase do Módulo&r.'
            'Abra a mochila, coloque o módulo nas casas da &eesquerda&r. Cada módulo tem botões próprios para ajustar.'
            ''
            'Objetivo: 2 bases de melhoria.'
        ); item = 'sophisticatedbackpacks:upgrade_base'; q = 2 }
        @{ t = 'Coletar sozinho'; depois = 'Base de melhoria'; sub = 'Melhoria de coleta'; d = @(
            'O &eMódulo de Coleta&r leva o que você pega do chão &adireto para a mochila&r. Receita: base do módulo, êmbolo pegajoso, redstone e fios (aperte &eR&r para ver).'
            'Dá para escolher o que ele pega em uma lista de filtro.'
            ''
            'Objetivo: 1 melhoria de coleta.'
        ); item = 'sophisticatedbackpacks:pickup_upgrade' }
        @{ t = 'Ímã'; depois = 'Base de melhoria'; d = @(
            'O &eMódulo de Ímã&r puxa itens de longe para a mochila. Ótimo para minerar e caçar.'
            ''
            'Objetivo: 1 melhoria de ímã.'
        ); item = 'sophisticatedbackpacks:magnet_upgrade' }
        @{ t = 'Comer sozinho'; depois = 'Base de melhoria'; d = @(
            'O &eMódulo de Alimentação&r dá de comer com a comida que está na mochila. Receita: base do módulo, maçã dourada, cenoura dourada e pérola do Ender (aperte &eR&r para ver o resto).'
            ''
            'Objetivo: 1 melhoria de alimentação.'
        ); item = 'sophisticatedbackpacks:feeding_upgrade' }
        @{ t = 'Compactar'; depois = 'Base de melhoria'; opcional = $true; d = @(
            'O &eMódulo de Compactação&r junta itens em suas versões comprimidas, só em receitas 2x2 (4 itens viram 1). Para receitas 3x3 (9 itens) existe a versão avançada. Receita: base do módulo, êmbolo, barras de ferro e redstone.'
            ''
            'Objetivo: 1 melhoria de compactar.'
        ); item = 'sophisticatedbackpacks:compacting_upgrade' }
        @{ t = 'Lixeira'; depois = 'Base de melhoria'; opcional = $true; d = @(
            'O &eMódulo de Descarte&r apaga os itens que você marcar no filtro, assim que entram na mochila (terra, cascalho, pedra). Receita: base do módulo, pérola do Ender, obsidiana e redstone.'
            '&cCuidado:&r o que ele apaga não volta.'
            ''
            'Objetivo: 1 melhoria de descarte.'
        ); item = 'sophisticatedbackpacks:void_upgrade' }
        @{ t = 'Mesa de trabalho na mochila'; depois = 'Base de melhoria'; opcional = $true; d = @(
            'O &eMódulo de Bancada de Trabalho&r coloca uma mesa de trabalho dentro da mochila. Receita: base do módulo, mesa de trabalho, baú e barras de ferro.'
            ''
            'Objetivo: 1 melhoria de mesa de trabalho.'
        ); item = 'sophisticatedbackpacks:crafting_upgrade' }
        @{ t = 'Mochila maior'; depois = 'Mochila'; d = @(
            'A mochila sobe de nível: cobre, ferro, ouro, diamante e netherite. Cada nível tem mais espaço e mais casas de módulo.'
            'A de ferro leva 8 barras de ferro em volta da mochila comum, na mesa de trabalho. Os itens continuam dentro.'
            'A de ouro leva 8 de ouro em volta da de ferro, e a de diamante 8 diamantes em volta da de ouro.'
            ''
            'Objetivo: 1 mochila de ferro.'
        ); item = 'sophisticatedbackpacks:iron_backpack'; p = 'minecraft:gold_ingot'; n = 4 }
        @{ t = 'Mochila de diamante'; depois = 'Mochila maior'; marco = $true; sub = 'Nível máximo'; d = @(
            'A mochila de diamante tem muito espaço. Ela sai da de ouro com 8 diamantes em volta. A de netherite vem da de diamante na mesa de ferraria.'
            'Dica: o &eMódulo de Empilhamento&r faz cada casa guardar mais itens por pilha (base do módulo e 8 blocos de ferro).'
            ''
            'Objetivo: 1 mochila de diamante.'
        ); item = 'sophisticatedbackpacks:diamond_backpack' }
        @{ t = 'Baú que cresce'; marco = $true; depois = 'Arrumar o inventário'; sub = 'Sophisticated Storage'; d = @(
            'Os &ebaús e barris&r do Sophisticated Storage aceitam módulos como a mochila (coleta, filtro, compactação).'
            'Para subir de nível, faça a &eAtualização de Nível Básico para Ferro&r (8 barras de ferro e 1 alavanca) e clique com ela no baú colocado. Os itens continuam dentro.'
            ''
            'Objetivo: 1 baú do Sophisticated Storage.'
        ); item = 'sophisticatedstorage:chest'; p = 'sophisticatedstorage:basic_to_iron_tier_upgrade' }
        @{ t = 'Barril de um item só'; depois = 'Baú que cresce'; opcional = $true; sub = 'Gaveta'; d = @(
            'O &eBarril Limitado&r mostra na frente o que tem dentro e guarda poucos tipos de item. Aperte &eR&r no barril para ver a receita e &eU&r para ver as versões.'
            ''
            'Objetivo: 1 barril limitado.'
        ); item = 'sophisticatedstorage:limited_barrel_1' }
        @{ t = 'Mudar o baú de lugar'; depois = 'Baú que cresce'; opcional = $true; d = @(
            'A &eFita de Empacotamento&r (1 bola de gosma e 1 papel) serve para levar um baú ou barril com os itens dentro. Ela tem usos limitados: passe o mouse sobre ela para ver.'
            'Outra opção é o &eCarry On&r: mãos vazias, Shift e botão direito no baú.'
            ''
            'Objetivo: 1 fita de empacotar.'
        ); item = 'sophisticatedstorage:packing_tape' }
        @{ t = 'Baú de ferro'; marco = $true; depois = 'Arrumar o inventário'; sub = 'Iron Chests'; d = @(
            'O &eIron Chests&r tem baús maiores: cobre, ferro, ouro, diamante, cristal e obsidiana.'
            'O de cobre leva 8 barras de cobre em volta de um baú de madeira. O de ferro leva 4 barras de ferro e 4 vidros em volta do baú de cobre.'
            'Aperte &eR&r no baú para ver as receitas dos outros níveis.'
            ''
            'Objetivo: 1 baú de ferro.'
        ); item = 'ironchest:iron_chest' }
        @{ t = 'Terminal de itens'; depois = 'Arrumar o inventário'; marco = $true; sub = 'Tom''s Simple Storage'; d = @(
            'Muitos baús? O &eTerminal de Armazenamento&r mostra &atodos os itens dos baús ligados&r em uma tela só, com busca.'
            'Como montar: um &eConector de Inventário&r encostado nos baús, ligado por &eCabos de Inventário&r até o terminal. Aperte &eR&r em cada um para ver as receitas.'
            'Digite o nome na busca e tire o que quiser, sem abrir baú por baú.'
            ''
            'Objetivo: 1 terminal de itens.'
        ); item = 'toms_storage:storage_terminal'; p = 'toms_storage:inventory_cable'; n = 16 }
        @{ t = 'Conector de inventário'; depois = 'Terminal de itens'; d = @(
            'O &eConector de Inventário&r é o coração da rede: os baús ligados a ele, ou aos cabos dele, aparecem no terminal. Receita: 4 tábuas, 2 baús, 1 comparador, 1 diamante e 1 pérola do Ender (aperte &eR&r).'
            ''
            'Objetivo: 1 conector de inventário.'
        ); item = 'toms_storage:inventory_connector' }
        @{ t = 'Terminal com mesa'; depois = 'Terminal de itens'; d = @(
            'O &eTerminal de Criação&r junta o terminal com uma mesa de trabalho. Receita: terminal de armazenamento, 4 diamantes e 4 mesas de trabalho (aperte &eR&r).'
            ''
            'Objetivo: 1 terminal de criação.'
        ); item = 'toms_storage:crafting_terminal' }
        @{ t = 'Terminal sem fio'; depois = 'Terminal de itens'; opcional = $true; d = @(
            'O &eTerminal Sem Fio&r aumenta o alcance para abrir o terminal da rede. Passe o mouse sobre ele para ver o alcance.'
            'A tecla &eAlt + B&r abre o terminal. A versão avançada se liga a um terminal com Shift e botão direito nele.'
            ''
            'Objetivo: 1 terminal sem fio.'
        ); item = 'toms_storage:wireless_terminal' }
        @{ t = 'Barril de ferro'; depois = 'Baú que cresce'; d = @(
            'Barris e baús do Sophisticated Storage sobem de nível: cobre, ferro, ouro, diamante e netherita. O barril de ferro leva 8 barras de ferro em volta de um barril comum.'
            ''
            'Objetivo: 1 barril de ferro.'
        ); item = 'sophisticatedstorage:iron_barrel' }
        @{ t = 'Fita de mudança'; depois = 'Baú que cresce'; d = @(
            'A &eFita de Empacotamento&r serve para mudar um baú ou barril de lugar com os itens dentro. Ótimo para mudar de casa. Receita: 1 bola de gosma e 1 papel.'
            ''
            'Objetivo: 1 fita de empacotar.'
        ); item = 'sophisticatedstorage:packing_tape' }
        @{ t = 'Controlador'; depois = 'Barril de ferro'; marco = $true; sub = 'Organiza tudo sozinho'; d = @(
            'O &eControlador de Armazenamento&r junta os baús e barris dentro do alcance dele: coloque itens nele e eles vão para onde cabem. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: 1 controlador.'
        ); item = 'sophisticatedstorage:controller' }
        @{ t = 'Baú de diamante'; depois = 'Baú de ferro'; d = @(
            'Os baús do Iron Chests vão do ferro ao &ediamante&r, depois &ecristal&r e &eobsidiana&r. O de diamante sai do de ouro (aperte &eR&r para ver).'
            ''
            'Objetivo: 1 baú de diamante.'
        ); item = 'ironchest:diamond_chest' }
        @{ t = 'Melhorar baú colocado'; depois = 'Baú de ferro'; d = @(
            'Clique com a melhoria em um baú já colocado: ele sobe de nível sem tirar nada de dentro. A de madeira para ferro leva 8 barras de ferro e 1 tábua.'
            ''
            'Objetivo: 1 melhoria de baú de madeira para ferro.'
        ); item = 'ironchest:wood_to_iron_chest_upgrade' }
    ) }
    @{ t = 'Cozinha e fazenda 1: o básico'; g = 'Começo'; icone = 'farmersdelight:cooking_pot'; sub = 'Comer bem deixa você mais forte'; m = @(
        @{ t = 'Variedade dá vida'; mod = @('cf:277616'); marco = $true; sub = 'Spice of Life'; d = @(
            'Comer sempre a mesma coisa não ajuda. Cada comida &enova&r que você prova pela primeira vez conta para ganhar &acorações extras&r (mod Spice of Life).'
            ''
            'Passe o mouse em uma comida no inventário: o texto diz se você já comeu e se ela ajuda a ganhar corações.'
            ''
            'Segure uma comida para ver na barra de fome quanto ela enche (&eAppleSkin&r).'
            ''
            'Duas receitas com os mesmos ingredientes? Um botão aparece perto do resultado para escolher qual fazer (&ePolymorph&r).'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Diário de comidas'; depois = 'Variedade dá vida'; sub = 'Spice of Life'; d = @(
            'O &eFood Book&r mostra quantas comidas você já provou e quantas faltam para o próximo coração extra.'
            ''
            'Receita: 1 livro e 1 cenoura na mesa de trabalho.'
            ''
            'Objetivo: fazer 1 Food Book.'
        ); item = 'solcarrot:food_book' }
        @{ t = 'Corações extras'; depois = 'Diário de comidas'; mod = @('cf:277616'); marco = $true; sub = 'Mais vida'; d = @(
            'Conforme você prova comidas diferentes, ganha &acorações extras&r de vida. Uma mensagem avisa quando isso acontece.'
            ''
            'Comer a mesma coisa de novo não conta. Abra o Food Book para ver quantas faltam.'
            ''
            'Ganhou o primeiro coração extra? Clique em &aConcluir&r.'
        ) }
        @{ t = 'Estações do ano'; marco = $true; depois = 'Variedade dá vida'; sub = 'Serene Seasons'; d = @(
            'O mundo tem &eprimavera, verão, outono e inverno&r. As plantas só crescem bem em certas estações: passe o mouse na semente para ver quais.'
            ''
            'Truque: um bloco de &evidro&r em cima da plantação (estufa) deixa ela crescer o ano todo.'
            ''
            'O &eCalendário&r mostra a estação. Receita: 1 relógio no meio e 8 papéis em volta.'
            ''
            'Objetivo: fazer 1 Calendário.'
        ); item = 'sereneseasons:calendar'; p = 'minecraft:glass'; n = 16 }
        @{ t = 'Sensor de estação'; depois = 'Estações do ano'; opcional = $true; d = @(
            'O &eSensor de estações&r manda sinal de redstone conforme a estação. Serve para ligar luzes ou máquinas na época certa.'
            ''
            'Receita: precisa de 1 Calendário, 3 vidros, 2 quartzos e 3 lajes de pedra. Aperte &eR&r para ver.'
            ''
            'Objetivo: fazer 1 Sensor de estações.'
        ); item = 'sereneseasons:season_sensor'; p = 'minecraft:redstone'; n = 8 }
        @{ t = 'Faca'; depois = 'Variedade dá vida'; sub = 'Farmer''s Delight'; d = @(
            'A cozinha do &eFarmers Delight&r começa com uma &efaca&r. A mais simples é a &eFaca de sílex&r: na mesa de trabalho, 1 sílex em cima de 1 graveto.'
            ''
            'Quebre &egrama alta&r, trigo maduro ou arroz maduro com a faca para ter chance de ganhar &aPalha&r. Com a mão não cai.'
            ''
            'Aperte &eR&r na faca para ver a receita no JEI.'
            ''
            'Objetivo: fazer 1 Faca de sílex.'
        ); item = 'farmersdelight:flint_knife'; p = 'farmersdelight:straw'; n = 8 }
        @{ t = 'Tábua de corte'; depois = 'Faca'; d = @(
            'Na mesa de trabalho, ponha 2 gravetos na coluna da esquerda e 4 tábuas ao lado (2 por fileira). Sai a &eTábua de corte&r.'
            ''
            'Coloque a tábua no chão, clique com um ingrediente para deixar em cima e clique de novo com a &efaca&r na mão para fatiar carne, peixe e verdura.'
            ''
            'Com um &emachado&r no lugar da faca, um tronco vira tábuas e casca de árvore.'
            ''
            'Objetivo: fazer 1 Tábua de corte.'
        ); item = 'farmersdelight:cutting_board'; p = 'farmersdelight:iron_knife' }
        @{ t = 'Fogão'; depois = 'Variedade dá vida'; d = @(
            'Faça o &eFogão&r na mesa de trabalho: 3 barras de ferro em cima, blocos de tijolos em volta e 1 fogueira embaixo, no meio.'
            ''
            'Ele assa comidas em cima, sem gastar carvão em cada uma. A Panela e a Frigideira funcionam em cima dele.'
            ''
            'Aperte &eR&r no Fogão para ver a receita.'
            ''
            'Objetivo: fazer 1 Fogão.'
        ); item = 'farmersdelight:stove'; p = 'minecraft:coal'; n = 8 }
        @{ t = 'Cozinha'; marco = $true; depois = 'Fogão'; sub = 'A panela'; d = @(
            'A &ePanela&r cozinha vários ingredientes juntos e precisa de calor embaixo dela. Serve o &eFogão&r, a magma ou um caldeirão de lava.'
            ''
            'Para fazer: 1 pá de madeira, 1 balde de água, tijolos e barras de ferro. Aperte &eR&r na Panela para ver o desenho.'
            ''
            'Abra a Panela, ponha os ingredientes e, se a receita pedir, uma tigela ou garrafa no espaço de recipiente.'
            ''
            'Quebrou a Panela com comida dentro? A comida vai junto no item.'
            ''
            'Objetivo: fazer 1 Panela.'
        ); item = 'farmersdelight:cooking_pot'; p = 'minecraft:bowl'; n = 8 }
        @{ t = 'Frigideira'; depois = 'Fogão'; d = @(
            'A &eFrigideira&r frita uma comida por vez. Receita: 4 barras de ferro e 1 tijolo na mesa de trabalho (aperte &eR&r para ver).'
            ''
            'Ela precisa de calor embaixo, como o &eFogão&r. Coloque-a em cima, abra e ponha a comida.'
            ''
            'Objetivo: fazer 1 Frigideira.'
        ); item = 'farmersdelight:skillet'; p = 'farmersdelight:bacon_and_eggs'; n = 2 }
        @{ t = 'Banquete'; depois = 'Cozinha'; opcional = $true; d = @(
            'Alguns pratos grandes viram um &ebloco&r para dividir. O &eFrango recheado&r pede cebola, ovo, pão, 2 cenouras, frango assado, 2 batatas assadas e uma tigela.'
            ''
            'Coloque o bloco na mesa e clique com uma &etigela&r vazia para servir uma porção.'
            ''
            'Aperte &eR&r no item para ver todos os ingredientes.'
            ''
            'Objetivo: fazer 1 Frango recheado.'
        ); item = 'farmersdelight:roast_chicken_block'; p = 'farmersdelight:sweet_berry_cheesecake' }
        @{ t = 'Terra rica'; depois = 'Variedade dá vida'; sub = 'Plantas crescem mais rápido'; d = @(
            'O &eComposto orgânico&r vira &aSolo rico&r quando fica um tempo no chão. Receita: terra, restos de comida e palha, mais farinha de osso (aperte &eR&r para ver a lista).'
            ''
            'O Solo rico dá uma chance de acelerar o que está plantado nele e não vira terra seca se alguém pisar.'
            ''
            'Objetivo: fazer 1 Composto orgânico.'
        ); item = 'farmersdelight:organic_compost'; p = 'farmersdelight:rich_soil'; n = 4 }
        @{ t = 'Colônia de cogumelos'; depois = 'Terra rica'; opcional = $true; d = @(
            'Plante um cogumelo no &eSolo rico&r em lugar escuro: ele pode virar uma &eColônia de cogumelos&r.'
            ''
            'Use a &etesoura&r na colônia para colher sem destruir.'
            ''
            'Não deu certo? Escureça o lugar e aperte &eU&r na colônia no JEI para ver como ela aparece.'
            ''
            'Objetivo: ter 1 Colônia de cogumelos marrons.'
        ); item = 'farmersdelight:brown_mushroom_colony'; p = 'farmersdelight:red_mushroom_colony' }
        @{ t = 'Arroz e tomate'; depois = 'Faca'; sub = 'Plantas diferentes'; d = @(
            'O &eArroz&r se planta na terra &edebaixo de água rasa&r: ponha a semente no fundo de um espaço com 1 bloco de água.'
            ''
            'Colha quando estiver crescido e ganhe também palha com a faca.'
            ''
            'Objetivo: 4 Arroz.'
        ); item = 'farmersdelight:rice'; q = 4; p = 'farmersdelight:rope'; n = 8 }
        @{ t = 'Tomate na corda'; depois = 'Arroz e tomate'; d = @(
            'O &eTomate&r cresce em &eCorda&r: pendure a corda em cima do pé e o tomate sobe por ela.'
            ''
            'Corda: 2 palhas na mesa de trabalho, uma em cima da outra, dão 4 cordas. Ponha em cima da muda.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Cozinha montada'; marco = $true; depois = 'Cozinha'; sub = 'Cooking for Blockheads'; d = @(
            'A &eMesa de Culinária&r (Cooking for Blockheads) mostra tudo o que dá para cozinhar com o que há nos blocos da cozinha ao redor.'
            ''
            'Receita: 3 pedras, terracotta e o livro &eCulinária para Quadradões II&r no meio. Aperte &eR&r para ver.'
            ''
            'Encoste a &eGeladeira&r, Bancadas e o resto na Mesa. Para longe ou em cantos, use o &eConector de Cozinha&r e o &ePiso de Cozinha&r.'
            ''
            'Abra a Mesa, clique em um prato para ver a receita e clique de novo para fazer.'
            ''
            'Objetivo: fazer 1 Mesa de Culinária.'
        ); item = 'cookingforblockheads:cooking_table'; p = 'cookingforblockheads:white_fridge' }
        @{ t = 'Água e leite sem fim'; depois = 'Cozinha montada'; d = @(
            'A &ePia&r ligada à cozinha fornece água para as receitas. Receita: balde de água, terracotta e barras de ferro (aperte &eR&r).'
            ''
            'Para leite, faça uma &eJarra de Leite&r: vidro, tábua e 1 balde de leite.'
            ''
            'Ideia: coloque a Jarra no chão, ponha uma vaca em cima e derrube uma bigorna nela. Vira &eVaca em um pote&r, que gera leite devagar.'
            ''
            'Objetivo: fazer 1 Pia.'
        ); item = 'cookingforblockheads:sink'; p = 'cookingforblockheads:milk_jar' }
        @{ t = 'Melhorias da geladeira'; depois = 'Cozinha montada'; opcional = $true; d = @(
            'A &eUnidade de Gelo&r dá neve e gelo para as receitas. Ela é uma melhoria: ponha na Geladeira da cozinha.'
            ''
            'Receita: 3 bolas de neve, 2 barras de ferro e 1 comparador.'
            ''
            'Veja as outras melhorias com &eU&r no item (a Unidade de Aquecimento esquenta o forno com energia).'
            ''
            'Objetivo: fazer 1 Unidade de Gelo.'
        ); item = 'cookingforblockheads:ice_unit'; p = 'cookingforblockheads:heating_unit' }
    ) }
    @{ t = 'Cozinha e fazenda 2: receitas e armários'; g = 'Começo'; icone = 'culturaldelights:vat'; sub = 'Comidas do mundo, armários e vasos'; m = @(
        @{ t = 'Frutas do mundo'; marco = $true; sub = 'Croptopia'; d = @(
            'O &eCroptopia&r espalha frutas, verduras e árvores frutíferas pelos biomas. Coloque a fruta na mesa de trabalho para fazer a muda.'
            ''
            'O &eSalt&r (sal) aparece em muitas receitas. Para fazer: derreta uma &eWater Bottle&r do Croptopia no forno ou no defumador.'
            ''
            'Não achou a garrafa? Aperte &eR&r no Salt e siga a receita no JEI.'
            ''
            'Objetivo: 4 Salt.'
        ); item = 'croptopia:salt'; q = 4; p = 'croptopia:cooking_pot' }
        @{ t = 'Livro do Croptopia'; depois = 'Cozinha e fazenda 1: o básico > Variedade dá vida'; opcional = $true; sub = 'Tutorial do mod'; d = @(
            'O &eguia do Croptopia&r lista as plantações novas, onde achar cada semente e as receitas.'
            ''
            'Pegue o seu como prêmio desta missão. Para fazer outro: mesa de trabalho com 3 plantações e 1 livro.'
            ''
            'Clique em &aConcluir&r.'
        ); p = 'croptopia:guide' }
        @{ t = 'Utensílios que não quebram'; depois = 'Frutas do mundo'; sub = 'Croptopia'; d = @(
            'O Croptopia cozinha na &emesa de trabalho&r com utensílios: Mortar and Pestle, Frying Pan, Cooking Pot, Food Press e outros.'
            ''
            'O &eMortar and Pestle&r é o mais simples: 1 tigela com 1 graveto em cima. Aperte &eR&r nos outros para ver as receitas.'
            ''
            'Objetivo: fazer 1 Mortar and Pestle.'
        ); item = 'croptopia:mortar_and_pestle'; p = 'croptopia:frying_pan' }
        @{ t = 'Prensa de comida'; depois = 'Utensílios que não quebram'; d = @(
            'A &eAll Purpose Food Press&r do Croptopia faz óleo, suco e massa. Receita: 1 funil no meio e 1 pistão em cima e embaixo.'
            ''
            'Objetivo: fazer 1 All Purpose Food Press.'
        ); item = 'croptopia:food_press' }
        @{ t = 'Queijo'; depois = 'Prensa de comida'; opcional = $true; d = @(
            'O &eCheese&r entra em pizza e outras receitas. Na mesa de trabalho: 1 Cooking Pot do Croptopia, 1 leite e 1 sal (Salt).'
            ''
            'Aperte &eR&r no queijo para ver o que mais pode ser usado.'
            ''
            'Objetivo: 4 Cheese.'
        ); item = 'croptopia:cheese'; q = 4 }
        @{ t = 'Pizza'; depois = 'Queijo'; opcional = $true; d = @(
            'Uma das comidas que mais enchem. Na mesa de trabalho: massa, queijo, tomate e a Frying Pan do Croptopia.'
            ''
            'Se faltar massa, aperte &eR&r na Pizza e siga a receita no JEI.'
            ''
            'Objetivo: fazer 1 Pizza.'
        ); item = 'croptopia:pizza'; p = 'croptopia:cheese'; n = 4 }
        @{ t = 'Comida do mundo todo'; depois = 'Cozinha e fazenda 1: o básico > Variedade dá vida'; sub = 'Cultural Delights'; d = @(
            'O &eCultural Delights&r traz milho, pepino, berinjela e abacate, achados em vários biomas.'
            ''
            'O &eTonel&r tem 3 modos conforme o calor embaixo: fermentar (normal), destilar (quente) e esfriar (frio). Aperte &eU&r no Tonel para ver as receitas.'
            ''
            'Receita do Tonel: barras de ferro, lajes e tábuas de madeira e 1 favo de mel (aperte &eR&r).'
            ''
            'Objetivo: fazer 1 Tonel.'
        ); item = 'culturaldelights:vat'; p = 'culturaldelights:corn_cob'; n = 4 }
        @{ t = 'Comida de viagem'; depois = 'Cozinha e fazenda 1: o básico > Cozinha'; opcional = $true; sub = 'Ocean''s, End''s e Twilight Delight'; d = @(
            'Explorar libera pratos novos de vários mods:'
            ''
            '&eOceans Delight&r: pratos do mar, como lula.'
            ''
            '&eEnds Delight&r: pratos do End.'
            ''
            '&eTwilight Delight&r: comidas da Twilight Forest.'
            ''
            'Aperte &eR&r em um prato no JEI para ver os ingredientes e o fogo (Panela, Fogão).'
            ''
            'Objetivo: ter 1 Squid Rings.'
        ); item = 'oceansdelight:squid_rings' }
        @{ t = 'Armários de cozinha'; depois = 'Cozinha e fazenda 1: o básico > Cozinha'; opcional = $true; sub = 'Storage Delight'; d = @(
            'Gavetas, armários com porta de vidro e estantes do &eStorage Delight&r, em todas as madeiras.'
            ''
            'Para o armário com portas de vidro: lajes de madeira em volta, 1 alçapão no meio e vidraças dos lados.'
            ''
            'Objetivo: fazer 1 Gaveta de Carvalho.'
        ); item = 'storagedelight:oak_drawer'; p = 'storagedelight:oak_cabinet_with_glass_doors'; n = 2 }
        @{ t = 'Balcão e torradeira'; depois = 'Cozinha e fazenda 1: o básico > Cozinha montada'; d = @(
            'A &eBancada de Cozinha&r guarda ingredientes e conta como parte da cozinha.'
            ''
            'Receita: 3 pedras em cima, 1 baú de madeira e terracotta em volta (aperte &eR&r).'
            ''
            'Objetivo: fazer 1 Bancada de Cozinha.'
        ); item = 'cookingforblockheads:counter'; p = 'cookingforblockheads:toaster' }
        @{ t = 'Torradeira'; depois = 'Balcão e torradeira'; opcional = $true; d = @(
            'A &eTorradeira&r transforma pão em torrada.'
            ''
            'Receita: ferro, 1 alçapão de ferro, 1 balde de lava e 1 botão de pedra. Aperte &eR&r para ver o desenho.'
            ''
            'Objetivo: fazer 1 Torradeira.'
        ); item = 'cookingforblockheads:toaster' }
        @{ t = 'Porta-temperos'; depois = 'Balcão e torradeira'; opcional = $true; d = @(
            'O &ePorta-temperos&r guarda temperos e ingredientes ao alcance da cozinha.'
            ''
            'Receita: 2 lajes de madeira lado a lado.'
            ''
            'Objetivo: fazer 1 Porta-temperos.'
        ); item = 'cookingforblockheads:spice_rack' }
        @{ t = 'Gavetas'; depois = 'Armários de cozinha'; d = @(
            'As &eGavetas&r do Storage Delight guardam itens e enfeitam a cozinha. Cada madeira tem a sua.'
            ''
            'Receita da com porta: 5 lajes e 4 alçapões de carvalho (aperte &eR&r para ver o desenho).'
            ''
            'Objetivo: fazer 1 Gaveta de Carvalho com Porta.'
        ); item = 'storagedelight:oak_drawer_with_door' }
        @{ t = 'Estante com porta'; depois = 'Gavetas'; opcional = $true; d = @(
            'Estantes e armários com porta para o escritório e a biblioteca.'
            ''
            'Receita: uma estante de livros, 1 alçapão e lajes de carvalho em volta (aperte &eR&r).'
            ''
            'Objetivo: fazer 1 Estante de Livros de Carvalho com Porta.'
        ); item = 'storagedelight:oak_bookshelf_with_door' }
        @{ t = 'Cortadora do Create'; depois = 'Cozinha e fazenda 1: o básico > Tábua de corte'; opcional = $true; sub = 'Slice and Dice'; d = @(
            'O &eFatiador&r (Slicer) faz o trabalho da tábua de corte usando a rotação do Create. Receita: engrenagem, caixa de andesito e mesa giratória (aperte &eR&r).'
            ''
            'Dê a ele uma &efaca&r clicando com o botão direito. Segure &eW&r em cima do bloco para ver o tutorial (Ponder).'
            ''
            'Objetivo: fazer 1 Fatiador.'
        ); item = 'sliceanddice:slicer'; p = 'sliceanddice:sprinkler'; n = 2 }
        @{ t = 'Aspersor'; depois = 'Cortadora do Create'; opcional = $true; sub = 'Slice and Dice'; d = @(
            'O &eAspersor&r fica embaixo de um cano com líquido e espalha esse líquido em volta. Com água, molha a plantação.'
            ''
            'Segure &eW&r no Aspersor para ver o tutorial.'
            ''
            'Receita: barras de ferro e 4 placas de cobre com um cano de fluido (aperte &eR&r).'
            ''
            'Objetivo: fazer 1 Aspersor.'
        ); item = 'sliceanddice:sprinkler' }
        @{ t = 'Cozinha automática'; depois = 'Cortadora do Create'; mod = @('create-central-kitchen'); opcional = $true; sub = 'Create: Central Kitchen'; d = @(
            'O &eCreate: Central Kitchen&r deixa as máquinas do Create ajudarem na cozinha, como braço mecânico e depositante em volta das panelas do Farmers Delight.'
            ''
            'Veja os itens do mod no JEI (aperte &eU&r em uma panela). Se o item tiver tutorial, segure &eW&r para ver.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Vaso de planta'; depois = 'Cozinha e fazenda 1: o básico > Terra rica'; sub = 'Botany Pots'; d = @(
            'O &eVaso de Botânica&r planta lavoura e até árvore em &aum bloco só&r, sem precisar de água do lado.'
            ''
            'Coloque o vaso, clique com terra (areia para cacto) e depois com a semente. Quando crescer, clique para colher.'
            ''
            'Receita: 5 terracotta em volta de 1 vaso de flor (aperte &eR&r para ver o desenho).'
            ''
            'Objetivo: fazer 1 Vaso de Botânica.'
        ); item = 'botanypots:terracotta_botany_pot'; p = 'farmersdelight:rich_soil'; n = 2 }
        @{ t = 'Vaso que colhe sozinho'; marco = $true; depois = 'Vaso de planta'; sub = 'Botany Pots'; d = @(
            'O &eVaso de Botânica com Funil&r joga a colheita para um baú colocado embaixo ou ao lado.'
            ''
            'Para fazer: 1 Vaso de Botânica e 1 funil, juntos na mesa de trabalho.'
            ''
            'Dez vasos assim em cima de baús viram uma fazenda que não precisa de você.'
            ''
            'Objetivo: fazer 1 Vaso de Botânica com Funil.'
        ); item = 'botanypots:terracotta_hopper_botany_pot'; p = 'minecraft:hopper'; n = 2 }
        @{ t = 'Vaso bonito'; depois = 'Vaso de planta'; opcional = $true; d = @(
            'O Vaso de Botânica existe em &etijolos&r, pedra, deepslate e outros materiais.'
            ''
            'Troque o terracotta da receita por tijolos (aperte &eR&r para ver o desenho).'
            ''
            'Objetivo: fazer 1 Vaso de Botânica de Tijolos.'
        ); item = 'botanypots:bricks_botany_pot' }
        @{ t = 'Vaso de pedra'; depois = 'Vaso bonito'; opcional = $true; d = @(
            'Faça um Vaso de Botânica de &etijolos de pedra&r com funil para decorar o porão.'
            ''
            'Na mesa de trabalho: o vaso de tijolos de pedra e 1 funil juntos.'
            ''
            'Objetivo: fazer 1 Vaso de Botânica com Funil de Tijolos de Pedra.'
        ); item = 'botanypots:stone_bricks_hopper_botany_pot' }
        @{ t = 'Plantar minério'; depois = 'Vaso de planta'; opcional = $true; sub = 'Mystical Agriculture'; d = @(
            'O &eMystical Agriculture&r planta minério como se fosse trigo.'
            ''
            'Comece com a &eEssência de Inferium&r: ela sai ao fundir o minério de inferium no forno e de outras fontes. Aperte &eU&r no item para ver o caminho todo.'
            ''
            'Objetivo: 8 Essências de Inferium.'
        ); item = 'mysticalagriculture:inferium_essence'; q = 8; p = 'mysticalagriculture:prosperity_seed_base'; n = 2 }
        @{ t = 'Fazendeiros espertos'; depois = 'Cozinha e fazenda 1: o básico > Variedade dá vida'; mod = @('smarter-farmers-farmers-replant'); sub = 'Smarter Farmers'; d = @(
            'O mod &eSmarter Farmers&r deixa os &efazendeiros das vilas&r mais espertos no trabalho com as plantações.'
            ''
            'Visite uma vila e observe um fazendeiro trabalhando.'
            ''
            'Clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Cozinha e fazenda 3: vinho, sushi e pesca'; g = 'Começo'; icone = 'vinery:red_grape_seeds'; sub = 'Vinho, sushi e peixes'; m = @(
        @{ t = 'Uva de vinhedo'; marco = $true; sub = 'Let''s Do Vinery'; d = @(
            'O &eVinery&r traz uvas, maçãs e vinhos.'
            ''
            'Colha uma &eUva Vermelha&r de uma videira e coloque na mesa de trabalho para fazer a muda. Aperte &eR&r na muda para ver a receita.'
            ''
            'Objetivo: 1 Sementes de Uva Vermelha.'
        ); item = 'vinery:red_grape_seeds' }
        @{ t = 'Cacho de uva'; depois = 'Uva de vinhedo'; d = @(
            'Plante as mudas e colha as uvas quando crescerem.'
            ''
            'Objetivo: 8 Uvas Vermelhas.'
        ); item = 'vinery:red_grape'; q = 8 }
        @{ t = 'Parreira'; depois = 'Cacho de uva'; d = @(
            'O &eCaule de Videira&r deixa a uva crescer em altura, como em um vinhedo.'
            ''
            'Receita: 2 troncos de qualquer madeira, um em cima do outro, dão 4 caules.'
            ''
            'Objetivo: fazer 1 Caule de Videira.'
        ); item = 'vinery:grapevine_stem' }
        @{ t = 'Prensa de frutas'; depois = 'Cacho de uva'; d = @(
            'A &ePrensa de Maçã&r amassa a fruta. Receita: 1 alçapão de ferro em cima, 1 barril no meio e gravetos dos lados (aperte &eR&r).'
            ''
            'Coloque a prensa, clique com maçãs para virar purê e depois ferva no Barril de Fermentação.'
            ''
            'Objetivo: fazer 1 Prensa de Maçã.'
        ); item = 'vinery:apple_press' }
        @{ t = 'Suco de maçã'; depois = 'Prensa de frutas'; d = @(
            'O suco sai assim: maçã na Prensa vira purê, e o purê com uma garrafa de vidro vai ao Barril de Fermentação.'
            ''
            'Se não sair, aperte &eR&r no Suco de Maçã para ver a receita.'
            ''
            'Objetivo: fazer 1 Suco de Maçã.'
        ); item = 'vinery:apple_juice' }
        @{ t = 'Barril de fermentação'; depois = 'Prensa de frutas'; d = @(
            'O &eBarril de Fermentação&r transforma suco em vinho. Receita: 1 barril entre 2 gravetos (aperte &eR&r para ver).'
            ''
            'Objetivo: fazer 1 Barril de Fermentação.'
        ); item = 'vinery:fermentation_barrel' }
        @{ t = 'Vinho tinto'; marco = $true; depois = 'Barril de fermentação'; sub = 'Let''s Do Vinery'; d = @(
            'No Barril de Fermentação, ponha suco de uva, 1 açúcar e 1 garrafa de vidro.'
            ''
            'Espere a fermentação e retire o &eVinho Tinto&r. Aperte &eR&r no vinho para ver como fazer o suco de uva.'
            ''
            'Objetivo: fazer 1 Vinho Tinto.'
        ); item = 'vinery:red_wine' }
        @{ t = 'Caixa de vinho'; depois = 'Vinho tinto'; opcional = $true; d = @(
            'A &eCaixa de Vinho&r guarda e enfeita as garrafas.'
            ''
            'Receita: 5 lajes de madeira e 1 vidraça no meio da fileira de cima (aperte &eR&r).'
            ''
            'Objetivo: fazer 1 Caixa de Vinho.'
        ); item = 'vinery:wine_box' }
        @{ t = 'Chapéu de palha'; depois = 'Uva de vinhedo'; opcional = $true; d = @(
            'O &eChapéu de Palha&r do vinicultor. Receita: trigo e 1 lã vermelha (aperte &eR&r).'
            ''
            'Objetivo: fazer 1 Chapéu de Palha.'
        ); item = 'vinery:straw_hat' }
        @{ t = 'Avental de vinicultor'; depois = 'Chapéu de palha'; opcional = $true; d = @(
            'Complete o visual com o &eAvental de Vinicultor&r: 7 lãs vermelhas no formato do avental (aperte &eR&r).'
            ''
            'Objetivo: fazer 1 Avental de Vinicultor.'
        ); item = 'vinery:winemaker_apron' }
        @{ t = 'Arroz para sushi'; depois = 'Cozinha e fazenda 1: o básico > Variedade dá vida'; sub = 'Sushi Go Crafting'; d = @(
            'O &eSushi Go Crafting&r monta sushi peça por peça.'
            ''
            'Plante a semente de arroz e colha &eRice&r. A &eRice Cooker&r (panela de arroz) cozinha o arroz: aperte &eR&r nela para ver como fazer.'
            ''
            'Objetivo: 1 Rice.'
        ); item = 'sushigocrafting:rice' }
        @{ t = 'Tábua de sushi'; depois = 'Arroz para sushi'; d = @(
            'A &eCutting Board&r do Sushi Go Crafting fatia peixe e legumes.'
            ''
            'Receita: 3 troncos embaixo e 3 lajes em cima (aperte &eR&r).'
            ''
            'Objetivo: fazer 1 Cutting Board.'
        ); item = 'sushigocrafting:cutting_board' }
        @{ t = 'Esteira de sushi'; depois = 'Tábua de sushi'; d = @(
            'O &eRoller&r enrola os ingredientes no formato do sushi.'
            ''
            'Receita: 6 bambus e 3 linhas (barbante) no meio (aperte &eR&r para ver o desenho).'
            ''
            'Objetivo: fazer 1 Roller.'
        ); item = 'sushigocrafting:roller' }
        @{ t = 'Oniguiri'; depois = 'Arroz para sushi'; d = @(
            'Um &eOnigiri&r simples de arroz. Aperte &eR&r no item para ver como montar.'
            ''
            'Objetivo: fazer 1 Onigiri.'
        ); item = 'sushigocrafting:onigiri' }
        @{ t = 'Niguiri de salmão'; depois = 'Esteira de sushi'; d = @(
            'Monte um &eSalmon Nigiri&r. Aperte &eR&r no item para ver como montar.'
            ''
            'Objetivo: fazer 1 Salmon Nigiri.'
        ); item = 'sushigocrafting:salmon_nigiri' }
        @{ t = 'Vara de pescador'; depois = 'Cozinha e fazenda 1: o básico > Variedade dá vida'; sub = 'Aquaculture'; d = @(
            'O &eAquaculture&r tem peixes novos, varas melhores e iscas.'
            ''
            'Receita da &eVara de Pesca de Ferro&r: 2 barras de ferro, 1 graveto e 2 linhas (aperte &eR&r para ver o desenho).'
            ''
            'Objetivo: fazer 1 Vara de Pesca de Ferro.'
        ); item = 'aquaculture:iron_fishing_rod' }
        @{ t = 'Minhoca'; depois = 'Vara de pescador'; d = @(
            'A &eMinhoca&r é isca. A &eFazenda de Minhocas&r produz minhocas. Receita: cercas, terra e tábuas (aperte &eR&r).'
            ''
            'Objetivo: fazer 1 Fazenda de Minhocas.'
        ); item = 'aquaculture:worm_farm' }
        @{ t = 'Caixa de pesca'; depois = 'Vara de pescador'; d = @(
            'A &eCaixa de apetrechos de pesca&r guarda iscas, anzóis e linhas para trocar na vara.'
            ''
            'Receita: barras de ferro, 1 bloco de ferro, 1 baú e 2 tinturas verdes (aperte &eR&r para ver o desenho).'
            ''
            'Objetivo: fazer 1 Caixa de apetrechos de pesca.'
        ); item = 'aquaculture:tackle_box' }
        @{ t = 'Filé de peixe'; depois = 'Vara de pescador'; d = @(
            'Para tirar &eFilé de Peixe Cru&r, faça uma &efaca de filé&r (existe de madeira, pedra, ferro e outras) e combine com um peixe na mesa de trabalho.'
            ''
            'Aperte &eR&r no Filé de Peixe Cru para ver como.'
            ''
            'Objetivo: 4 Filés de Peixe Cru.'
        ); item = 'aquaculture:fish_fillet_raw'; q = 4 }
        @{ t = 'Netúnio'; depois = 'Caixa de pesca'; opcional = $true; d = @(
            'Pescando, às vezes aparece uma &eRecompensa de Netuno&r. Abra ela para achar barras de netúnio, um metal para ferramentas e armadura.'
            ''
            'Barras também vêm de 9 pepitas na mesa de trabalho.'
            ''
            'Objetivo: 1 Barra de Netúnio.'
        ); item = 'aquaculture:neptunium_ingot' }
    ) }
    @{ t = 'Agricultura mística'; g = 'Começo'; icone = 'mysticalagriculture:inferium_essence'; sub = 'Mystical Agriculture: plantar minério'; m = @(
        @{ t = 'Minério que se planta'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O &eMystical Agriculture&r faz &esementes de recursos&r: ferro, carvão, diamante e até bichos. Elas crescem como trigo e dão o recurso de volta.'
            ''
            'Tudo começa com a &eEssência de Inferium&r. Procure o &eMinério de Inferium&r nas cavernas (de Y -32 a 64) ou mate bichos: eles também soltam essência.'
            ''
            'Aperte &eU&r em uma essência, no JEI, para ver para que ela serve.'
            ''
            'Objetivo: 16 Essências de Inferium.'
        ); item = 'mysticalagriculture:inferium_essence'; q = 16; p = 'mysticalagriculture:inferium_essence'; n = 16 }
        @{ t = 'Livro da agricultura'; depois = 'Minério que se planta'; opcional = $true; sub = 'Tutorial do mod'; d = @(
            'O &eguia do Mystical Agriculture&r mostra as sementes, as essências, as máquinas e como subir de nível.'
            ''
            'Pegue o seu como prêmio desta missão e clique com o botão direito para abrir.'
            ''
            'Clique em &aConcluir&r.'
        ); p = 'patchouli:guide_book'; livro = 'mysticalagriculture:guide' }
        @{ t = 'Prosperidade'; depois = 'Minério que se planta'; d = @(
            'O &eMinério de Prosperidade&r fica fundo, de Y -60 a 24. Ele solta &eFragmentos de Prosperidade&r.'
            ''
            'Na mesa de trabalho, 4 fragmentos em cruz em volta de uma semente de trigo fazem a &eBase de Semente de Prosperidade&r, o corpo de toda semente de recurso.'
            ''
            'Objetivo: 8 Fragmentos de Prosperidade.'
        ); item = 'mysticalagriculture:prosperity_shard'; q = 8 }
        @{ t = 'Cristal de infusão'; depois = 'Prosperidade'; marco = $true; sub = 'Subir de nível'; d = @(
            'O &eCristal de Infusão&r faz a essência subir de nível. Aperte &eR&r nele, no JEI, para ver a receita (leva fragmentos, essências e um diamante).'
            ''
            'Para subir: na mesa de trabalho, ponha &e4 essências do mesmo nível&r em cruz (cima, baixo e lados) e o cristal no meio. Sai 1 essência do nível seguinte.'
            ''
            'Os níveis: &eInferium&r, &ePrudentium&r, &eTertium&r, &eImperium&r e &eSupremium&r.'
            ''
            'O cristal comum gasta com o uso. O &eCristal de Infusão Mestre&r, mais tarde, tem durabilidade infinita.'
            ''
            'Objetivo: fazer 1 Cristal de Infusão.'
        ); item = 'mysticalagriculture:infusion_crystal' }
        @{ t = 'Altar de infusão'; depois = 'Cristal de infusão'; marco = $true; sub = 'Onde as sementes nascem'; d = @(
            'O &eAltar de Infusão&r é o centro de uma estrutura com &e8 Pedestais de Infusão&r em volta. Aperte &eR&r no altar para ver a receita (pedra, lã vermelha e ouro).'
            ''
            'Ponha o altar no chão: o jogo mostra onde vão os pedestais. Você ganha 8 pedestais de prêmio.'
            ''
            'Ponha o item principal da receita no altar e os ingredientes nos pedestais.'
            ''
            'Objetivo: fazer 1 Altar de Infusão.'
        ); item = 'mysticalagriculture:infusion_altar'; p = 'mysticalagriculture:infusion_pedestal'; n = 8 }
        @{ t = 'Varinha'; depois = 'Altar de infusão'; d = @(
            'A &eVarinha&r liga o altar: com a receita montada, clique com o botão direito no altar. Um sinal de redstone também liga.'
            ''
            'Receita: um graveto, uma pedra e uma Essência de Inferium (aperte &eR&r no item).'
            ''
            'Objetivo: fazer 1 Varinha.'
        ); item = 'mysticalagriculture:wand' }
        @{ t = 'Primeira semente'; depois = 'Varinha'; marco = $true; sub = 'A primeira colheita'; d = @(
            'Comece pela &eSemente de Inferium&r: 8 Essências de Inferium em volta de 1 semente de trigo, na mesa de trabalho. Ela dá mais essência.'
            ''
            'Para uma semente de recurso (ferro, carvão), aperte &eR&r na semente, no JEI. A receita na mesa leva a Base de Semente de Prosperidade no meio, o material e a essência em volta.'
            ''
            'Plante em terra arada e espere crescer. Colha a planta pronta e a essência do recurso cai.'
            ''
            'Colheu a primeira? Clique em &aConcluir&r.'
        ) }
        @{ t = 'Prudentium'; depois = 'Cristal de infusão'; d = @(
            'O segundo nível de essência. Receita: 4 Essências de Inferium em cruz e um Cristal de Infusão no meio, na mesa de trabalho.'
            ''
            'Sementes melhores pedem essência de nível mais alto. Aperte &eU&r na essência para ver quais.'
            ''
            'Objetivo: 8 Essências de Prudentium.'
        ); item = 'mysticalagriculture:prudentium_essence'; q = 8 }
        @{ t = 'Tertium'; depois = 'Prudentium'; d = @(
            'O terceiro nível. Receita: 4 Essências de Prudentium em cruz e o cristal no meio.'
            ''
            'Objetivo: 8 Essências de Tertium.'
        ); item = 'mysticalagriculture:tertium_essence'; q = 8 }
        @{ t = 'Imperium'; depois = 'Tertium'; d = @(
            'O quarto nível. Receita: 4 Essências de Tertium em cruz e o cristal no meio.'
            ''
            'Objetivo: 8 Essências de Imperium.'
        ); item = 'mysticalagriculture:imperium_essence'; q = 8 }
        @{ t = 'Supremium'; depois = 'Imperium'; marco = $true; d = @(
            'O nível mais alto comum. Receita: 4 Essências de Imperium em cruz e o cristal no meio.'
            ''
            'Com essência de Supremium você faz o &eCristal de Infusão Mestre&r (aperte &eR&r nele). Ele nunca gasta.'
            ''
            'Objetivo: 8 Essências de Supremium.'
        ); item = 'mysticalagriculture:supremium_essence'; q = 8; p = 'mysticalagriculture:master_infusion_crystal' }
        @{ t = 'Terra mística'; depois = 'Prudentium'; d = @(
            'A &eTerra Arada de Inferium&r rende mais. Para fazer, clique com uma Essência de Inferium em uma terra arada, ou junte as duas na mesa de trabalho.'
            ''
            'Plantas na terra arada têm chance de soltar uma segunda semente. A terra do mesmo nível da semente rende ainda mais.'
            ''
            'Objetivo: 4 Terras Aradas de Inferium.'
        ); item = 'mysticalagriculture:inferium_farmland'; q = 4 }
        @{ t = 'Acelerador'; depois = 'Terra mística'; d = @(
            'O &eAcelerador de Crescimento&r faz a planta crescer mais rápido. Ponha ele &eembaixo da terra arada&r, dentro do alcance.'
            ''
            'Dá para empilhar vários. Aperte &eR&r no item, no JEI, para ver a receita.'
            ''
            'Objetivo: fazer 1 Acelerador de Crescimento de Inferium.'
        ); item = 'mysticalagriculture:inferium_growth_accelerator' }
        @{ t = 'Fertilizante místico'; depois = 'Terra mística'; opcional = $true; d = @(
            'O &eFertilizante Místico&r faz uma planta crescer na hora, até as sementes de recurso. Use com clique direito na planta.'
            ''
            'Receita: farinha de osso, Essência de Inferium e um diamante. Sai 4 de cada vez.'
            ''
            'Objetivo: 4 Fertilizantes Místicos.'
        ); item = 'mysticalagriculture:mystical_fertilizer'; q = 4 }
        @{ t = 'Ferramentas de essência'; depois = 'Prudentium'; d = @(
            'A &eFoice&r colhe uma área grande de plantas de uma vez. Quanto maior o nível, maior a área.'
            ''
            'A Foice de Inferium se faz a partir de uma Foice de Diamante, mais Gemas e Lingotes de Inferium (aperte &eR&r no item).'
            ''
            'Objetivo: fazer 1 Foice de Inferium.'
        ); item = 'mysticalagriculture:inferium_sickle' }
        @{ t = 'Mesa de melhorias'; depois = 'Ferramentas de essência'; opcional = $true; d = @(
            'Na &eMesa de Modificações&r você põe &eaumentos&r nas ferramentas e armaduras de essência. Cada ferramenta tem 1 espaço.'
            ''
            'Receita: pedra e Pó de Soulium (aperte &eR&r no item).'
            ''
            'Objetivo: fazer 1 Mesa de Modificações.'
        ); item = 'mysticalagriculture:tinkering_table' }
        @{ t = 'Sementes de bichos'; depois = 'Primeira semente'; sub = 'Almas'; d = @(
            'Sementes de bichos (vaca, zumbi, blaze) pedem &ealmas&r. Mate o bicho com a &eAdaga de Soulium&r tendo um &eFrasco de Almas&r no inventário.'
            ''
            'O soulium vem do &eMinério de Soulium&r, que nasce dentro da &ePedra da Alma&r no Nether. Fundir o minério dá Pó de Soulium.'
            ''
            'Aperte &eR&r no frasco e na adaga, no JEI, para ver as receitas.'
            ''
            'Objetivo: fazer 1 Frasco de Almas.'
        ); item = 'mysticalagriculture:soul_jar'; p = 'mysticalagriculture:soulium_dagger' }
        @{ t = 'Fábrica de essência'; depois = 'Primeira semente'; opcional = $true; d = @(
            'A &eColheitadeira&r colhe as plantas prontas em volta e planta de novo sozinha. Ela funciona com &ecombustível sólido&r (carvão, por exemplo), não com energia.'
            ''
            'O &eReprocessador de Sementes&r transforma semente sobrando em essência. Também usa combustível sólido.'
            ''
            'Os dois levam uma Estrutura de Máquina na receita (aperte &eR&r no item).'
            ''
            'Objetivo: fazer 1 Colheitadeira.'
        ); item = 'mysticalagriculture:harvester' }
        @{ t = 'Supremium desperto'; depois = 'Supremium'; opcional = $true; marco = $true; sub = 'O fim do mod'; d = @(
            'O &eSupremium Desperto&r é o material mais forte do mod. Ele sai do &eAltar do Despertar&r: um altar, 4 pedestais do despertar e 4 receptáculos de essência em volta.'
            ''
            'Receita: um Bloco de Supremium e 4 &ePó Cognitivo&r. O pó cai ao matar o Wither ou o Dragão do End com uma arma de essência encantada com Iluminação Mística.'
            ''
            'Aperte &eR&r no Bloco de Supremium Desperto para ver tudo o que a receita pede. Desfazer o bloco dá 9 essências.'
            ''
            'Objetivo: fazer 1 Essência de Supremium Desperto.'
        ); item = 'mysticalagriculture:awakened_supremium_essence' }
    ) }
    @{ t = 'Construir'; g = 'Começo'; icone = 'mcwroofs:oak_roof'; sub = 'Casas bonitas com móveis de verdade'; m = @(
        @{ t = 'Varinha de construção'; marco = $true; sub = 'Construction Sticks'; d = @(
            'A &evarinha de construção&r coloca vários blocos de uma vez, no lado do prédio que você está olhando. Ela pega os blocos do seu inventário.'
            'Segure a varinha, mire em um bloco e clique com o botão direito. Se você segurar um bloco na outra mão, a varinha usa esse bloco.'
            ''
            'Receita da de madeira: 3 gravetos em diagonal na mesa de trabalho. Aperte &eR&r no item para ver.'
            'As teclas da varinha (desfazer, trocar direção, abrir opções) ficam em &eControles&r, na categoria &eConstruction Sticks&r.'
            ''
            'Objetivo: 1 varinha de madeira.'
        ); item = 'constructionstick:wooden_stick' }
        @{ t = 'Varinha de ferro'; depois = 'Varinha de construção'; sub = 'Mais blocos de uma vez'; d = @(
            'Cada material coloca mais blocos de uma vez e dura mais: madeira, cobre, ferro, diamante e netherita.'
            'A de ferro é igual à de madeira, mas com 1 barra de ferro no lugar de um graveto da ponta, em diagonal (aperte &eR&r para ver).'
            'A tecla &eAlternar restrição&r muda o travamento: horizontal, vertical, norte/sul, leste/oeste ou sem trava.'
            ''
            'Objetivo: 1 varinha de ferro.'
        ); item = 'constructionstick:iron_stick' }
        @{ t = 'Varinha de diamante'; depois = 'Varinha de ferro'; opcional = $true; d = @(
            'A de diamante é a mesma receita, com 1 diamante. Ela coloca ainda mais blocos de uma vez.'
            ''
            'Objetivo: 1 varinha de diamante.'
        ); item = 'constructionstick:diamond_stick' }
        @{ t = 'Melhorias da varinha'; depois = 'Varinha de ferro'; opcional = $true; sub = 'Mesa de ferraria'; d = @(
            'Melhoria é um molde que você junta à varinha na &emesa de ferraria&r. Coloque o molde, a varinha e o item pedido (aperte &eR&r no molde para ver).'
            'O molde de anjo (4 vidros, 2 barras de ouro e 1 pena) deixa colocar blocos no ar. Há também bateria, destruição, troca e inquebrável.'
            'Para alternar entre as melhorias, use a tecla &eAlternar melhoria&r em Controles.'
            ''
            'Objetivo: 1 molde de melhoria de anjo.'
        ); item = 'constructionstick:template_angel' }
        @{ t = 'Telhado de verdade'; marco = $true; depois = 'Varinha de construção'; sub = 'Macaw''s Roofs'; d = @(
            'O &eMacaw''s Roofs&r tem telhados com inclinação, cumeeira e beiral em todas as madeiras e pedras.'
            'Receita do telhado de carvalho: 2 troncos e 1 graveto na mesa de trabalho. No JEI, procure &e@mcwroofs&r para ver todos.'
            'Para mudar o formato de um telhado já colocado, use o martelo do mod: clique com o botão direito no topo do telhado.'
            ''
            'Objetivo: 8 telhados de carvalho.'
        ); item = 'mcwroofs:oak_roof'; q = 8 }
        @{ t = 'Janela'; depois = 'Varinha de construção'; sub = 'Macaw''s Windows'; d = @(
            'Janelas de verdade, venezianas e &ecortinas&r em muitas cores.'
            'A cortina vem de 2 lãs da mesma cor, uma sobre a outra. O varão da cortina se faz com 2 gravetos nas pontas e 1 tronco no meio, em uma fileira.'
            'Aperte &eR&r no item para ver a receita da janela. O martelo de janela muda o formato com clique direito.'
            ''
            'Objetivo: 4 janelas de carvalho.'
        ); item = 'mcwwindows:oak_window'; q = 4 }
        @{ t = 'Porta diferente'; depois = 'Varinha de construção'; sub = 'Macaw''s Doors'; d = @(
            'Portas de celeiro, de vidro, de garagem, de metal e muitas outras.'
            'Cuidado com duas: a porta de garagem rola pelo teto quando abre (coloque só uma no teto) e a porta de metal só abre com redstone.'
            'Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: 1 porta de celeiro.'
        ); item = 'mcwdoors:oak_barn_door' }
        @{ t = 'Cerca bonita'; depois = 'Varinha de construção'; opcional = $true; sub = 'Macaw''s Fences and Walls'; d = @(
            'Cercas de estaca e outros tipos, e muros no mesmo estilo. Algumas cercas dá para empilhar para ficarem mais altas.'
            'Procure &e@mcwfences&r no JEI para ver todas. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: 8 cercas de estacas.'
        ); item = 'mcwfences:oak_picket_fence'; q = 8 }
        @{ t = 'Ponte'; depois = 'Varinha de construção'; opcional = $true; sub = 'Macaw''s Bridges'; d = @(
            'Pontes de corda, de tronco e outras. Em pontes com 2 blocos de largura ou mais, clique com um alicate para abrir uma entrada.'
            'Procure &e@mcwbridges&r no JEI para ver todas.'
            ''
            'Objetivo: 8 pontes de corda.'
        ); item = 'mcwbridges:rope_oak_bridge'; q = 8 }
        @{ t = 'Primeiros móveis'; marco = $true; depois = 'Varinha de construção'; sub = 'Macaw''s Furniture'; d = @(
            'O &eMacaw''s Furniture&r tem mesas, cadeiras, gavetas, guarda-roupas e armários de cozinha em todas as madeiras.'
            'Clique com o botão direito em uma cadeira para sentar. Gavetas e guarda-roupas guardam itens, como um baú.'
            'Aperte &eR&r no móvel para ver a receita. Procure &e@mcwfurnitures&r no JEI.'
            ''
            'Objetivo: 1 cadeira de carvalho.'
        ); item = 'mcwfurnitures:oak_chair' }
        @{ t = 'Casa aconchegante'; depois = 'Primeiros móveis'; sub = 'Handcrafted'; d = @(
            'O &eHandcrafted&r tem sofás, camas bonitas, balcões, prateleiras e almofadas no estilo do Minecraft.'
            'O sofá usa 3 tábuas, 2 lãs e 1 almofada na mesa de trabalho. O martelo (ferro e gravetos) muda a aparência de blocos: clique com ele no bloco.'
            'Aperte &eR&r no sofá para ver a receita.'
            ''
            'Objetivo: 1 sofá de carvalho.'
        ); item = 'handcrafted:oak_couch'; p = 'handcrafted:hammer' }
        @{ t = 'Troféu'; depois = 'Casa aconchegante'; opcional = $true; sub = 'Handcrafted'; d = @(
            'O troféu fica na parede e leva a cabeça de um bicho ou monstro. O de creeper usa 1 cabeça de creeper e 5 pedras.'
            'A cabeça de creeper só cai quando um creeper é morto pela explosão de um creeper carregado.'
            ''
            'Objetivo: 1 troféu de creeper.'
        ); item = 'handcrafted:creeper_trophy' }
        @{ t = 'Móveis que funcionam'; depois = 'Primeiros móveis'; marco = $true; sub = 'Furniture Refurbished'; d = @(
            'O &eFurniture Refurbished&r tem móveis que fazem coisas: geladeira, fogão, pia, TV, computador e caixa de correio.'
            'Primeiro faça a &ebancada&r do mod (pedra de corte, bloco de redstone, tábuas e barra de ferro: aperte &eR&r para ver). Os móveis saem dela.'
            'A geladeira leva 9 barras de ferro, 3 de cobre e 4 de redstone. Aparelhos que pedem energia mostram a mensagem &eRequer energia&r: o mod tem um gerador de eletricidade.'
            ''
            'Objetivo: 1 geladeira.'
        ); item = 'refurbished_furniture:light_fridge' }
        @{ t = 'Correio'; depois = 'Móveis que funcionam'; opcional = $true; sub = 'Furniture Refurbished'; d = @(
            'A caixa de correio leva 8 tábuas e sai da bancada do mod. Coloque, abra e dê um nome a ela.'
            'Para mandar itens, use a &ecaixa postal&r (Post Box) do mod: escolha a caixa de correio de destino pela lista (ou o nome de um jogador com @), coloque os itens e clique em enviar.'
            ''
            'Objetivo: 1 caixa de correio.'
        ); item = 'refurbished_furniture:oak_mail_box' }
        @{ t = 'Pote'; marco = $true; depois = 'Varinha de construção'; sub = 'Supplementaries'; d = @(
            'O &epote&r guarda tigelas, garrafas, baldes, biscoitos e &abichos pequenos&r. Clique no bicho com o pote vazio.'
            'Receita: 7 vidros e 1 laje de madeira, na mesa de trabalho. A laje fica no meio da fileira de cima e os vidros em volta.'
            ''
            'Objetivo: 1 pote.'
        ); item = 'supplementaries:jar' }
        @{ t = 'Placa de direção'; depois = 'Pote'; sub = 'Supplementaries'; d = @(
            'A &eplaca de direção&r (Way Sign) sai de 1 placa comum na mesa de trabalho: uma placa de carvalho vira 2 placas de direção.'
            'Coloque em um poste ou em um bloco. Aperte &eU&r no item no JEI para ver o que dá para fazer com ela.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Corda'; depois = 'Pote'; d = @(
            'A &ecorda&r do Supplementaries sai de 3 linhas de linho (flax), uma em cima da outra, e rende 3 cordas.'
            'Ela serve para subir e descer em buracos fundos: dá para subir e descer pela corda.'
            ''
            'Objetivo: 16 cordas.'
        ); item = 'supplementaries:rope'; q = 16 }
        @{ t = 'Estilingue'; depois = 'Pote'; opcional = $true; sub = 'Supplementaries'; d = @(
            'O &eestilingue&r atira itens: 2 fios, 1 pele de coelho, 1 bola de gosma e 3 gravetos (aperte &eR&r para ver o desenho).'
            'Passe o mouse sobre o estilingue para ler as dicas dele.'
            ''
            'Objetivo: 1 estilingue.'
        ); item = 'supplementaries:slingshot' }
        @{ t = 'Aljava'; depois = 'Pote'; opcional = $true; sub = 'Supplementaries'; d = @(
            'A &ealjava&r guarda vários tipos de flecha. Ela não tem receita: ache em baús de masmorra e de mansão, ou com pilhagens (pillagers).'
            'A tecla da aljava é &eAlt + V&r.'
            ''
            'Objetivo: 1 aljava.'
        ); item = 'supplementaries:quiver' }
        @{ t = 'Globo e enfeites'; depois = 'Pote'; opcional = $true; sub = 'Supplementaries'; d = @(
            'O &eglobo&r é vendido pelo viajante errante. O Supplementaries tem dezenas de blocos: veja com &e@supplementaries&r no JEI.'
            ''
            'Objetivo: 1 globo.'
        ); item = 'supplementaries:globe' }
        @{ t = 'Decoração'; depois = 'Varinha de construção'; sub = 'Beautify'; d = @(
            'O &eBeautify&r tem molduras de quadro, vasos pendurados e muitas plantas decorativas.'
            'A moldura de carvalho usa 2 lajes de carvalho, 1 lã branca e 1 graveto (aperte &eR&r para ver).'
            ''
            'Objetivo: 1 moldura de quadro de carvalho.'
        ); item = 'beautify:oak_picture_frame' }
        @{ t = 'Vaso pendurado'; depois = 'Decoração'; opcional = $true; sub = 'Beautify'; d = @(
            'Faça com 1 corda do Beautify e 1 vaso de flor, um em cima do outro. Pendure no teto, em corda ou no chão, e coloque uma flor dentro.'
            ''
            'Objetivo: 1 vaso pendurado.'
        ); item = 'beautify:hanging_pot' }
        @{ t = 'Móveis do Create'; depois = 'Primeiros móveis'; opcional = $true; sub = 'Create: Interiors'; d = @(
            'Cadeiras e bancos no estilo do Create. Clique com o botão direito para sentar e aperte &eShift esquerdo&r para levantar.'
            'A cadeira de alga usa alga seca, 1 laje de madeira e 1 tábua (aperte &eR&r para ver).'
            ''
            'Objetivo: 1 cadeira de alga.'
        ); item = 'interiors:kelp_chair' }
        @{ t = 'Tapete embaixo de tudo'; mod = @('underlay'); depois = 'Varinha de construção'; opcional = $true; sub = 'Underlay'; d = @(
            'O &eUnderlay&r deixa você pôr tapete, e outros blocos, embaixo de coisas como baús e camas.'
            'Experimente com o tapete na mão: aperte &eR&r e &eU&r no JEI para ver o que aceita.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Cinzel'; marco = $true; depois = 'Varinha de construção'; mod = @('rechiseled'); sub = 'Rechiseled'; d = @(
            'O &eRechiseled&r transforma blocos comuns em muitas variações de desenho. A ferramenta é o &ecinzel&r: 1 barra de ferro e 1 graveto, na mesa de trabalho.'
            'Segure o cinzel, clique com o botão direito e escolha o desenho na tela dele. Há uma opção de texturas conectadas que liga ou desliga.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Ladrilho de pedra'; depois = 'Cinzel'; d = @(
            'Com o cinzel, escolha o desenho de ladrilhos grandes de pedra e faça a laje.'
            'Aperte &eR&r na laje para ver como se obtém.'
            ''
            'Objetivo: 4 lajes de ladrilhos grandes de pedra.'
        ); item = 'rechiseled:stone_big_tiles_slab'; q = 4 }
        @{ t = 'Graveto'; marco = $true; depois = 'Varinha de construção'; sub = 'Twigs'; d = @(
            'O &eTwigs&r espalha gravetos e pedrinhas pelo chão e traz pedras e blocos novos.'
            'Pegue um graveto do chão. Os gravetos e pedrinhas aparecem espalhados pelo mundo.'
            ''
            'Objetivo: 1 graveto.'
        ); item = 'twigs:twig' }
        @{ t = 'Pedrinha'; depois = 'Graveto'; d = @(
            'A &epedrinha&r também fica pelo chão. Pegue com o botão direito.'
            ''
            'Objetivo: 1 pedrinha.'
        ); item = 'twigs:pebble' }
        @{ t = 'Palha de bambu'; depois = 'Graveto'; d = @(
            'A &epalha de bambu&r sai de 4 folhas de bambu em quadrado e rende 2 palhas. Serve para telhado de cabana.'
            ''
            'Objetivo: 8 palhas de bambu.'
        ); item = 'twigs:bamboo_thatch'; q = 8 }
        @{ t = 'Lâmpada do Twigs'; depois = 'Graveto'; d = @(
            'Receita: 1 tocha no meio, 1 carvão embaixo dela e 7 barras de ferro em volta. Aperte &eR&r para ver.'
            ''
            'Objetivo: 1 lâmpada do Twigs.'
        ); item = 'twigs:lamp' }
        @{ t = 'Xisto'; depois = 'Graveto'; d = @(
            'O &existo&r é uma pedra nova que aparece no subsolo, em veios como um minério (até a altura 128, em certos biomas). Cave e procure.'
            ''
            'Objetivo: 8 xistos.'
        ); item = 'twigs:schist'; q = 8 }
    ) }
    @{ t = 'Decorar 1: móveis e interior'; g = 'Começo'; icone = 'mcwfurnitures:oak_wardrobe'; sub = 'Móveis, peças feitas à mão e luminárias'; m = @(
        @{ t = 'Casa com cara de casa'; marco = $true; mod = @('bubblellaneous'); sub = 'Comece por aqui'; d = @(
            'O pack tem &emuitos blocos de decoração&r: móveis, telhados, janelas, portas, pontes, cercas e enfeites.'
            ''
            'Quase tudo sai da &emesa de trabalho&r com madeira, pedra e vidro. Peças de pedra saem do &ecortador de pedras&r.'
            ''
            'No JEI, digite &e@macaw&r, &e@handcrafted&r ou &e@beautify&r para ver cada mod. Aperte &eR&r em um item para ver a receita.'
            ''
            'O &eBubblellaneous&r é diferente: os blocos dele não aparecem no JEI. Jogue uma &efrasco de vidro&r (tecla Q) em cima de uma &emesa de trabalho&r para virar o &eBubble Bench&r. Clique com o botão direito nele para escolher o que fazer (comida, móveis e outros). Se faltar material, o jogo avisa no chat.'
            ''
            'Escolha um ramo deste capítulo e comece. Não precisa fazer tudo.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Móveis'; marco = $true; depois = 'Casa com cara de casa'; sub = 'Macaw''s Furniture'; d = @(
            'O &eMacaw''s Furniture&r tem guarda-roupas, gaveteiros, mesas, cadeiras e balcões. Guarda-roupas e gaveteiros guardam itens.'
            ''
            'Primeiro faça a &ePorta de Armário&r na &emesa de trabalho&r: &e7 gravetos&r, &e1 baú&r e &e1 pepita de ferro&r.'
            ''
            'Depois ponha a porta no meio e &e8 troncos de carvalho&r em volta. Rende 4 &eGuarda-Roupas de Carvalho&r.'
            ''
            'Objetivo: 1 guarda-roupa de carvalho.'
        ); item = 'mcwfurnitures:oak_wardrobe' }
        @{ t = 'Gaveta'; depois = 'Móveis'; d = @(
            'O &eGaveteiro de Carvalho&r guarda itens e serve de criado-mudo.'
            ''
            'Faça antes a &eGaveta de Armário&r na &emesa de trabalho&r: &e4 gravetos&r, &e1 baú&r e &e1 pepita de ferro&r.'
            ''
            'Depois ponha a gaveta no meio e &e8 troncos de carvalho&r em volta. Rende 4.'
            ''
            'Objetivo: 1 gaveta.'
        ); item = 'mcwfurnitures:oak_drawer' }
        @{ t = 'Mesa'; depois = 'Móveis'; d = @(
            'A &eMesa de Carvalho&r fica em cima de uma cerca. Faça antes a &eMesa de Centro de Carvalho&r.'
            ''
            'Na &emesa de trabalho&r: &e1 tronco de carvalho&r em cima de &e1 cerca de carvalho&r faz a mesa de centro.'
            ''
            'Depois ponha a mesa de centro em cima de &e1 cerca de carvalho&r. Pronto, uma mesa.'
            ''
            'Objetivo: 1 mesa.'
        ); item = 'mcwfurnitures:oak_table' }
        @{ t = 'Cadeira'; depois = 'Mesa'; d = @(
            'A &eCadeira de Carvalho&r combina com a mesa.'
            ''
            'Na &emesa de trabalho&r: &e2 troncos de carvalho&r, &e1 laje de carvalho&r e &e2 cercas de carvalho&r. Rende 1. Confira o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 4 cadeiras.'
        ); item = 'mcwfurnitures:oak_chair'; q = 4 }
        @{ t = 'Estante'; depois = 'Móveis'; d = @(
            'A &eEstante de Carvalho&r é uma estante de livros para a sala.'
            ''
            'Na &emesa de trabalho&r: &e6 troncos de carvalho&r em cima e embaixo e &e3 livros&r no meio. Rende 4.'
            ''
            'Objetivo: 1 estante.'
        ); item = 'mcwfurnitures:oak_bookshelf' }
        @{ t = 'Escrivaninha'; depois = 'Móveis'; opcional = $true; d = @(
            'A &eEscrivaninha de Carvalho&r é boa para o escritório.'
            ''
            'Na &emesa de trabalho&r: &e3 troncos de carvalho&r em linha e &e2 cercas de carvalho&r embaixo, nas pontas. Rende 2.'
            ''
            'Objetivo: 1 escrivaninha.'
        ); item = 'mcwfurnitures:oak_desk' }
        @{ t = 'Balcão'; depois = 'Móveis'; d = @(
            'O &eBalcão de Carvalho&r monta a cozinha.'
            ''
            'Na &emesa de trabalho&r: &e1 laje de carvalho&r em cima de &e1 tronco de carvalho&r. Rende 1.'
            ''
            'Objetivo: 4 balcões.'
        ); item = 'mcwfurnitures:oak_counter'; q = 4 }
        @{ t = 'Balcão com gavetas'; depois = 'Balcão'; opcional = $true; d = @(
            'O &eBalcão com Gavetas de Carvalho&r também guarda itens, como o gaveteiro.'
            ''
            'Na &emesa de trabalho&r: &e1 laje de carvalho&r em cima de &e1 Gaveteiro de Carvalho&r.'
            ''
            'Objetivo: 1 balcão com gavetas.'
        ); item = 'mcwfurnitures:oak_drawer_counter' }
        @{ t = 'Mesinha de centro'; depois = 'Mesa'; opcional = $true; d = @(
            'A &eMesa de Centro de Carvalho&r é uma mesa baixa para a sala.'
            ''
            'Na &emesa de trabalho&r: &e1 tronco de carvalho&r em cima de &e1 cerca de carvalho&r.'
            ''
            'Objetivo: 1 mesinha de centro.'
        ); item = 'mcwfurnitures:oak_coffee_table' }
        @{ t = 'Feito à mão'; marco = $true; depois = 'Casa com cara de casa'; sub = 'Handcrafted'; d = @(
            'O &eHandcrafted&r tem móveis com almofada, louças, troféus e enfeites. Clique com o botão direito em um bloco com uma &ealmofada&r na mão para mudar a aparência dele.'
            ''
            'Faça as &ealmofadas&r na &emesa de trabalho&r: &e6 lãs&r da mesma cor e &e3 penas&r. Rende 16.'
            ''
            'Depois, o &eSofá de Carvalho&r: &elã, almofada, lã&r em cima e &e3 tábuas de carvalho&r embaixo. Rende 2.'
            ''
            'Objetivo: 1 sofá de carvalho.'
        ); item = 'handcrafted:oak_couch' }
        @{ t = 'Cama chique'; depois = 'Feito à mão'; d = @(
            'A &eCama Detalhada de Carvalho&r usa almofada e lençol. Clique nela com um lençol para trocar a roupa de cama.'
            ''
            'Faça o &elençol&r com &e3 lãs&r (sem forma, rende 8). Na &emesa de trabalho&r: &e1 almofada&r, &e1 lençol&r, &e2 lãs&r e &e4 tábuas de carvalho&r. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 cama chique.'
        ); item = 'handcrafted:oak_fancy_bed' }
        @{ t = 'Criado-mudo'; depois = 'Feito à mão'; d = @(
            'O &eCriado-Mudo de Carvalho&r vai ao lado da cama.'
            ''
            'Na &emesa de trabalho&r: &e5 tábuas de carvalho&r e &e1 baú&r no meio de baixo. Rende 2.'
            ''
            'Objetivo: 1 criado-mudo.'
        ); item = 'handcrafted:oak_nightstand' }
        @{ t = 'Banco de jantar'; depois = 'Feito à mão'; d = @(
            'O &eBanco de Jantar de Carvalho&r combina com a mesa.'
            ''
            'Na &emesa de trabalho&r: &e3 lajes de carvalho&r em cima e &e2 tábuas de carvalho&r embaixo, nas pontas. Rende 2.'
            ''
            'Objetivo: 1 banco de jantar.'
        ); item = 'handcrafted:oak_dining_bench' }
        @{ t = 'Prateleira'; depois = 'Feito à mão'; d = @(
            'A &ePrateleira de Carvalho&r vai na parede e leva enfeites.'
            ''
            'Na &emesa de trabalho&r: &e6 lajes de carvalho&r, &e2 tábuas de carvalho&r e &e1 baú&r. Rende 2. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 prateleira.'
        ); item = 'handcrafted:oak_shelf' }
        @{ t = 'Coifa'; depois = 'Feito à mão'; d = @(
            'A &eCoifa&r completa a cozinha.'
            ''
            'Faça o &eDuto da Coifa&r na &emesa de trabalho&r: &e6 barras de ferro&r em duas colunas.'
            ''
            'Depois ponha o duto em cima de &e3 barras de ferro&r em linha.'
            ''
            'Objetivo: 1 coifa.'
        ); item = 'handcrafted:kitchen_hood' }
        @{ t = 'Acabamento de pilar'; depois = 'Feito à mão'; opcional = $true; d = @(
            'A &eMoldura de Pilar de Carvalho&r enfeita as colunas.'
            ''
            'Na &emesa de trabalho&r: &e3 tábuas de carvalho&r em coluna. Rende 4.'
            ''
            'Objetivo: 1 acabamento de pilar.'
        ); item = 'handcrafted:oak_pillar_trim' }
        @{ t = 'Vaso dourado'; depois = 'Feito à mão'; opcional = $true; d = @(
            'O &eVaso Largo de Ouro&r é um vaso de enfeite.'
            ''
            'Faça o &eVaso Largo de Terracota&r na &emesa de trabalho&r: &e5 terracotas&r em V. Rende 3.'
            ''
            'Depois junte &e1 bloco de ouro&r e o vaso (sem forma).'
            ''
            'Objetivo: 1 vaso dourado.'
        ); item = 'handcrafted:golden_wide_pot' }
        @{ t = 'Troféu'; depois = 'Feito à mão'; opcional = $true; d = @(
            'O &eTroféu de Raposa&r fica pendurado na parede.'
            ''
            'Na &emesa de trabalho&r: &e8 tábuas&r (qualquer madeira) em volta de &e1 baga doce&r. Rende 1.'
            ''
            'Objetivo: 1 troféu de raposa.'
        ); item = 'handcrafted:fox_trophy' }
        @{ t = 'Luminária'; depois = 'Casa com cara de casa'; sub = 'Beautify'; d = @(
            'O &eBeautify&r tem enfeites para a casa: luminárias, vasos, molduras e livros.'
            ''
            'Para a &eLâmpada de Essência de Glowstone&r, junte &e1 pó de pedra-luminosa&r e &e1 frasco de vidro&r na &emesa de trabalho&r (sem forma).'
            ''
            'Objetivo: 1 luminária de pote.'
        ); item = 'beautify:lamp_jar' }
        @{ t = 'Vaso pendurado'; depois = 'Luminária'; d = @(
            'O &eVaso Pendurado&r fica preso ao teto por uma corda.'
            ''
            'Faça a &ecorda&r na &emesa de trabalho&r: &e3 linhas&r em coluna. Depois ponha a corda em cima de &e1 vaso de flor&r.'
            ''
            'Objetivo: 1 vaso pendurado.'
        ); item = 'beautify:hanging_pot' }
        @{ t = 'Quadro'; depois = 'Luminária'; d = @(
            'A &eMoldura de Carvalho&r é o quadro de parede.'
            ''
            'Na &emesa de trabalho&r: &e2 lajes de carvalho&r, &e1 lã branca&r e &e1 graveto&r. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 moldura de quadro.'
        ); item = 'beautify:oak_picture_frame' }
        @{ t = 'Pilha de livros'; depois = 'Luminária'; opcional = $true; d = @(
            'A &ePilha de Livros&r enfeita estantes e mesas.'
            ''
            'Na &emesa de trabalho&r, junte &e3 livros&r (sem forma).'
            ''
            'Objetivo: 1 pilha de livros.'
        ); item = 'beautify:bookstack' }
        @{ t = 'Treliça'; depois = 'Luminária'; opcional = $true; d = @(
            'A &eTreliça de Carvalho&r é uma grade de madeira de enfeite.'
            ''
            'Na &emesa de trabalho&r: &e4 gravetos&r nos cantos e &e1 tronco de carvalho&r no meio. Rende 4.'
            ''
            'Objetivo: 1 treliça.'
        ); item = 'beautify:oak_trellis' }
    ) }
    @{ t = 'Decorar 2: telhados, janelas e vidros'; g = 'Começo'; icone = 'mcwroofs:oak_roof'; sub = 'Telhados, janelas e vidros conectados'; m = @(
        @{ t = 'Telhado de verdade'; marco = $true; sub = 'Macaw''s Roofs'; d = @(
            'O &eMacaw''s Roofs&r tem telhados em várias formas, de várias madeiras e de pedra.'
            ''
            'Na &emesa de trabalho&r, junte &e2 troncos de carvalho&r e &e1 graveto&r. Rende 2 &eTelhados de Carvalho&r. Aperte &eR&r no item no JEI para ver o desenho.'
            ''
            'Para outra madeira, troque o tronco pelo da madeira que quiser.'
            ''
            'Objetivo: 8 telhados de carvalho.'
        ); item = 'mcwroofs:oak_roof'; q = 8 }
        @{ t = 'Sótão'; depois = 'Telhado de verdade'; d = @(
            'O &eTelhado de Sótão de Carvalho&r tem janela, para o quarto debaixo do telhado.'
            ''
            'Na &emesa de trabalho&r: &e2 troncos de carvalho&r e &e1 vidro&r. Rende 2.'
            ''
            'Objetivo: 1 telhado de sótão.'
        ); item = 'mcwroofs:oak_attic_roof' }
        @{ t = 'Cumeeira'; depois = 'Telhado de verdade'; d = @(
            'O &eTopo de Telhado de Carvalho&r fecha a parte de cima, onde os dois lados do telhado se encontram.'
            ''
            'Na &emesa de trabalho&r, em uma linha: &etronco, graveto, tronco&r. Rende 2.'
            ''
            'Objetivo: 1 cumeeira.'
        ); item = 'mcwroofs:oak_top_roof' }
        @{ t = 'Telhado íngreme'; depois = 'Telhado de verdade'; d = @(
            'O &eTelhado de Base Íngreme de Carvalho&r sobe mais rápido que o comum.'
            ''
            'Na &emesa de trabalho&r: &e4 troncos de carvalho&r e &e1 graveto&r. Rende 4.'
            ''
            'Objetivo: 1 telhado íngreme.'
        ); item = 'mcwroofs:oak_steep_roof' }
        @{ t = 'Beiral'; depois = 'Telhado íngreme'; opcional = $true; d = @(
            'O &eTelhado de Base Inferior de Carvalho&r é uma peça mais baixa, boa para a beirada.'
            ''
            'Na &emesa de trabalho&r: &e4 troncos de carvalho&r e &e1 graveto&r. Rende 4.'
            ''
            'Objetivo: 1 telhado de baixo.'
        ); item = 'mcwroofs:oak_lower_roof' }
        @{ t = 'Íngreme com degrau'; depois = 'Telhado íngreme'; opcional = $true; d = @(
            'O &eTelhado de Topo Íngreme de Carvalho&r combina com o telhado íngreme. Coloque um perto do outro para ver como encaixam.'
            ''
            'Na &emesa de trabalho&r: &e3 troncos de carvalho&r e &e1 graveto&r. Rende 3.'
            ''
            'Objetivo: 1 telhado íngreme com degrau.'
        ); item = 'mcwroofs:oak_upper_steep_roof' }
        @{ t = 'Telhado de tábuas'; depois = 'Telhado de verdade'; opcional = $true; d = @(
            'O &eTelhado de Tábuas de Carvalho&r tem a textura de tábuas.'
            ''
            'Na &emesa de trabalho&r: &e2 tábuas de carvalho&r e &e1 graveto&r. Rende 2.'
            ''
            'Objetivo: 1 telhado de tábuas.'
        ); item = 'mcwroofs:oak_planks_roof' }
        @{ t = 'Telhado de pedra'; depois = 'Telhado de verdade'; d = @(
            'O &eTelhado de Pedra&r serve para castelos e casas mais fortes.'
            ''
            'Ponha &e1 pedra&r no &ecortador de pedras&r e pegue o telhado. Rende 1.'
            ''
            'Objetivo: 1 telhado de pedra.'
        ); item = 'mcwroofs:stone_roof' }
        @{ t = 'Sótão escuro'; depois = 'Sótão'; opcional = $true; d = @(
            'O sótão também existe em outras madeiras. Faça o &eTelhado de Sótão de Carvalho Escuro&r.'
            ''
            'Na &emesa de trabalho&r: &e2 troncos de carvalho escuro&r e &e1 vidro&r. Rende 2.'
            ''
            'Objetivo: 1 sótão de carvalho escuro.'
        ); item = 'mcwroofs:dark_oak_attic_roof' }
        @{ t = 'Sótão de pedra'; depois = 'Telhado de pedra'; opcional = $true; d = @(
            'O &eTelhado de Sótão de Pedra&r é o sótão em pedra.'
            ''
            'Ponha &e1 pedra&r no &ecortador de pedras&r e pegue o telhado. Rende 1.'
            ''
            'Objetivo: 1 sótão de pedra.'
        ); item = 'mcwroofs:stone_attic_roof' }
        @{ t = 'Janela'; marco = $true; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Macaw''s Windows'; d = @(
            'O &eMacaw''s Windows&r tem janelas, persianas, portinholas e parapeitos.'
            ''
            'Primeiro faça a &eBase de Janela&r na &emesa de trabalho&r: &e8 gravetos&r em volta de &e1 vidro&r. Rende 4.'
            ''
            'Depois ponha &e4 bases&r em cruz com &e1 tronco de carvalho&r no meio. Rende 4 &eJanelas Redimensionáveis de Carvalho&r.'
            ''
            'Objetivo: 4 janelas de carvalho.'
        ); item = 'mcwwindows:oak_window'; q = 4 }
        @{ t = 'Janela de quatro'; depois = 'Janela'; d = @(
            'A &eJanela de Quatro Painéis de Carvalho&r tem quatro vidros.'
            ''
            'Junte &e2 Bases de Janela&r para fazer &e2 Bases de Meio Painel&r. Junte 2 delas para fazer &e2 Bases de Quatro Painéis&r (tudo sem forma, na mesa de trabalho).'
            ''
            'Então ponha &e8 bases de quatro painéis&r em volta de &e1 tronco de carvalho&r. Rende 8.'
            ''
            'Objetivo: 1 janela de quatro.'
        ); item = 'mcwwindows:oak_four_window' }
        @{ t = 'Janela de pedra'; depois = 'Janela'; d = @(
            'A &eJanela Redimensionável de Pedra&r tem moldura de pedra.'
            ''
            'Na &emesa de trabalho&r: &e4 Bases de Janela&r em cruz com &e1 pedra&r no meio. Rende 4.'
            ''
            'Objetivo: 1 janela de pedra.'
        ); item = 'mcwwindows:stone_window' }
        @{ t = 'Persiana'; depois = 'Janela'; d = @(
            'As &ePersianas de Carvalho&r abrem e fecham. Veja como se comportam ao clicar nelas depois de colocar.'
            ''
            'Na &emesa de trabalho&r: &e3 lajes de carvalho&r em cima e &e6 gravetos&r embaixo. Rende 3.'
            ''
            'Objetivo: 1 persiana.'
        ); item = 'mcwwindows:oak_blinds' }
        @{ t = 'Veneziana'; depois = 'Persiana'; d = @(
            'A &ePersiana de Carvalho&r (no singular) é a portinhola de janela. Ela tem estado aberto e fechado, como um alçapão.'
            ''
            'Na &emesa de trabalho&r: &e3 alçapões de carvalho&r em coluna. Rende 3.'
            ''
            'Objetivo: 1 veneziana.'
        ); item = 'mcwwindows:oak_shutter' }
        @{ t = 'Seteira'; depois = 'Janela de pedra'; opcional = $true; d = @(
            'A &eSeteira de Tijolos de Pedra&r é a fresta estreita dos castelos.'
            ''
            'Na &emesa de trabalho&r: &e4 tijolos de pedra&r e &e2 lajes de tijolos de pedra&r. Rende 3. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 seteira.'
        ); item = 'mcwwindows:stone_brick_arrow_slit' }
        @{ t = 'Janela gótica'; depois = 'Janela de pedra'; opcional = $true; d = @(
            'A &eJanela Gótica de Tijolos de Pedra&r é boa para igrejas e castelos.'
            ''
            'Na &emesa de trabalho&r: &e4 tijolos de pedra&r em cruz com &e1 vidraça&r no meio. Rende 4.'
            ''
            'Objetivo: 1 janela gótica.'
        ); item = 'mcwwindows:stone_brick_gothic' }
        @{ t = 'Parapeito'; depois = 'Janela'; opcional = $true; d = @(
            'O &eParapeito de Tábuas de Carvalho&r vai embaixo da janela.'
            ''
            'Na &emesa de trabalho&r: &e5 gravetos&r e &e1 tábua de carvalho&r. Rende 5. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 parapeito.'
        ); item = 'mcwwindows:oak_plank_parapet' }
        @{ t = 'Janela de tronco'; depois = 'Janela'; opcional = $true; d = @(
            'A &eJanela Redimensionável de Carvalho Descascado&r usa o tronco descascado.'
            ''
            'Na &emesa de trabalho&r: &e4 Bases de Janela&r em cruz com &e1 tronco de carvalho descascado&r no meio. Rende 4.'
            ''
            'Objetivo: 1 janela de tronco.'
        ); item = 'mcwwindows:stripped_oak_log_window' }
        @{ t = 'Vidro limpo'; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Connected Glass'; d = @(
            'O &eConnected Glass&r tem vidros que se conectam ao vidro vizinho, sem moldura entre eles.'
            ''
            'Primeiro faça o &eVidro Conectado&r: &e4 vidros&r em quadrado na &emesa de trabalho&r. Rende 4.'
            ''
            'Depois &e4 Vidros Conectados&r em quadrado fazem &e4 Vidros Límpidos&r.'
            ''
            'Objetivo: 8 vidros limpos.'
        ); item = 'connectedglass:clear_glass'; q = 8 }
        @{ t = 'Vidro sem borda'; depois = 'Vidro limpo'; d = @(
            'O &eVidro Conectado&r junta com os vizinhos e forma uma janela só.'
            ''
            'Na &emesa de trabalho&r: &e4 vidros&r em quadrado. Rende 4.'
            ''
            'Objetivo: 8 vidros sem borda.'
        ); item = 'connectedglass:borderless_glass'; q = 8 }
        @{ t = 'Vidro arranhado'; depois = 'Vidro limpo'; d = @(
            'O &eVidro Arranhado&r tem riscos na textura.'
            ''
            'Na &emesa de trabalho&r: &e4 Vidros Límpidos&r em quadrado. Rende 4.'
            ''
            'Objetivo: 8 vidros arranhados.'
        ); item = 'connectedglass:scratched_glass'; q = 8 }
        @{ t = 'Painel limpo'; depois = 'Vidro limpo'; d = @(
            'A &eVidraça Límpida&r é a versão fina do vidro.'
            ''
            'Na &emesa de trabalho&r: &e6 Vidros Límpidos&r (duas fileiras de 3). Rende 16.'
            ''
            'Objetivo: 8 painéis de vidro limpo.'
        ); item = 'connectedglass:clear_glass_pane'; q = 8 }
        @{ t = 'Vidro azul conectado'; depois = 'Vidro sem borda'; opcional = $true; d = @(
            'O &eVidro Azul Conectado&r tem cor e também se conecta.'
            ''
            'Na &emesa de trabalho&r: &e4 vidros azuis&r em quadrado. Rende 4. Ou ponha 1 corante azul no meio de 8 Vidros Conectados.'
            ''
            'Objetivo: 8 vidros azuis conectados.'
        ); item = 'connectedglass:borderless_glass_blue'; q = 8 }
    ) }
    @{ t = 'Decorar 3: portas, pontes e gadgets'; g = 'Começo'; icone = 'mcwdoors:oak_cottage_door'; sub = 'Portas, pontes e ferramentas de construção'; m = @(
        @{ t = 'Porta nova'; marco = $true; sub = 'Macaw''s Doors'; d = @(
            'O &eMacaw''s Doors&r tem portas de vários estilos, de várias madeiras. Cada porta usa uma &eestampa&r.'
            ''
            'Faça a &ePorta de Chalé com Estampa&r na &emesa de trabalho&r: &e4 papéis&r em cruz com &e1 porta de abeto&r no meio. Rende 4.'
            ''
            'Depois: &e1 tábua de carvalho&r em cima, &e1 estampa&r no meio e &e1 tábua&r embaixo. Pronto, uma &ePorta de Chalé de Carvalho&r.'
            ''
            'Objetivo: 1 porta de casa de campo.'
        ); item = 'mcwdoors:oak_cottage_door' }
        @{ t = 'Porta de celeiro'; depois = 'Porta nova'; d = @(
            'A &ePorta de Celeiro de Carvalho&r é larga e rústica.'
            ''
            'Na &emesa de trabalho&r: &e2 gravetos&r em cima e &e4 tábuas de carvalho&r embaixo. Rende 2.'
            ''
            'Objetivo: 1 porta de celeiro.'
        ); item = 'mcwdoors:oak_barn_door' }
        @{ t = 'Porta japonesa'; depois = 'Porta nova'; d = @(
            'A &ePorta Shoji de Carvalho&r imita as portas de papel do Japão.'
            ''
            'Na &emesa de trabalho&r: &e4 papéis&r em cima e &e2 tábuas de carvalho&r embaixo. Rende 3.'
            ''
            'Objetivo: 1 porta japonesa.'
        ); item = 'mcwdoors:oak_japanese_door' }
        @{ t = 'Porta moderna'; depois = 'Porta nova'; d = @(
            'A &ePorta Moderna de Carvalho&r tem vidro.'
            ''
            'Na &emesa de trabalho&r: &e4 tábuas de carvalho&r e &e2 vidraças&r. Rende 3. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 porta moderna.'
        ); item = 'mcwdoors:oak_modern_door' }
        @{ t = 'Porta de vidro'; depois = 'Porta de celeiro'; opcional = $true; d = @(
            'A &ePorta de Celeiro Envidraçada de Carvalho&r deixa a luz passar.'
            ''
            'Na &emesa de trabalho&r: &e2 vidraças&r em cima e &e4 tábuas de carvalho&r embaixo. Rende 3.'
            ''
            'Objetivo: 1 porta de vidro.'
        ); item = 'mcwdoors:oak_barn_glass_door' }
        @{ t = 'Porta de praia'; depois = 'Porta nova'; opcional = $true; d = @(
            'A &ePorta de Praia de Carvalho&r é leve, para casa de praia.'
            ''
            'Faça a &ePorta de Praia com Estampa&r como a estampa de chalé, mas com &e1 porta da selva&r no meio de &e4 papéis&r.'
            ''
            'Depois: &e1 tábua&r, &e1 estampa&r e &e1 tábua&r em coluna.'
            ''
            'Objetivo: 1 porta de praia.'
        ); item = 'mcwdoors:oak_beach_door' }
        @{ t = 'Porta de papel'; depois = 'Porta japonesa'; opcional = $true; d = @(
            'A &ePorta de Papel de Carvalho&r é outra porta no estilo japonês.'
            ''
            'Faça a &ePorta de Papel com Estampa&r: &e4 papéis&r em cruz com &e1 porta de bétula&r no meio. Depois: &e1 tábua&r, &e1 estampa&r e &e1 tábua&r em coluna.'
            ''
            'Objetivo: 1 porta de papel.'
        ); item = 'mcwdoors:oak_paper_door' }
        @{ t = 'Porta de quatro painéis'; depois = 'Porta nova'; opcional = $true; d = @(
            'A &ePorta de Quatro Painéis de Carvalho&r é clássica.'
            ''
            'Faça a &ePorta de Quatro Painéis com Estampa&r: &e4 papéis&r em cruz com &e1 porta de carvalho escuro&r no meio. Depois: &e1 tábua&r, &e1 estampa&r e &e1 tábua&r em coluna.'
            ''
            'Objetivo: 1 porta de quatro painéis.'
        ); item = 'mcwdoors:oak_four_panel_door' }
        @{ t = 'Porta escura'; depois = 'Porta moderna'; opcional = $true; d = @(
            'A &ePorta Moderna de Carvalho Escuro&r é a moderna em outra madeira.'
            ''
            'Na &emesa de trabalho&r: &e4 tábuas de carvalho escuro&r e &e2 vidraças&r. Rende 3.'
            ''
            'Objetivo: 1 porta escura.'
        ); item = 'mcwdoors:dark_oak_modern_door' }
        @{ t = 'Ponte'; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Macaw''s Bridges'; d = @(
            'O &eMacaw''s Bridges&r tem pontes de corda, de madeira, de pedra e de ferro. Pontes de corda e de madeira também têm a versão em escada.'
            ''
            'Na &emesa de trabalho&r: &e2 linhas&r nos cantos de cima e &e3 lajes de carvalho&r embaixo. Rende 4 &ePontes de Corda de Carvalho&r.'
            ''
            'Objetivo: 8 pontes de corda.'
        ); item = 'mcwbridges:rope_oak_bridge'; q = 8 }
        @{ t = 'Ponte de tronco'; depois = 'Ponte'; d = @(
            'A &ePonte de Carvalho&r é de madeira, com corrimão de cerca.'
            ''
            'Na &emesa de trabalho&r: &e2 cercas de carvalho&r nos cantos de cima e &e3 lajes de carvalho&r embaixo. Rende 4.'
            ''
            'Objetivo: 1 ponte de tronco.'
        ); item = 'mcwbridges:oak_log_bridge_middle' }
        @{ t = 'Ponte de pedra'; depois = 'Ponte'; d = @(
            'A &ePonte de Tijolos de Pedra&r é mais firme.'
            ''
            'Ponha &e1 tijolo de pedra&r no &ecortador de pedras&r e pegue a ponte. Ou, na mesa de trabalho: &e2 muros de tijolos de pedra&r em cima e &e3 lajes de tijolos de pedra&r embaixo.'
            ''
            'Objetivo: 1 ponte de pedra.'
        ); item = 'mcwbridges:stone_brick_bridge' }
        @{ t = 'Pilar de ponte'; depois = 'Ponte de pedra'; d = @(
            'O &eSuporte de Ponte de Pedra&r segura a ponte por baixo.'
            ''
            'Ponha &e1 tijolo de pedra&r no &ecortador de pedras&r. Ou, na mesa de trabalho: &e1 muro de tijolos de pedra&r no meio, com &e1 tijolo de pedra&r de cada lado.'
            ''
            'Objetivo: 1 pilar de ponte.'
        ); item = 'mcwbridges:stone_bridge_pier' }
        @{ t = 'Escada de ponte'; depois = 'Ponte de pedra'; d = @(
            'As &eEscadas de Ponte de Tijolos de Pedra&r ligam a ponte ao chão.'
            ''
            'Ponha &e1 tijolo de pedra&r no &ecortador de pedras&r. Ou, na mesa de trabalho, faça em forma de escada com &e6 pontes de tijolos de pedra&r.'
            ''
            'Objetivo: 1 escada de ponte.'
        ); item = 'mcwbridges:stone_brick_bridge_stair' }
        @{ t = 'Ponte de ferro'; depois = 'Ponte'; opcional = $true; d = @(
            'A &ePonte de Ferro&r é reforçada.'
            ''
            'Na &emesa de trabalho&r: &e4 pepitas de ferro&r e &e3 lingotes de ferro&r. Rende 1. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 ponte de ferro.'
        ); item = 'mcwbridges:iron_bridge' }
        @{ t = 'Ponte de vidro'; depois = 'Ponte'; opcional = $true; d = @(
            'A &ePonte de Vidro&r deixa ver por baixo.'
            ''
            'Na &emesa de trabalho&r: &e2 vidraças&r nos cantos de cima e &e3 vidros&r embaixo. Rende 4.'
            ''
            'Objetivo: 1 ponte de vidro.'
        ); item = 'mcwbridges:glass_bridge' }
        @{ t = 'Ponte de trilho'; depois = 'Ponte'; opcional = $true; d = @(
            'A &ePonte de Corrimão de Carvalho&r tem corrimão dos dois lados.'
            ''
            'Na &emesa de trabalho&r: &e4 cercas de carvalho&r e &e1 laje de carvalho&r. Rende 4. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 ponte de trilho.'
        ); item = 'mcwbridges:oak_rail_bridge' }
        @{ t = 'Ponte de tijolos'; depois = 'Ponte de pedra'; opcional = $true; d = @(
            'A &ePonte de Tijolos&r usa tijolos comuns.'
            ''
            'Na &emesa de trabalho&r: &e2 muros de tijolos&r nos cantos de cima e &e3 lajes de tijolos&r embaixo. Rende 4.'
            ''
            'Objetivo: 1 ponte de tijolos.'
        ); item = 'mcwbridges:brick_bridge' }
        @{ t = 'Gadget de construção'; marco = $true; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Building Gadgets'; d = @(
            'O &eDispositivo de Construção&r coloca vários blocos de uma vez. Ele precisa de &eenergia (FE)&r: o tooltip mostra &eEnergia: x/y&r.'
            ''
            'Na &emesa de trabalho&r: &e4 lingotes de ferro&r, &e2 diamantes&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r. Veja o desenho com &eR&r no JEI.'
            ''
            'Para usar: carregue com uma máquina de energia, &eShift + botão direito&r em um bloco para escolher o que construir, e botão direito para colocar. O jogo avisa &eGadget sem energia!&r se faltar. Segure &eShift + Y&r para abrir as configurações.'
            ''
            'Objetivo: 1 gadget de construção.'
        ); item = 'buildinggadgets2:gadget_building' }
        @{ t = 'Livro dos gadgets'; depois = 'Gadget de construção'; opcional = $true; sub = 'Tutorial do Building Gadgets'; d = @(
            'O livro tem os capítulos &eGadgets&r, &eModos&r, &eMecânicas&r e &eModelos&r.'
            ''
            'Pegue o livro como prêmio desta missão e clique nele com o botão direito para abrir.'
            ''
            'Clique em &aConcluir&r e pegue o livro de prêmio.'
        ); p = 'patchouli:guide_book'; livro = 'buildinggadgets2:buildinggadgets2book' }
        @{ t = 'Copiar e colar'; depois = 'Gadget de construção'; d = @(
            'O &eDispositivo de Copiar e Colar&r copia uma construção e cola em outro lugar.'
            ''
            'Na &emesa de trabalho&r: &e4 lingotes de ferro&r, &e2 esmeraldas&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r.'
            ''
            'Para usar, no modo &eCopiar&r: botão direito em um canto da construção e &eShift + botão direito&r no canto oposto. Troque para o modo &eColar&r, veja a prévia e clique com o botão direito. Os itens saem do seu inventário.'
            ''
            'Objetivo: 1 gadget de copiar e colar.'
        ); item = 'buildinggadgets2:gadget_copy_paste' }
        @{ t = 'Gadget de destruição'; depois = 'Gadget de construção'; opcional = $true; d = @(
            'O &eDispositivo de Destruição&r apaga uma área de blocos de uma vez, sem devolver itens.'
            ''
            'Na &emesa de trabalho&r: &e4 lingotes de ferro&r, &e2 pérolas de Ender&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r.'
            ''
            'Abra as configurações (&eShift + Y&r) para ajustar a área, depois botão direito em um bloco. Dá para desfazer.'
            ''
            'Objetivo: 1 gadget de destruição.'
        ); item = 'buildinggadgets2:gadget_destruction' }
    ) }
    @{ t = 'Decorar 4: cercas, luzes e festas'; g = 'Começo'; icone = 'mcwfences:oak_picket_fence'; sub = 'Cercas, luzes, caminhos e enfeites de festa'; m = @(
        @{ t = 'Cerca de estacas'; marco = $true; sub = 'Macaw''s Fences and Walls'; d = @(
            'O &eMacaw''s Fences and Walls&r tem cercas, muros e portões de vários estilos.'
            ''
            'Na &emesa de trabalho&r: &e4 troncos de carvalho&r, &e1 tábua de carvalho&r e &e1 graveto&r. Rende 3 &eCercas de Estacas de Carvalho&r. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 8 cercas de estacas.'
        ); item = 'mcwfences:oak_picket_fence'; q = 8 }
        @{ t = 'Paliçada'; depois = 'Cerca de estacas'; d = @(
            'A &eCerca de Paliçada de Carvalho&r é alta e fechada.'
            ''
            'Na &emesa de trabalho&r: &e4 troncos de carvalho&r e &e2 tábuas de carvalho&r. Rende 3.'
            ''
            'Objetivo: 1 paliçada.'
        ); item = 'mcwfences:oak_stockade_fence' }
        @{ t = 'Cerca de cavalo'; depois = 'Cerca de estacas'; d = @(
            'A &eCerca de Cavalos de Carvalho&r tem travessas cruzadas.'
            ''
            'Na &emesa de trabalho&r: &e3 troncos de carvalho&r e &e3 gravetos&r. Rende 3.'
            ''
            'Objetivo: 1 cerca de cavalo.'
        ); item = 'mcwfences:oak_horse_fence' }
        @{ t = 'Cerca de arame'; depois = 'Cerca de estacas'; d = @(
            'A &eCerca de Arame de Carvalho&r leva grade de ferro.'
            ''
            'Na &emesa de trabalho&r: &e4 gravetos&r, &e1 barra de ferro&r e &e1 tronco de carvalho&r. Rende 3.'
            ''
            'Objetivo: 1 cerca de arame.'
        ); item = 'mcwfences:oak_wired_fence' }
        @{ t = 'Portão'; depois = 'Cerca de estacas'; d = @(
            'O &ePortão Curvo de Carvalho&r combina com as cercas.'
            ''
            'Na &emesa de trabalho&r: &e2 troncos de carvalho&r e &e3 tábuas de carvalho&r. Rende 4. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 portão.'
        ); item = 'mcwfences:oak_curved_gate' }
        @{ t = 'Cerca viva'; depois = 'Cerca de estacas'; opcional = $true; d = @(
            'A &eCerca Viva de Carvalho&r é feita de folhas.'
            ''
            'Na &emesa de trabalho&r: &e4 folhas de carvalho&r em quadrado. Rende 4.'
            ''
            'Objetivo: 1 cerca viva.'
        ); item = 'mcwfences:oak_hedge' }
        @{ t = 'Muro de pedra'; depois = 'Cerca de estacas'; opcional = $true; d = @(
            'O &eMuro de Pilares de Pedra&r serve para cercar o terreno.'
            ''
            'Na &emesa de trabalho&r: &e3 tijolos de pedra&r em linha e &e2 pedregulhos&r embaixo, nas pontas. Rende 5.'
            ''
            'Objetivo: 1 muro de pedra.'
        ); item = 'mcwfences:stone_pillar_wall' }
        @{ t = 'Muro com grama'; depois = 'Muro de pedra'; opcional = $true; d = @(
            'O &eMuro de Pedra com Topo de Grama&r tem terra e grama em cima.'
            ''
            'Na &emesa de trabalho&r: &e3 tijolos de pedra&r embaixo, &e1 terra&r no meio de cima e &e2 pedregulhos&r nos cantos de cima. Rende 6.'
            ''
            'Objetivo: 1 muro com grama.'
        ); item = 'mcwfences:stone_grass_topped_wall' }
        @{ t = 'Portão pirâmide'; depois = 'Portão'; opcional = $true; d = @(
            'O &ePortão Pirâmide de Carvalho&r é um portão em forma de pirâmide.'
            ''
            'Na &emesa de trabalho&r: &e4 gravetos&r, &e1 tronco de carvalho&r e &e1 tábua de carvalho&r. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 portão pirâmide.'
        ); item = 'mcwfences:oak_pyramid_gate' }
        @{ t = 'Poste de rua'; marco = $true; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Macaw''s Lights and Lamps'; d = @(
            'O &eMacaw''s Lights and Lamps&r tem postes, lustres, tochas tiki e luminárias de jardim.'
            ''
            'Na &emesa de trabalho&r, em coluna: &e1 lampião&r, &e1 cerca de madeira&r e &e1 muro de tijolos de pedra&r. Rende 3 &ePostes de Luz&r.'
            ''
            'Objetivo: 1 poste de rua clássico.'
        ); item = 'mcwlights:classic_street_lamp' }
        @{ t = 'Tocha tiki'; depois = 'Poste de rua'; d = @(
            'A &eTocha Tiki de Carvalho&r é uma tocha alta de jardim.'
            ''
            'Na &emesa de trabalho&r: &e1 tocha&r em cima de &e1 cerca de carvalho&r. Rende 1.'
            ''
            'Objetivo: 4 tochas tiki.'
        ); item = 'mcwlights:oak_tiki_torch'; q = 4 }
        @{ t = 'Lustre'; depois = 'Poste de rua'; d = @(
            'O &eCandelabro de Ferro&r pendura no teto.'
            ''
            'Na &emesa de trabalho&r: &e4 lingotes de ferro&r, &e2 favos de mel&r e &e2 linhas&r. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 lustre.'
        ); item = 'mcwlights:iron_chandelier' }
        @{ t = 'Ventilador de teto'; depois = 'Lustre'; d = @(
            'O &eVentilador de Teto com Luz de Carvalho&r tem luz.'
            ''
            'Na &emesa de trabalho&r: &e1 pepita de ferro&r, &e2 lingotes de ferro&r, &e1 laje de carvalho&r e &e1 pó de pedra-luminosa&r. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 ventilador de teto.'
        ); item = 'mcwlights:oak_ceiling_fan_light' }
        @{ t = 'Luz de jardim'; depois = 'Poste de rua'; d = @(
            'A &eLuz de Jardim&r ilumina caminhos.'
            ''
            'Na &emesa de trabalho&r: &e3 pepitas de ferro&r, &e1 pó de pedra-luminosa&r e &e1 lingote de ferro&r. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 4 luzes de jardim.'
        ); item = 'mcwlights:garden_light'; q = 4 }
        @{ t = 'Caminho de tábuas'; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Macaw''s Paths and Pavings'; d = @(
            'O &eMacaw''s Paths and Pavings&r tem caminhos e pisos de vários materiais.'
            ''
            'Na &emesa de trabalho&r, ponha &e1 laje de carvalho&r (sem forma). Rende 3 &eCaminhos de Tábuas de Carvalho&r.'
            ''
            'Objetivo: 8 caminhos de tábuas.'
        ); item = 'mcwpaths:oak_planks_path'; q = 8 }
        @{ t = 'Calçamento'; depois = 'Caminho de tábuas'; d = @(
            'O &ePavimento Quadrado de Pedregulho&r é um piso de pedra.'
            ''
            'Ponha &e1 pedregulho&r no &ecortador de pedras&r. Rende 4.'
            ''
            'Objetivo: 8 calçamentos de pedregulho.'
        ); item = 'mcwpaths:cobblestone_square_paving'; q = 8 }
        @{ t = 'Laje de pedra'; depois = 'Caminho de tábuas'; d = @(
            'O &eLadrilho de Pedra&r é um piso de pedra liso.'
            ''
            'Ponha &e1 tijolo de pedra&r no &ecortador de pedras&r.'
            ''
            'Objetivo: 8 lajes de pedra.'
        ); item = 'mcwpaths:stone_flagstone'; q = 8 }
        @{ t = 'Trilha de terra'; depois = 'Caminho de tábuas'; opcional = $true; d = @(
            'O &eBloco de Caminho de Terra&r é um caminho de terra de bloco inteiro.'
            ''
            'Ponha &e1 terra&r no &ecortador de pedras&r.'
            ''
            'Objetivo: 8 trilhas de terra.'
        ); item = 'mcwpaths:dirt_path_block'; q = 8 }
        @{ t = 'Árvore de Natal'; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Macaw''s Holidays'; d = @(
            'O &eMacaw''s Holidays&r tem decoração de Natal, Halloween e outras datas.'
            ''
            'Para a &eBase de Árvore de Natal&r, na &emesa de trabalho&r: &e4 folhas de abeto&r e &e1 tronco de abeto&r. Veja o desenho com &eR&r no JEI.'
            ''
            'Objetivo: 1 base de árvore de Natal.'
        ); item = 'mcwholidays:christmas_tree_base' }
        @{ t = 'Guirlanda'; depois = 'Árvore de Natal'; d = @(
            'O &eFestão&r enfeita paredes e portas.'
            ''
            'Na &emesa de trabalho&r: &e3 folhas de abeto&r em linha. Rende 9.'
            ''
            'Objetivo: 1 guirlanda.'
        ); item = 'mcwholidays:garland' }
        @{ t = 'Abóbora esculpida'; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; d = @(
            'A &eAbóbora Esculpida Amigável&r é uma abóbora de Halloween.'
            ''
            'Na &emesa de trabalho&r: &e8 abóboras&r em volta de &e1 picareta de madeira&r. Rende 8.'
            ''
            'Objetivo: 1 abóbora esculpida.'
        ); item = 'mcwholidays:carved_friendly_pumpkin' }
        @{ t = 'Lápide'; depois = 'Abóbora esculpida'; opcional = $true; d = @(
            'A &eLápide&r enfeita cemitérios e casas assombradas.'
            ''
            'Ponha &e1 pedra&r no &ecortador de pedras&r.'
            ''
            'Objetivo: 1 lápide.'
        ); item = 'mcwholidays:gravestone' }
    ) }
    @{ t = 'Animais'; g = 'Começo'; icone = 'alexsmobs:banana'; sub = 'Bichos novos, pets e dragões'; m = @(
        @{ t = 'Dicionário animal'; marco = $true; sub = 'Alex''s Mobs'; d = @(
            'O pack tem muitos bichos novos. O &eDicionário Animal&r do Alexs Mobs explica cada um: onde vive, o que come e como domesticar.'
            ''
            'Clique com o botão direito com o livro na mão para abrir e escolha o bicho na lista.'
            ''
            'Bicho desconhecido? Mire nele para ver o nome e o mod, ou procure o nome no JEI (aperte &eU&r em um item dele).'
            ''
            'Objetivo: pegar o Dicionário Animal. Aperte &eR&r no livro para ver a receita.'
        ); item = 'alexsmobs:animal_dictionary' }
        @{ t = 'Livro dos dinossauros'; depois = 'Dicionário animal'; opcional = $true; sub = 'Tutorial do Archie''s Dinosaurs'; d = @(
            'O &eGuia do Archie&r mostra cada espécie de dinossauro: onde aparece e o que come.'
            ''
            'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
        ); p = 'ec_ad:guidebook' }
        @{ t = 'Hamster'; depois = 'Dicionário animal'; marco = $true; sub = 'Adorable Hamster Pets'; d = @(
            'Hamsters vivem nos campos. Para domesticar, dê &ePepino Fatiado&r.'
            ''
            'Aperte &eR&r no Pepino Fatiado, no JEI, para ver como fazer.'
            ''
            'O hamster domesticado pode ir para o seu ombro e avisa quando há creeper perto.'
            ''
            'Objetivo: domesticar um hamster.'
        ); conquista = 'adorablehamsterpets:husbandry/tame_hamster'; p = 'adorablehamsterpets:sliced_cucumber'; n = 8 }
        @{ t = 'Livro do hamster'; depois = 'Hamster'; opcional = $true; sub = 'Tutorial do mod'; d = @(
            'O guia do hamster explica o mod: domesticar, comidas, camas e armadura.'
            ''
            'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
        ); p = 'adorablehamsterpets:hamster_guide_book' }
        @{ t = 'Hamster no ombro'; depois = 'Hamster'; opcional = $true; d = @(
            'Com um hamster domesticado, segure um &equeijo&r e clique com o botão direito nele: ele sobe no seu ombro. Queijo é o item padrão de atração.'
            ''
            'Não subiu? Aperte &eU&r no queijo, no JEI, para confirmar o item, e chegue perto do hamster.'
            ''
            'Objetivo: colocar um hamster no ombro.'
        ); conquista = 'adorablehamsterpets:husbandry/shoulder_hamster' }
        @{ t = 'Banana'; depois = 'Dicionário animal'; sub = 'Alex''s Mobs'; d = @(
            'As &eBananas&r caem das &efolhas da selva&r quando você quebra elas. Servem para domesticar macacos e gorilas.'
            ''
            'Quebre folhas de árvores da selva até cair uma banana.'
            ''
            'Objetivo: 4 Bananas.'
        ); item = 'alexsmobs:banana'; q = 4 }
        @{ t = 'Macaco-prego'; depois = 'Banana'; d = @(
            'O &eMacaco-prego&r vive na selva. Dê &ebananas&r para domesticar.'
            ''
            'Domesticado, ele segue, fica parado ou passeia, e pode subir no seu ombro e jogar pedras nos inimigos.'
            ''
            'Objetivo: domesticar um macaco-prego.'
        ); conquista = 'alexsmobs:alexsmobs/tame_capuchin' }
        @{ t = 'Gorila'; depois = 'Banana'; d = @(
            'O &eGorila&r vive em grupos na selva. Dê &ebananas&r para ele ganhar confiança.'
            ''
            'Dando bananas o suficiente, você pode mandar o gorila sentar ou passear, e ele defende você.'
            ''
            'Objetivo: domesticar um gorila.'
        ); conquista = 'alexsmobs:alexsmobs/tame_gorilla' }
        @{ t = 'Urso amigo'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
            'O &eUrso-pardo&r vive em florestas e vira hostil se você chegar perto. Se ele acabou de comer mel (de uma colmeia), fica seguro.'
            ''
            'Depois que ele comeu mel, dê &esalmão&r para ele confiar em você. Isso é perigoso: leve armadura.'
            ''
            'Objetivo: domesticar um urso-pardo.'
        ); conquista = 'alexsmobs:alexsmobs/tame_grizzly_bear' }
        @{ t = 'Elefante'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
            'O &eElefante&r vive na savana. Elefante selvagem com presas &cnão&r pode ser domesticado: só filhotes e elefantes sem presas.'
            ''
            'Dê &eFlores de Acácia&r (raras, caem das acácias). Domesticado, clique nele para montar; com um baú ele carrega itens.'
            ''
            'Objetivo: domesticar um elefante.'
        ); conquista = 'alexsmobs:alexsmobs/tame_elephant' }
        @{ t = 'Águia caçadora'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
            'A &eÁguia-careca&r vive em montanhas com árvores. Para domesticar, use &eÓleo de Peixe&r (Fish Oil).'
            ''
            'Depois faça a &eLuva de Falcoaria&r e segure: ela pega a águia na mão. Soque para soltar; se estiver mirando um bicho, a águia ataca.'
            ''
            'Aperte &eR&r no Óleo de Peixe para ver a receita.'
            ''
            'Objetivo: treinar uma águia-careca.'
        ); conquista = 'alexsmobs:alexsmobs/tame_bald_eagle' }
        @{ t = 'Rede de captura'; depois = 'Dicionário animal'; marco = $true; sub = 'Naturalist'; d = @(
            'O &eNaturalist&r traz bichos realistas: urso, cervo, leão, elefante, cobra, borboleta.'
            ''
            'A &eRede de captura&r pega bichinhos (borboletas, vagalumes, caracóis) para levar para casa. Receita: 4 bambus e 3 linhas (aperte &eR&r para ver o desenho).'
            ''
            'Objetivo: fazer 1 Rede de captura.'
        ); item = 'naturalist:capture_net' }
        @{ t = 'Urso com mel'; depois = 'Rede de captura'; opcional = $true; sub = 'Naturalist'; d = @(
            'Os ursos do Naturalist gostam de mel. Segure um &eFavo de mel&r e clique com o botão direito em um urso.'
            ''
            'Faça isso de perto, mas com cuidado: ursos selvagens podem atacar.'
            ''
            'Objetivo: dar um favo de mel a um urso.'
        ); conquista = 'naturalist:husbandry/feed_bear_honeycomb' }
        @{ t = 'Hipopótamo'; depois = 'Rede de captura'; opcional = $true; sub = 'Naturalist'; d = @(
            'Hipopótamos vivem em rios e pântanos. Segure uma &eMelancia&r e clique com o botão direito em um hipopótamo para dar a ele.'
            ''
            'Objetivo: dar uma melancia a um hipopótamo.'
        ); conquista = 'naturalist:husbandry/feed_hippo_melon' }
        @{ t = 'Golem de cobre'; depois = 'Dicionário animal'; marco = $true; sub = 'Friends and Foes'; d = @(
            'O &eGolem de cobre&r aperta botões de cobre sozinho. Monte no mundo com blocos de cobre e uma abóbora, como o golem de ferro. Aperte &eU&r em um Bloco de Cobre no JEI para ver mais.'
            ''
            'Cuidado: ele enferruja com o tempo.'
            ''
            'Objetivo: criar um golem de cobre.'
        ); conquista = 'friendsandfoes:adventure/summon_copper_golem' }
        @{ t = 'Moobloom'; depois = 'Golem de cobre'; opcional = $true; sub = 'Friends and Foes'; d = @(
            'A &eMoobloom&r é uma vaca com flores nas costas. Use a &etesoura&r nela para pegar flores.'
            ''
            'Objetivo: tosquiar uma moobloom.'
        ); conquista = 'friendsandfoes:husbandry/shear_a_moobloom' }
        @{ t = 'Glare'; depois = 'Golem de cobre'; opcional = $true; sub = 'Friends and Foes'; d = @(
            'O &eGlare&r é um bichinho de musgo que vive em lugares escuros. Dê &eFrutas brilhantes&r (glow berries) para domesticar.'
            ''
            'Procure em cavernas com musgo (cavernas exuberantes).'
            ''
            'Objetivo: domesticar um glare.'
        ); conquista = 'friendsandfoes:husbandry/tame_a_glare' }
        @{ t = 'Gancho'; depois = 'Dicionário animal'; opcional = $true; sub = 'Critters and Companions'; d = @(
            'O &eCritters and Companions&r traz lontras, libélulas, furões e outros bichos.'
            ''
            'O &eGancho de Escalada&r puxa você até onde ele prender. Receita: 4 sedas (Silk) e 1 barra de ferro (aperte &eR&r para ver o desenho).'
            ''
            'Objetivo: fazer 1 Gancho de Escalada.'
        ); item = 'crittersandcompanions:grappling_hook' }
        @{ t = 'Vila dos sapos'; depois = 'Dicionário animal'; opcional = $true; sub = 'Ribbits'; d = @(
            'Nos &epântanos&r existem vilas de sapos (Ribbits).'
            ''
            'Procure uma vila de sapos andando pelo pântano. O mapa e o JEI ajudam a ver onde ela pode estar.'
            ''
            'Objetivo: achar uma vila de sapos.'
        ); estrutura = 'ribbits:ribbit_village' }
        @{ t = 'Troféu de caça'; depois = 'Dicionário animal'; opcional = $true; sub = 'Wilder Nature'; d = @(
            'O &eLets Do Wildernature&r traz bisões, cervos e lobos-vermelhos. O &eTroféu de Cervo&r não tem receita: sai de prêmio de um contrato.'
            ''
            'Faça um &eMural de Recompensas&r (6 tábuas e 2 gravetos; aperte &eR&r) e pegue um contrato nível 3 de cervo com arco. É difícil: precisa caçar 50 cervos com arco.'
            ''
            'Objetivo: ter 1 Troféu de Cervo.'
        ); item = 'wildernature:deer_trophy' }
        @{ t = 'Dinossauros'; mod = @('archies-dinosaurs'); depois = 'Dicionário animal'; opcional = $true; sub = 'Archie''s Dinosaurs'; d = @(
            'Dinossauros vivem soltos pelo mundo, dos herbívoros grandes aos predadores. &cCuidado&r com os carnívoros.'
            ''
            'O Guia do Archie mostra cada espécie.'
            ''
            'Quando vir o primeiro, clique em &aConcluir&r.'
        ) }
        @{ t = 'Ovo de dragão'; depois = 'Dicionário animal'; marco = $true; sub = 'Dragon Mounts'; d = @(
            'Dragões nascem no mundo normal, no Nether e no End.'
            ''
            'Para chocar: coloque o &eOvo de Dragão&r no chão e clique com o botão direito nele. Aperte &eU&r no ovo no JEI para ver de onde ele vem.'
            ''
            'Objetivo: chocar um ovo de dragão.'
        ); conquista = 'dmr:hatch_1_dragon_egg' }
        @{ t = 'Domar um dragão'; depois = 'Ovo de dragão'; marco = $true; sub = 'Dragon Mounts'; d = @(
            'Dragão se doma dando &epeixe&r até aparecerem corações. Depois monte e voe.'
            ''
            'Para chamar o dragão de longe, faça o &eApito de Dragão&r (ferro, tábuas e 1 tintura; aperte &eR&r para ver o desenho). Use o apito para ligar ao dragão e depois para chamar.'
            ''
            'As teclas (Chamar Dragão, Descer, Ataque, Menu de comandos) estão em &eControles&r > Dragon Mounts Remaster.'
            ''
            'Objetivo: domar um dragão.'
        ); conquista = 'dmr:tame_dragon'; p = 'minecraft:saddle' }
    ) }
    @{ t = 'Bichos em um bloco'; g = 'Começo'; icone = 'easy_villagers:iron_farm'; sub = 'Aldeões, golens e fazendas sem bicho solto'; m = @(
        @{ t = 'Fazenda sem bagunça'; marco = $true; sub = 'Leia antes'; mod = @('easy-villagers', 'easy-mob-farm'); d = @(
            'Fazendas de bicho normais precisam de muito espaço e deixam o servidor lento.'
            ''
            'Aqui o bicho fica &edentro de um bloco&r: o aldeão vira item e vai para blocos de trabalho, o golem de ferro vira uma fazenda em um bloco e os outros bichos viram cartões que rendem drops em uma máquina.'
            ''
            'Em qualquer item, &eR&r mostra a receita e &eU&r mostra para que ele serve.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Aldeão no bolso'; depois = 'Fazenda sem bagunça'; marco = $true; sub = 'Easy Villagers'; d = @(
            'Agache (&eShift&r) e clique com o botão direito em um &ealdeão&r para pegar ele como item.'
            ''
            'Se não funcionar, veja a tecla &ePegar&r em &eOpções > Controles > Easy Villagers&r.'
            ''
            'Para soltar, clique com o botão direito no chão.'
            ''
            'Objetivo: pegar um aldeão.'
        ); item = 'easy_villagers:villager' }
        @{ t = 'Troca segura'; depois = 'Aldeão no bolso'; d = @(
            'O bloco &eComerciante&r guarda o aldeão para você trocar com ele a qualquer hora, sem o aldeão andar por aí.'
            ''
            'Receita: 5 painéis de vidro, 3 lingotes de ferro e 1 pó de redstone. Aperte &eR&r no item para ver como montar.'
            ''
            'Objetivo: fazer o Comerciante.'
        ); item = 'easy_villagers:trader' }
        @{ t = 'Troca automática'; depois = 'Troca segura'; opcional = $true; d = @(
            'O &eComerciante Automático&r faz a troca sozinho. Ele tem uma tela com &eItens de Entrada&r e &eItens de Saída&r.'
            ''
            'A receita leva 1 lingote de netherite, além de painéis de vidro, ferro e redstone. Aperte &eR&r no item para ver.'
            ''
            'Objetivo: fazer o Comerciante Automático.'
        ); item = 'easy_villagers:auto_trader' }
        @{ t = 'Golem em uma caixa'; depois = 'Aldeão no bolso'; marco = $true; sub = 'Ferro sem fim'; d = @(
            'A &eFazenda de Ferro&r é um bloco que faz o trabalho de uma fazenda de golem de ferro: ela solta os mesmos drops do golem.'
            ''
            'Receita: painéis de vidro, ferro, pedra e um balde de lava. Ponha um funil e um baú embaixo para juntar o ferro.'
            ''
            'Objetivo: fazer a Fazenda de Ferro.'
        ); item = 'easy_villagers:iron_farm'; p = 'minecraft:hopper' }
        @{ t = 'Horta com aldeão'; depois = 'Aldeão no bolso'; opcional = $true; d = @(
            'O &eFazendeiro&r é um bloco em que um aldeão cuida de uma plantação. Ele usa sementes.'
            ''
            'Receita: painéis de vidro, ferro, terra e um balde de água. Aperte &eR&r no item para ver.'
            ''
            'Objetivo: fazer o Fazendeiro.'
        ); item = 'easy_villagers:farmer' }
        @{ t = 'Mais aldeões'; depois = 'Aldeão no bolso'; opcional = $true; d = @(
            'O &eCriador&r faz bebês aldeões. Ele tem um espaço de &eAlimentos&r para pôr comida. A &eIncubadora&r faz o bebê crescer.'
            ''
            'Receita do Criador: painéis de vidro, ferro, uma cama e uma tábua. Aperte &eR&r no item para ver.'
            ''
            'Objetivo: fazer o Criador.'
        ); item = 'easy_villagers:breeder' }
        @{ t = 'Ferramenta de captura'; depois = 'Fazenda sem bagunça'; marco = $true; sub = 'Mob Capturing Tool'; d = @(
            'Clique em um bicho com a &eMob Capturing Tool&r para guardar ele dentro. Para soltar, clique em um bloco.'
            ''
            'Alguns tipos de bicho não podem ser capturados. Quando for o caso, a dica do item avisa.'
            ''
            'Receita: 6 couros, 2 vidros e 1 diamante. Aperte &eR&r no item para ver.'
            ''
            'Objetivo: fazer a Mob Capturing Tool.'
        ); item = 'mobcapturingtool:mob_capturing_tool' }
        @{ t = 'Rede de captura'; depois = 'Fazenda sem bagunça'; sub = 'Easy Mob Farm'; d = @(
            'A &eRede de Captura Duradoura&r guarda um bicho em um &eCartão de Captura de Mob&r para usar na fazenda.'
            ''
            'Receita: uma guia (lead), um fio e uma pena. Tem redes melhores: &eJaula de Contenção de Ferro&r, &eCristal de Ligação Místico&r e &eCorrente de Ligação do Vazio&r. Aperte &eU&r em cada uma no JEI para ver o uso.'
            ''
            'Objetivo: fazer a Rede de Captura Duradoura.'
        ); item = 'easy_mob_farm:enduring_capture_net' }
        @{ t = 'Primeiro bicho capturado'; depois = 'Rede de captura'; d = @(
            'Clique em um bicho com a rede. Ele vira um &eCartão de Captura de Mob&r no seu inventário.'
            ''
            'Passe o mouse no cartão para ver o nome do bicho.'
            ''
            'Capturou? Clique em &aConcluir&r.'
        ); mod = @('easy-mob-farm') }
        @{ t = 'Fazenda de bicho'; depois = 'Primeiro bicho capturado'; marco = $true; sub = 'Drops sem bicho solto'; d = @(
            'Primeiro faça o &eModelo de Fazenda de Mobs (Nível 0)&r: 6 lingotes de cobre, 1 vidro e 1 funil.'
            ''
            'Depois use o modelo na mesa de trabalho com os itens da fazenda. A &eFazenda de Animais de Planície&r leva ovo, grama, trigo, sementes de trigo, uma flor, terra e uma pena.'
            ''
            'Coloque o bloco no chão, abra com o botão direito e ponha o cartão no espaço do bicho. Cada fazenda tem seu tipo (deserto, selva, oceano, Nether...). Veja todas no JEI.'
            ''
            'Objetivo: fazer a Fazenda de Animais de Planície.'
        ); item = 'easy_mob_farm:animal_plains_farm' }
        @{ t = 'Fazenda de monstros'; depois = 'Fazenda de bicho'; d = @(
            'A &eFazenda de Caverna de Monstros da Planície&r é feita com o mesmo modelo de nível 0, mais líquen brilhante, teia, ouro, argila e pedra.'
            ''
            'Aperte &eR&r no item para ver a receita e &eU&r nos itens da fazenda para ver os drops.'
            ''
            'Objetivo: fazer a Fazenda de Caverna de Monstros da Planície.'
        ); item = 'easy_mob_farm:monster_plains_cave_farm' }
        @{ t = 'Melhorias da fazenda'; depois = 'Fazenda de bicho'; opcional = $true; d = @(
            'As melhorias vão no espaço de &eMelhoria&r da fazenda. O &eAprimoramento de Experiência&r faz a fazenda coletar orbes de experiência como frascos.'
            ''
            'Receita: 4 lápis-lazúli e 1 quartzo. A dica do item mostra a chance e o mínimo de experiência que o bicho precisa dar.'
            ''
            'Objetivo: fazer o Aprimoramento de Experiência.'
        ); item = 'easy_mob_farm:experience_enhancement' }
        @{ t = 'Fichário de cartões'; depois = 'Primeiro bicho capturado'; opcional = $true; d = @(
            'O &eFichário de Cartões&r guarda seus cartões de captura em um item só.'
            ''
            'Receita: 6 couros, 2 fios e 1 livro. Aperte &eR&r no item para ver.'
            ''
            'Objetivo: fazer o Fichário de Cartões.'
        ); item = 'easy_mob_farm:card_binder' }
    ) }
    @{ t = 'Bichos do mundo 1: domar e caçar'; g = 'Começo'; icone = 'crittersandcompanions:koi_fish'; sub = 'Bichos para achar, domar e caçar'; m = @(
        @{ t = 'Safári'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Além do capítulo &eAnimais&r, vários mods colocam bichos pelo mundo: insetos, peixes, dinossauros, monstros do mar e chefes.'
            ''
            'Mire em um bicho para ver o nome e o mod (&eJade&r). Para saber o que ele come ou deixa cair, aperte &eU&r no item no JEI.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Carpa no balde'; marco = $true; depois = 'Safári'; sub = 'Critters and Companions'; d = @(
            'O &eCritters and Companions&r traz bichos pequenos: carpas, lontras, joaninhas, caracóis e pandas-vermelhos.'
            ''
            'A &eCarpa Koi&r vive na água. Com um balde de água na mão, clique com o botão direito nela. Também dá para pescar uma.'
            ''
            'Objetivo: 1 Balde com Carpa Koi.'
        ); item = 'crittersandcompanions:koi_fish_bucket' }
        @{ t = 'Coelho-do-mar'; depois = 'Carpa no balde'; d = @(
            'A &eLebre-do-mar&r é uma lesma marinha pequena. Com um balde de água na mão, clique com o botão direito nela.'
            ''
            'Objetivo: 1 Balde com Lebre-do-mar.'
        ); item = 'crittersandcompanions:sea_bunny_bucket' }
        @{ t = 'Pérola'; depois = 'Coelho-do-mar'; d = @(
            'A &ePérola&r aparece em baús de naufrágios e de ruínas submarinas. Aperte &eU&r no item para ver para que ela serve, como colar de pérolas.'
            ''
            'Objetivo: 1 Pérola.'
        ); item = 'crittersandcompanions:pearl' }
        @{ t = 'Guia de seda'; depois = 'Pérola'; d = @(
            'A &eGuia de Seda&r leva bichos como a corda comum. Aperte &eR&r no item para ver a receita: ela leva seda e uma bola de slime.'
            ''
            '&7A seda vem de casulos de seda. Aperte &eU&r nela no JEI.'
            ''
            'Objetivo: 1 Guia de Seda.'
        ); item = 'crittersandcompanions:silk_lead' }
        @{ t = 'Chapéu de bolota'; depois = 'Guia de seda'; opcional = $true; d = @(
            'O &eChapéu de Bolota&r só enfeita a cabeça. Aperte &eR&r no item para ver a receita: leva bolotas.'
            ''
            'Objetivo: 1 Chapéu de Bolota.'
        ); item = 'crittersandcompanions:acorn_hat' }
        @{ t = 'Quadro de recompensas'; marco = $true; depois = 'Safári'; sub = 'Let''s Do Wilder Nature'; d = @(
            'O &eWilder Nature&r traz bisões, cervos, corujas, guaxinins, pinguins e mais.'
            ''
            'O &eMural de Recompensas&r dá &econtratos&r de caça com prêmio, como caçar javalis ou peixes. Aperte &eR&r no item para ver a receita: leva tábuas e gravetos.'
            ''
            'Clique com o botão direito no mural para pegar um contrato. Termine no mesmo mural em que começou.'
            ''
            'Objetivo: 1 Mural de Recompensas.'
        ); item = 'wildernature:bounty_board' }
        @{ t = 'Carne de cervo'; depois = 'Quadro de recompensas'; d = @(
            'Os cervos do Wilder Nature soltam &eCarne de Cervo&r. Cozinhe na fornalha, no defumador ou na fogueira antes de comer.'
            ''
            'Objetivo: 1 Carne de Cervo.'
        ); item = 'wildernature:venison' }
        @{ t = 'Bacamarte'; depois = 'Carne de cervo'; d = @(
            'O &eBacamarte&r é uma arma de caça. Ele não tem receita: sai como prêmio de alguns contratos do mural. Aperte &eU&r no item para ver mais.'
            ''
            'Objetivo: 1 Bacamarte.'
        ); item = 'wildernature:blunderbuss' }
        @{ t = 'Capa de pele'; depois = 'Bacamarte'; d = @(
            'A &eCapa de Pele&r é uma peça de roupa de caçador. Aperte &eR&r e &eU&r no item no JEI para ver de onde ela vem.'
            ''
            'Objetivo: 1 Capa de Pele.'
        ); item = 'wildernature:fur_cloak' }
        @{ t = 'Trufa'; depois = 'Quadro de recompensas'; opcional = $true; d = @(
            'A &eTrufa&r é prêmio do contrato dos javalis. Junte a trufa com uma comida pronta para deixar ela melhor (+20% de fome e saturação). Aperte &eU&r no item para ver.'
            ''
            'Objetivo: 1 Trufa.'
        ); item = 'wildernature:truffle' }
        @{ t = 'Dinossauros'; marco = $true; depois = 'Safári'; sub = 'Archie''s Dinosaurs'; d = @(
            'Os dinossauros do &eArchies Dinosaurs&r vivem em biomas certos. O &eTherimoss&r mora na selva: ache um.'
            ''
            'Dica: esses bichos comem certas comidas. O Therimoss gosta de frutas, melão e cogumelos.'
            ''
            'Objetivo: achar um Therimoss.'
        ); conquista = 'ec_ad:spot_therimoss' }
        @{ t = 'Lushsaur domado'; depois = 'Dinossauros'; d = @(
            'O &eLushsaur&r vive nas cavernas exuberantes. Ele come &ebagas brilhantes&r (glow berries): ofereça para ganhar a confiança dele.'
            ''
            'Objetivo: domar um Lushsaur.'
        ); conquista = 'ec_ad:tame_lushsaur' }
        @{ t = 'Coralossauro'; depois = 'Lushsaur domado'; d = @(
            'O &eCoralosaur&r vive no oceano morno. Ele come ensopado de coral (&eCoral Stew&r). Aperte &eR&r no item para ver como fazer.'
            ''
            'Objetivo: achar um Coralosaur.'
        ); conquista = 'ec_ad:spot_coralosaur' }
        @{ t = 'Obsidiceratops'; depois = 'Coralossauro'; d = @(
            'O &eObsidiceratops&r vive na floresta carmesim do Nether. Ele come blocos de magma.'
            ''
            '&cLeve armadura e poção de resistência ao fogo: o Nether é perigoso.&r'
            ''
            'Objetivo: achar um Obsidiceratops.'
        ); conquista = 'ec_ad:spot_obsidiceratops' }
        @{ t = 'Sculkraptor'; depois = 'Obsidiceratops'; opcional = $true; d = @(
            'O &eSculkraptor&r vive na escuridão profunda (Deep Dark). Vença um.'
            ''
            '&cLeve armadura e cuidado com o Warden.&r'
            ''
            'Objetivo: derrotar um Sculkraptor.'
        ); conquista = 'ec_ad:kill_sculkraptor' }
        @{ t = 'Beija-flor'; marco = $true; depois = 'Safári'; sub = 'Alex''s Mobs'; d = @(
            'Dois &eBeija-Flores&r procriam quando você dá flores para os dois. Aperte &eU&r no beija-flor no JEI para ver o que ele come.'
            ''
            'Objetivo: criar um filhote de beija-flor.'
        ); conquista = 'alexsmobs:alexsmobs/breed_hummingbird' }
        @{ t = 'Camarão-louva-a-deus'; depois = 'Beija-flor'; d = @(
            'A &eLagosta-Boxeadora&r (camarão-mantis) soca forte. Dê peixes tropicais a ela, várias vezes, para domar.'
            ''
            'Objetivo: domar uma Lagosta-Boxeadora.'
        ); conquista = 'alexsmobs:alexsmobs/tame_mantis_shrimp' }
        @{ t = 'Sapo do Nether'; depois = 'Camarão-louva-a-deus'; d = @(
            'O &eSapo Deformado&r é a defesa perfeita contra insetos grandes. A conquista pede para domar, com larvas.'
            ''
            'Objetivo: domar um Sapo Deformado.'
        ); conquista = 'alexsmobs:alexsmobs/tame_warped_toad' }
        @{ t = 'Armadura de crocodilo'; depois = 'Sapo do Nether'; opcional = $true; d = @(
            'O crocodilo solta &eEscamas de Crocodilo&r. Junte várias na mesa de trabalho para fazer o &ePeitoral de Crocodilo&r. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: fazer o Peitoral de Crocodilo.'
        ); conquista = 'alexsmobs:alexsmobs/crocodile_chestplate' }
        @{ t = 'Ovo estranho'; marco = $true; depois = 'Safári'; sub = 'Dragon Mounts'; d = @(
            'Os &eovos de dragão&r (Dragon Mounts) ficam escondidos em estruturas pelo mundo. Ache um e leve com você.'
            ''
            'Objetivo: achar um ovo de dragão.'
        ); conquista = 'dmr:find_egg' }
        @{ t = 'Cinco dragões'; depois = 'Ovo estranho'; opcional = $true; d = @(
            'Para chocar, coloque o ovo no chão e clique com o botão direito nele. O ovo muda de tipo conforme o lugar.'
            ''
            'Objetivo: chocar 5 ovos de dragão.'
        ); conquista = 'dmr:hatch_5_dragon_eggs' }
    ) }
    @{ t = 'Bichos do mundo 2: monstros e perigos'; g = 'Começo'; icone = 'minecraft:spider_eye'; sub = 'Monstros novos para enfrentar'; m = @(
        @{ t = 'Labirinto de gelo'; marco = $true; sub = 'Aquamirae'; d = @(
            'O &eAquamirae&r tem um labirinto de gelo no bioma Oceano Congelado Profundo, cheio de navios afundados.'
            ''
            '&cLeve armadura, comida e roupa para o frio.&r'
            ''
            'Objetivo: entrar no labirinto de gelo.'
        ); conquista = 'aquamirae:adventure/find_ice_maze' }
        @{ t = 'Corneta de concha'; depois = 'Labirinto de gelo'; d = @(
            'Procure um &eChifre de Concha&r nos navios piratas congelados.'
            ''
            'Objetivo: pegar um Chifre de Concha.'
        ); conquista = 'aquamirae:adventure/obtain_shell_horn' }
        @{ t = 'Chave congelada'; depois = 'Corneta de concha'; d = @(
            'O Fantasma da &eCapitã Cornelia&r guarda uma &eChave Congelada&r. Vença ele para pegar a chave.'
            ''
            '&cLeve armadura boa: é um chefe.&r'
            ''
            'Objetivo: pegar a Chave Congelada.'
        ); conquista = 'aquamirae:adventure/obtain_frozen_key' }
        @{ t = 'Montaria de casco'; depois = 'Chave congelada'; opcional = $true; d = @(
            'Crie um &eScuttler&r até virar um &eShellback&r e domine ele para montar. Aperte &eU&r no Shellback no JEI para ver como.'
            ''
            'Objetivo: domar um Shellback.'
        ); conquista = 'aquamirae:adventure/tame_shellback' }
        @{ t = 'Iceologer'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Friends and Foes'; d = @(
            'O &eIceologer&r é um mago de gelo. Ele mora em cabanas dos biomas de neve. Vença um.'
            ''
            '&cLeve armadura e comida: ele usa magia.&r'
            ''
            'Objetivo: derrotar um Iceologer.'
        ); conquista = 'friendsandfoes:adventure/kill_iceologer' }
        @{ t = 'Esconde-esconde'; depois = 'Iceologer'; d = @(
            'O &eRascal&r vive em minas abandonadas e brinca de esconde-esconde. Ache ele três vezes e ele dá um prêmio.'
            ''
            'Objetivo: ganhar o esconde-esconde do Rascal.'
        ); conquista = 'friendsandfoes:adventure/complete_hide_and_seek_game' }
        @{ t = 'Wildfire'; depois = 'Esconde-esconde'; opcional = $true; d = @(
            'O &eIncêndio&r (Wildfire) mora nas cidadelas do Nether. Vença um.'
            ''
            '&cLeve armadura, resistência ao fogo e comida.&r'
            ''
            'Objetivo: derrotar um Incêndio.'
        ); conquista = 'friendsandfoes:nether/kill_wildfire' }
        @{ t = 'Planta carnívora'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Mowzie''s Mobs'; d = @(
            'A &eFoliata&r (Foliaath) parece uma planta, mas morde. Mantenha distância e vença uma.'
            ''
            'Objetivo: derrotar uma Foliata.'
        ); conquista = 'mowziesmobs:kill_foliaath' }
        @{ t = 'Disfarce'; depois = 'Planta carnívora'; opcional = $true; d = @(
            'Vista uma máscara de &eUmvuthana&r (como a Máscara do Medo) e entre em um bosque deles sem ser visto. Aperte &eU&r na máscara para ver como conseguir.'
            ''
            'Objetivo: entrar disfarçado em um bosque dos Umvuthana.'
        ); conquista = 'mowziesmobs:sneak_grove' }
        @{ t = 'Creeper do deserto'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Creeper Overhaul'; d = @(
            'O &eCreeper Overhaul&r troca o creeper por versões de cada bioma, com ataques diferentes. Procure no deserto.'
            ''
            '&cMantenha distância: creepers explodem.&r'
            ''
            'Objetivo: derrotar um Creeper do Deserto.'
        ); mata = 'creeperoverhaul:desert_creeper' }
        @{ t = 'Creeper da selva'; depois = 'Creeper do deserto'; d = @(
            'O &eCreeper da Selva&r é mais um da família. Procure na selva.'
            ''
            'Objetivo: derrotar um Creeper da Selva.'
        ); mata = 'creeperoverhaul:jungle_creeper' }
        @{ t = 'Creeper da caverna'; depois = 'Creeper da selva'; d = @(
            'O &eCreeper da Caverna&r espera no escuro, nas cavernas. Leve tochas e olhe os cantos.'
            ''
            'Objetivo: derrotar um Creeper da Caverna.'
        ); mata = 'creeperoverhaul:cave_creeper' }
        @{ t = 'Esqueleto gélido'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Variants and Ventures'; d = @(
            'O &eVariants and Ventures&r traz novas versões de monstros para cada bioma. O &eGelido&r é a versão do esqueleto nos lugares de neve e gelo.'
            ''
            'Objetivo: derrotar um Gelido.'
        ); mata = 'variantsandventures:gelid' }
        @{ t = 'Monstro do pântano'; depois = 'Esqueleto gélido'; d = @(
            'O &eAfundado&r (Murk) é uma versão de esqueleto dos oceanos mornos. Vença um.'
            ''
            'Objetivo: derrotar um Afundado.'
        ); mata = 'variantsandventures:murk' }
        @{ t = 'Monstro da mata'; depois = 'Monstro do pântano'; d = @(
            'O &eVerdejante&r (Thicket) vive nas selvas. Vença um.'
            ''
            'Objetivo: derrotar um Verdejante.'
        ); mata = 'variantsandventures:thicket' }
        @{ t = 'Aranhas que escalam'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; mod = @('nyfs-spiders'); sub = 'Nyf''s Spiders'; d = @(
            'As &earanhas&r agora andam pelas paredes e pelo teto. Elas também acham o caminho em volta de obstáculos.'
            ''
            'Olhe para cima antes de entrar em caverna. Clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Mekanism 1: começo'; g = 'Tecnologia'; icone = 'mekanism:metallurgic_infuser'; sub = 'Máquinas elétricas e aço'; m = @(
        @{ t = 'O que é o Mekanism'; marco = $true; sub = 'Comece por aqui'; mod = 'mekanism'; d = @(
            'O &eMekanism&r é um mod de máquinas elétricas. Ele rende mais lingotes por minério, usa gases e fluidos e chega até teletransporte e armadura de ficção científica.'
            ''
            'Tudo anda com &benergia&r. É mais complexo que o Create, então vá com calma: este capítulo faz o básico e os próximos mostram o resto.'
            ''
            'Dica: com o mouse em cima de qualquer item, aperte &eR&r para ver a receita e &eU&r para ver onde ele é usado (JEI).'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Ósmio'; depois = 'O que é o Mekanism'; d = @(
            'O &eósmio&r é o metal do Mekanism. O &eminério de ósmio&r aparece dentro de cavernas, com pintas azuladas na pedra.'
            ''
            'Quebre com picareta de ferro ou melhor e derreta o minério bruto na fornalha.'
            ''
            'Objetivo: 8 lingotes de ósmio.'
        ); item = 'mekanism:ingot_osmium'; q = 8 }
        @{ t = 'Cabo universal'; depois = 'Ósmio'; marco = $true; sub = 'Energia nos fios'; d = @(
            'Toda máquina do Mekanism precisa de &benergia&r. O &ecabo universal&r leva essa energia de onde ela é feita até onde ela é gasta.'
            ''
            'Sem energia, a barra vermelha ao lado da máquina fica vazia e nada acontece.'
            ''
            'Objetivo: 8 cabos universais.'
        ); item = 'mekanism:basic_universal_cable'; q = 8 }
        @{ t = 'Cubo de energia'; depois = 'Cabo universal'; d = @(
            'O &ecubo de energia&r guarda &benergia&r, como uma bateria grande. Máquinas e cabos puxam dele quando falta.'
            ''
            'Mais para a frente ele sobe de nível com instaladores.'
            ''
            'Objetivo: fazer um cubo de energia.'
        ); item = 'mekanism:basic_energy_cube' }
        @{ t = '> Ligar uma fonte'; link = 'Mekanism 4: geradores > Gerador de calor'; depois = 'Cubo de energia' }
        @{ t = 'Infusor metalúrgico'; depois = 'Cubo de energia'; marco = $true; sub = 'Misturar materiais'; d = @(
            'O &einfusor metalúrgico&r junta um item com um material que fica ao lado, como &ecarvão&r ou &eredstone&r. É com ele que você faz o &eaço&r.'
            ''
            'Ligue a &benergia&r nele com um cabo.'
            ''
            'Objetivo: fazer o infusor metalúrgico.'
        ); item = 'mekanism:metallurgic_infuser' }
        @{ t = 'Ferro enriquecido'; depois = 'Infusor metalúrgico'; d = @(
            'Ponha um lingote de ferro no infusor e carvão no espaço de material. O resultado é o &eferro enriquecido&r, o primeiro passo do aço.'
            ''
            'Objetivo: 8 ferros enriquecidos.'
        ); item = 'mekanism:enriched_iron'; q = 8 }
        @{ t = 'Pó de aço'; depois = 'Ferro enriquecido'; d = @(
            'Ferro enriquecido com mais carvão no infusor vira &epó de aço&r.'
            ''
            'Objetivo: 8 pós de aço.'
        ); item = 'mekanism:dust_steel'; q = 8 }
        @{ t = 'Aço'; depois = 'Pó de aço'; d = @(
            'Leve o pó de aço para a fornalha comum: sai o &elingote de aço&r, o metal das máquinas.'
            ''
            'Objetivo: 8 lingotes de aço.'
        ); item = 'mekanism:ingot_steel'; q = 8 }
        @{ t = 'Revestimento de aço'; depois = 'Aço'; marco = $true; sub = 'Base das máquinas'; d = @(
            '{image:mekanism:textures/block/steel_casing.png width:32 height:32 align:center}'
            'O &erevestimento de aço&r é a base de quase todas as máquinas do Mekanism. Aperte &eR&r nele para ver o que leva.'
            ''
            'Objetivo: fazer o revestimento de aço.'
        ); item = 'mekanism:steel_casing'; p = 'mekanism:ingot_steel'; n = 8 }
        @{ t = 'Fornalha elétrica'; depois = 'Revestimento de aço'; d = @(
            'A &efornalha energizada&r cozinha sem carvão, só com &benergia&r, e mais rápido que a comum.'
            ''
            'Ligue um cabo nela, ponha o item em cima e veja o resultado sair.'
            ''
            'Objetivo: fazer a fornalha energizada.'
        ); item = 'mekanism:energized_smelter' }
        @{ t = 'Triturador'; depois = 'Fornalha elétrica'; opcional = $true; d = @(
            'O &etriturador&r mói lingotes e minérios em pó e quebra pedra em cascalho. Os próximos capítulos usam muito.'
            ''
            'Objetivo: fazer o triturador.'
        ); item = 'mekanism:crusher' }
        @{ t = 'Circuito básico'; depois = 'Revestimento de aço'; d = @(
            'O &ecircuito de controle básico&r entra em muitas receitas do Mekanism, de máquinas a melhorias.'
            ''
            'Objetivo: 4 circuitos básicos.'
        ); item = 'mekanism:basic_control_circuit'; q = 4 }
        @{ t = 'Baú pessoal'; depois = 'Revestimento de aço'; opcional = $true; d = @(
            'O &ebaú pessoal&r só abre para quem o colocou. Bom no servidor, para guardar o que é seu.'
            ''
            'Objetivo: fazer um baú pessoal.'
        ); item = 'mekanism:personal_chest' }
        @{ t = 'Configurador'; depois = 'Revestimento de aço'; d = @(
            'O &econfigurador&r escolhe, lado por lado, o que entra e o que sai de uma máquina. Clique com ele na máquina e troque o modo com &eShift&r + clique direito.'
            ''
            'Objetivo: fazer um configurador.'
        ); item = 'mekanism:configurator' }
        @{ t = 'Melhorias'; depois = 'Configurador'; d = @(
            'As &emelhorias&r de velocidade e de &benergia&r vão na aba de melhorias da máquina e deixam ela mais rápida.'
            ''
            'Objetivo: fazer uma melhoria de velocidade.'
        ); item = 'mekanism:upgrade_speed' }
        @{ t = 'Instalador de nível'; depois = 'Melhorias'; opcional = $true; d = @(
            'O &einstalador de nível básico&r sobe uma máquina um nível: uma máquina comum vira &efábrica&r. Clique com ele na máquina.'
            ''
            'Objetivo: fazer o instalador de nível básico.'
        ); item = 'mekanism:basic_tier_installer' }
        @{ t = 'Fábrica'; depois = 'Instalador de nível'; marco = $true; opcional = $true; sub = 'Várias de uma vez'; d = @(
            'A &efábrica de fundição&r processa vários itens ao mesmo tempo. Fica ainda melhor com melhorias de velocidade.'
            ''
            'Objetivo: fazer a fábrica de fundição básica.'
        ); item = 'mekanism:basic_smelting_factory' }
    ) }
    @{ t = 'Mekanism 2: processar minério'; g = 'Tecnologia'; icone = 'mekanism:enrichment_chamber'; sub = 'De 1 para até 5 lingotes por minério'; m = @(
        @{ t = 'Por que processar minério'; marco = $true; sub = 'Leia antes'; mod = 'mekanism'; d = @(
            'Na fornalha, &eum minério vira um lingote&r. Com as máquinas do Mekanism, o mesmo minério rende &e2, 3, 4 e até 5 lingotes&r.'
            ''
            'Cada nível usa uma máquina nova mais a do nível anterior. Você não joga nada fora: só acrescenta peças na linha.'
            ''
            'Dica: guarde os blocos de minério em vez de derreter. Eles valem mais depois.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Energia ligada'; depois = 'Por que processar minério'; d = @(
            'Sem &benergia&r, nenhuma máquina do Mekanism trabalha. Ligue um gerador (capítulo &aMekanism 4: geradores&r) ou o alternador do Create na máquina com &ecabos universais&r.'
            ''
            'Objetivo: ter 8 cabos universais.'
        ); item = 'mekanism:basic_universal_cable'; q = 8 }
        @{ t = 'Nível 1: dobrar'; depois = 'Energia ligada'; marco = $true; sub = '2 lingotes por minério'; d = @(
            '{image:mekanism:textures/block/enrichment_chamber/front.png width:48 height:48 align:center}'
            'A &ecâmara de enriquecimento&r esmaga um minério em &edois pós&r.'
            ''
            'Ponha o minério no espaço da esquerda. O pó sai na direita. Leve o pó para a fornalha: cada pó vira um lingote.'
            ''
            'Objetivo: fazer a câmara de enriquecimento.'
        ); item = 'mekanism:enrichment_chamber'; p = 'mekanism:basic_universal_cable'; n = 8 }
        @{ t = 'Pó de ferro'; depois = 'Nível 1: dobrar'; d = @(
            'Teste a câmara: ponha minério de ferro bruto e espere o &epó de ferro&r sair.'
            ''
            'Objetivo: 16 pós de ferro.'
        ); item = 'mekanism:dust_iron'; q = 16 }
        @{ t = 'Leitor sísmico'; depois = 'Pó de ferro'; opcional = $true; d = @(
            'O &evibrador sísmico&r junto com o &eleitor sísmico&r mostra os minérios debaixo da terra, até o fundo. Bom para achar ferro e ósmio.'
            ''
            'Objetivo: fazer o leitor sísmico.'
        ); item = 'mekanism:seismic_reader' }
        @{ t = 'Água e bomba'; depois = 'Pó de ferro'; d = @(
            'Os próximos níveis usam &bgás&r. O primeiro gás vem da &bágua&r.'
            ''
            'A &ebomba elétrica&r, em cima de uma fonte de água, puxa água sem acabar. Uma piscina de 3x3 de fontes basta.'
            ''
            'Objetivo: fazer a bomba elétrica.'
        ); item = 'mekanism:electric_pump' }
        @{ t = 'Oxigênio'; depois = 'Água e bomba'; d = @(
            'O &eseparador eletrolítico&r quebra &bágua&r em &bhidrogênio&r (sai de um lado) e &boxigênio&r (sai do outro).'
            ''
            'Gás anda em &etubos pressurizados&r, não em cabos. Use o configurador para ver a cor de cada saída.'
            ''
            'Objetivo: fazer o separador eletrolítico.'
        ); item = 'mekanism:electrolytic_separator'; p = 'mekanism:basic_pressurized_tube'; n = 16 }
        @{ t = 'Nível 2: triplicar'; depois = 'Oxigênio'; marco = $true; sub = '3 lingotes por minério'; d = @(
            '{image:mekanism:textures/block/purification_chamber/front.png width:48 height:48 align:center}'
            'A &ecâmara de purificação&r usa &boxigênio&r e transforma um minério em &etrês pedaços&r (clumps).'
            ''
            'Os pedaços vão para o triturador (viram pó sujo) e depois para a câmara de enriquecimento (viram pó). O pó na fornalha vira lingote.'
            ''
            'Objetivo: fazer a câmara de purificação.'
        ); item = 'mekanism:purification_chamber' }
        @{ t = 'Pedaços de ferro'; depois = 'Nível 2: triplicar'; d = @(
            'Ligue o tubo de oxigênio na câmara de purificação e ponha minério de ferro.'
            ''
            'Objetivo: 12 pedaços de ferro.'
        ); item = 'mekanism:clump_iron'; q = 12 }
        @{ t = 'Pó sujo'; depois = 'Pedaços de ferro'; d = @(
            'O &etriturador&r transforma os pedaços em &epó sujo&r. Depois a câmara de enriquecimento limpa o pó sujo.'
            ''
            'Objetivo: 12 pós sujos de ferro.'
        ); item = 'mekanism:dirty_dust_iron'; q = 12 }
        @{ t = 'Linha automática'; depois = 'Nível 2: triplicar'; d = @(
            'Em vez de carregar itens na mão, o &etransportador logístico&r leva de uma máquina para a outra.'
            ''
            'Na aba de lados da máquina (ou com o configurador), escolha que lado recebe e que lado entrega.'
            ''
            'Objetivo: 16 transportadores logísticos.'
        ); item = 'mekanism:basic_logistical_transporter'; q = 16 }
        @{ t = 'Infusor químico'; depois = 'Pó sujo'; d = @(
            'O &einfusor químico&r mistura dois gases em um terceiro. Com &bhidrogênio&r e &bcloro&r ele faz o &bcloreto de hidrogênio&r, que o próximo nível pede.'
            ''
            'Objetivo: fazer o infusor químico.'
        ); item = 'mekanism:chemical_infuser' }
        @{ t = 'Nível 3: quadruplicar'; depois = 'Infusor químico'; marco = $true; sub = '4 lingotes por minério'; d = @(
            '{image:mekanism:textures/block/chemical_injection_chamber/front.png width:48 height:48 align:center}'
            'A &ecâmara de injeção química&r usa &bcloreto de hidrogênio&r e faz &equatro fragmentos&r por minério. Os fragmentos seguem para a purificação e o resto da linha.'
            ''
            'O caminho do cloro (salmoura) está no JEI: aperte &eR&r no cloro.'
            ''
            'Objetivo: fazer a câmara de injeção química.'
        ); item = 'mekanism:chemical_injection_chamber' }
        @{ t = 'Fragmentos de ferro'; depois = 'Nível 3: quadruplicar'; d = @(
            'Ponha minério de ferro na câmara de injeção e ligue o gás. Saem &efragmentos&r em vez de pedaços.'
            ''
            'Objetivo: 16 fragmentos de ferro.'
        ); item = 'mekanism:shard_iron'; q = 16 }
        @{ t = 'Nível 4: quintuplicar'; depois = 'Fragmentos de ferro'; marco = $true; opcional = $true; sub = '5 lingotes por minério'; d = @(
            '{image:mekanism:textures/item/crystal_iron.png width:32 height:32 align:center}'
            'O último nível dissolve o minério em ácido: &ecâmara de dissolução química&r, &elavador químico&r e &ecristalizador químico&r. Cinco cristais por minério.'
            ''
            'Precisa de &bácido sulfúrico&r e muita &benergia&r. É projeto de base grande: veja a cadeia no JEI.'
            ''
            'Objetivo: fazer o cristalizador químico.'
        ); item = 'mekanism:chemical_crystallizer' }
        @{ t = 'Cristais de ferro'; depois = 'Nível 4: quintuplicar'; opcional = $true; d = @(
            'Cada cristal vai à fornalha ou ao triturador e vira lingote. É o melhor rendimento do Mekanism.'
            ''
            'Objetivo: 20 cristais de ferro.'
        ); item = 'mekanism:crystal_iron'; q = 20 }
        @{ t = 'Fábrica de enriquecimento'; depois = 'Linha automática'; opcional = $true; d = @(
            'O &einstalador de nível&r transforma a câmara em &efábrica&r: vários minérios ao mesmo tempo.'
            ''
            'Objetivo: fazer a fábrica de enriquecimento básica.'
        ); item = 'mekanism:basic_enriching_factory' }
    ) }
    @{ t = 'Mekanism 3: avançado'; g = 'Tecnologia'; icone = 'mekanism:digital_miner'; sub = 'Mineradora, teletransporte e armadura'; m = @(
        @{ t = 'Circuito avançado'; marco = $true; sub = 'Comece por aqui'; d = @(
            '{image:mekanism:textures/item/advanced_control_circuit.png width:32 height:32 align:center}'
            'Os &ecircuitos de controle&r têm quatro níveis: básico, &eavançado&r, &eelite&r e &esupremo&r. Cada um pede uma liga melhor e abre máquinas mais fortes.'
            ''
            'O avançado é o primeiro deste capítulo.'
            ''
            'Objetivo: 2 circuitos avançados.'
        ); item = 'mekanism:advanced_control_circuit'; q = 2 }
        @{ t = 'Liga reforçada'; depois = 'Circuito avançado'; d = @(
            'No infusor metalúrgico, a &eliga infundida&r com &ediamante&r no espaço de material vira &eliga reforçada&r.'
            ''
            'Objetivo: 4 ligas reforçadas.'
        ); item = 'mekanism:alloy_reinforced'; q = 4 }
        @{ t = 'Mineradora digital'; depois = 'Liga reforçada'; marco = $true; sub = 'Minera sozinha'; d = @(
            'A &emineradora digital&r quebra sozinha uma área grande. Você escolhe o que ela pega com filtros, por exemplo só minérios.'
            ''
            'Gasta muita &benergia&r. Ponha um baú atrás dela para receber os itens.'
            ''
            'Objetivo: fazer a mineradora digital.'
        ); item = 'mekanism:digital_miner' }
        @{ t = 'Classificador logístico'; depois = 'Mineradora digital'; d = @(
            'O &eclassificador logístico&r tira de um baú só os itens que você filtrar e coloca nos transportadores.'
            ''
            'Ele fecha a automação da mineradora: tudo cai no baú e só o que você quer segue adiante.'
            ''
            'Objetivo: fazer um classificador logístico.'
        ); item = 'mekanism:logistical_sorter' }
        @{ t = 'Teletransporte'; depois = 'Liga reforçada'; marco = $true; sub = 'Entre bases'; d = @(
            'O &eteletransportador&r leva você de uma base para outra. Monte a moldura de blocos (aperte &eR&r no item) e dê a mesma &efrequência&r aos dois lados.'
            ''
            'Objetivo: fazer o teletransportador.'
        ); item = 'mekanism:teleporter' }
        @{ t = 'Teletransportador portátil'; depois = 'Teletransporte'; d = @(
            'O &eteletransportador portátil&r cabe no bolso e leva você para um teletransportador da mesma frequência.'
            ''
            'Objetivo: fazer o teletransportador portátil.'
        ); item = 'mekanism:portable_teleporter' }
        @{ t = 'Armazenamento QIO'; depois = 'Liga reforçada'; marco = $true; sub = 'Armazém gigante'; d = @(
            '{image:mekanism:textures/block/qio_drive_array/front.png width:48 height:48 align:center}'
            'O &eQIO&r guarda itens em discos e mostra tudo em um painel, até de longe. Tudo começa pela &ematriz de discos&r.'
            ''
            'Objetivo: fazer a matriz de discos QIO.'
        ); item = 'mekanism:qio_drive_array' }
        @{ t = 'Painel QIO'; depois = 'Armazenamento QIO'; d = @(
            'O &epainel QIO&r mostra tudo que está nos discos, como um baú gigante com busca. Dê a ele a mesma frequência da matriz.'
            ''
            'Objetivo: fazer o painel QIO.'
        ); item = 'mekanism:qio_dashboard' }
        @{ t = 'Circuito de elite'; depois = 'Liga reforçada'; d = @(
            'O &ecircuito de elite&r usa a liga reforçada e entra nas máquinas de nível mais alto.'
            ''
            'Objetivo: 2 circuitos de elite.'
        ); item = 'mekanism:elite_control_circuit'; q = 2 }
        @{ t = 'Liga atômica'; depois = 'Circuito de elite'; d = @(
            'No infusor metalúrgico, a liga reforçada com &eobsidiana refinada&r vira &eliga atômica&r, para as coisas mais fortes.'
            ''
            'Objetivo: 4 ligas atômicas.'
        ); item = 'mekanism:alloy_atomic'; q = 4 }
        @{ t = 'Circuito supremo'; depois = 'Liga atômica'; d = @(
            'O &ecircuito supremo&r é o último nível e usa a liga atômica.'
            ''
            'Objetivo: 2 circuitos supremos.'
        ); item = 'mekanism:ultimate_control_circuit'; q = 2 }
        @{ t = 'MekaSuit'; depois = 'Circuito supremo'; marco = $true; opcional = $true; sub = 'O fim do Mekanism'; d = @(
            '{image:mekanism:textures/item/mekasuit_helmet.png width:32 height:32 align:center}'
            'A &eMekaSuit&r é a armadura mais forte do Mekanism, com módulos como voar e visão noturna. Gasta muita &benergia&r.'
            ''
            'É projeto para o fim do jogo. Aperte &eR&r no capacete para ver o que ele pede.'
            ''
            'Objetivo: fazer o capacete da MekaSuit.'
        ); item = 'mekanism:mekasuit_helmet' }
        @{ t = 'Desintegrador atômico'; depois = 'Circuito avançado'; d = @(
            'O &edesintegrador atômico&r é picareta, pá, machado e espada em uma ferramenta só, movida a &benergia&r. Carregue no cubo de energia.'
            ''
            'Objetivo: fazer o desintegrador atômico.'
        ); item = 'mekanism:atomic_disassembler' }
        @{ t = 'Jetpack de hidrogênio'; depois = 'Desintegrador atômico'; d = @(
            'O &ejetpack&r voa com &bhidrogênio&r. Encha perto do separador eletrolítico e segure &eEspaço&r no ar para subir.'
            ''
            'Objetivo: fazer o jetpack.'
        ); item = 'mekanism:jetpack' }
        @{ t = 'Botas de corrida'; depois = 'Jetpack de hidrogênio'; opcional = $true; d = @(
            'As &ebotas de corrida&r (Free Runners) diminuem o dano de queda. Usam &benergia&r da própria bota.'
            ''
            'Objetivo: fazer as botas de corrida.'
        ); item = 'mekanism:free_runners' }
        @{ t = 'Matriz de indução'; depois = 'Circuito avançado'; marco = $true; sub = 'Bateria gigante'; d = @(
            'A &ematriz de indução&r é uma bateria enorme feita de blocos: carcaça, células e provedores. Guarda muita &benergia&r para a base inteira.'
            ''
            'Monte com o JEI aberto: aperte &eR&r na carcaça.'
            ''
            'Objetivo: fazer a carcaça da matriz de indução.'
        ); item = 'mekanism:induction_casing' }
        @{ t = 'Célula de indução'; depois = 'Matriz de indução'; d = @(
            'A &ecélula de indução&r guarda a &benergia&r. Quanto mais células, mais a matriz guarda.'
            ''
            'Objetivo: fazer a célula de indução básica.'
        ); item = 'mekanism:basic_induction_cell' }
        @{ t = 'Provedor de indução'; depois = 'Célula de indução'; d = @(
            'O &eprovedor de indução&r controla quanta &benergia&r sai da matriz por segundo. Quanto mais provedores, mais rápido ela entrega.'
            ''
            'Objetivo: fazer o provedor de indução básico.'
        ); item = 'mekanism:basic_induction_provider' }
    ) }
    @{ t = 'Mekanism 4: geradores'; g = 'Tecnologia'; icone = 'mekanismgenerators:wind_generator'; sub = 'Energia do calor à turbina'; m = @(
        @{ t = 'Geradores do Mekanism'; marco = $true; sub = 'Comece por aqui'; mod = 'mekanism'; d = @(
            'O &eMekanism Generators&r traz geradores de &benergia&r para as máquinas do Mekanism. Cada um serve para um momento do jogo: do carvão no começo até a turbina e os reatores no fim.'
            ''
            'Neste capítulo você vê os geradores e a turbina. Os reatores têm capítulo próprio, o &aMekanism 5: reatores&r.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Gerador de calor'; depois = 'Geradores do Mekanism'; sub = 'Primeira energia'; d = @(
            'O &egerador de calor&r queima combustível sólido, como carvão, e também funciona com &elava&r. É a primeira fonte de &benergia&r do Mekanism.'
            ''
            'Ligue com um cabo universal na máquina.'
            ''
            'Objetivo: fazer o gerador de calor.'
        ); item = 'mekanismgenerators:heat_generator' }
        @{ t = 'Gerador solar'; depois = 'Gerador de calor'; d = @(
            'O &egerador solar&r faz &benergia&r de dia, sem gastar nada. Precisa de céu aberto em cima.'
            ''
            'Objetivo: fazer o gerador solar.'
        ); item = 'mekanismgenerators:solar_generator' }
        @{ t = 'Solar avançado'; depois = 'Gerador solar'; opcional = $true; d = @(
            'O &egerador solar avançado&r ocupa mais espaço e faz bem mais &benergia&r.'
            ''
            'Objetivo: fazer o gerador solar avançado.'
        ); item = 'mekanismgenerators:advanced_solar_generator' }
        @{ t = 'Gerador eólico'; depois = 'Gerador de calor'; d = @(
            'O &egerador eólico&r gira com o vento: quanto mais alto, mais &benergia&r. Precisa de espaço livre em volta.'
            ''
            'Objetivo: fazer o gerador eólico.'
        ); item = 'mekanismgenerators:wind_generator' }
        @{ t = 'Gerador a biocombustível'; depois = 'Gerador de calor'; opcional = $true; d = @(
            'O &egerador a biocombustível&r queima &ebiocombustível&r, que sai de plantas.'
            ''
            'Objetivo: fazer o gerador a biocombustível.'
        ); item = 'mekanismgenerators:bio_generator' }
        @{ t = 'Gerador a gás'; depois = 'Gerador de calor'; marco = $true; sub = 'Hidrogênio ou etileno'; d = @(
            'O &egerador a gás&r queima &bhidrogênio&r (do separador eletrolítico) ou &betileno&r, que rende muito mais.'
            ''
            'Cuidado: separar a água gasta mais &benergia&r do que o hidrogênio devolve. O etileno vale a pena.'
            ''
            'Objetivo: fazer o gerador a gás.'
        ); item = 'mekanismgenerators:gas_burning_generator' }
        @{ t = 'Caldeira'; depois = 'Gerador a gás'; d = @(
            'A &ecaldeira&r esquenta &bágua&r e faz &bvapor&r, que gira a turbina. Ela é feita de blocos: carcaça, válvula e elementos de superaquecimento.'
            ''
            'Objetivo: fazer a carcaça da caldeira.'
        ); item = 'mekanism:boiler_casing' }
        @{ t = 'Turbina industrial'; depois = 'Caldeira'; marco = $true; sub = 'Vapor vira energia'; d = @(
            '{image:mekanismgenerators:textures/block/turbine_casing.png width:32 height:32 align:center}'
            'A &eturbina industrial&r é uma estrutura grande de blocos que gira com &bvapor&r e faz muita &benergia&r.'
            ''
            'Ela se monta peça por peça: as próximas missões mostram cada uma. Aperte &eR&r no bloco para abrir a receita.'
            ''
            'Objetivo: fazer a carcaça da turbina.'
        ); item = 'mekanismgenerators:turbine_casing' }
        @{ t = 'Pás da turbina'; depois = 'Turbina industrial'; d = @(
            'As &epás&r ficam penduradas no rotor e é nelas que o vapor empurra. Mais pás, mais &benergia&r.'
            ''
            'Objetivo: 4 pás da turbina.'
        ); item = 'mekanismgenerators:turbine_blade'; q = 4 }
        @{ t = 'Rotor da turbina'; depois = 'Pás da turbina'; d = @(
            'O &erotor&r é o eixo que sobe no meio da turbina e segura as pás.'
            ''
            'Objetivo: 2 rotores da turbina.'
        ); item = 'mekanismgenerators:turbine_rotor'; q = 2 }
        @{ t = 'Complexo rotacional'; depois = 'Rotor da turbina'; d = @(
            'O &ecomplexo rotacional&r prende as pás no rotor, no meio da turbina.'
            ''
            'Objetivo: fazer o complexo rotacional.'
        ); item = 'mekanismgenerators:rotational_complex' }
        @{ t = 'Bobina eletromagnética'; depois = 'Complexo rotacional'; d = @(
            'A &ebobina eletromagnética&r transforma o giro em &benergia&r. Fica ao redor do rotor.'
            ''
            'Objetivo: 4 bobinas eletromagnéticas.'
        ); item = 'mekanismgenerators:electromagnetic_coil'; q = 4 }
        @{ t = 'Válvula da turbina'; depois = 'Bobina eletromagnética'; d = @(
            'A &eválvula&r deixa o &bvapor&r entrar na turbina e a &benergia&r sair para o cabo.'
            ''
            'Objetivo: fazer a válvula da turbina.'
        ); item = 'mekanismgenerators:turbine_valve' }
        @{ t = 'Respiro da turbina'; depois = 'Válvula da turbina'; d = @(
            'O &erespiro&r solta o vapor que já foi usado. Sem ele a turbina não esvazia.'
            ''
            'Objetivo: fazer o respiro da turbina.'
        ); item = 'mekanismgenerators:turbine_vent' }
        @{ t = 'Condensador saturante'; depois = 'Respiro da turbina'; d = @(
            'O &econdensador saturante&r vira o vapor usado de novo em &bágua&r, para voltar à caldeira.'
            ''
            'Objetivo: fazer o condensador saturante.'
        ); item = 'mekanismgenerators:saturating_condenser' }
        @{ t = '> Reatores'; link = 'Mekanism 5: reatores > Energia nuclear'; depois = 'Condensador saturante' }
    ) }
    @{ t = 'Mekanism 5: reatores'; g = 'Tecnologia'; icone = 'mekanismgenerators:fission_reactor_casing'; sub = 'Energia nuclear, com muito cuidado'; m = @(
        @{ t = 'Energia nuclear'; marco = $true; sub = 'Leia antes'; mod = 'mekanism'; d = @(
            'Os reatores fazem muito mais &benergia&r que qualquer outro gerador, mas são perigosos. Um reator de fissão que esquenta demais &cexplode e deixa radiação&r.'
            ''
            'Monte sempre com o JEI aberto, ligue o &eadaptador lógico&r e só então ponha combustível.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Reator de fissão'; depois = 'Energia nuclear'; marco = $true; sub = 'Esquenta água em vapor'; d = @(
            '{image:mekanismgenerators:textures/block/fission_reactor_casing.png width:32 height:32 align:center}'
            'O &ereator de fissão&r queima combustível nuclear e esquenta &bágua&r até virar &bvapor&r para a turbina.'
            ''
            'A estrutura começa pela &ecarcaça&r. Aperte &eR&r no bloco para ver o formato.'
            ''
            'Objetivo: fazer a carcaça do reator de fissão.'
        ); item = 'mekanismgenerators:fission_reactor_casing' }
        @{ t = 'Porta do reator'; depois = 'Reator de fissão'; d = @(
            'A &eporta&r deixa entrar combustível e água e sair vapor e resíduo. Use o configurador para escolher o modo de cada porta.'
            ''
            'Objetivo: fazer a porta do reator de fissão.'
        ); item = 'mekanismgenerators:fission_reactor_port' }
        @{ t = 'Vidro do reator'; depois = 'Porta do reator'; d = @(
            'O &evidro do reator&r deixa você ver por dentro e vale como parede da estrutura.'
            ''
            'Objetivo: fazer o vidro do reator.'
        ); item = 'mekanismgenerators:reactor_glass' }
        @{ t = 'Adaptador lógico'; depois = 'Vidro do reator'; d = @(
            'O &eadaptador lógico&r liga o reator à redstone. Com ele, o reator desliga sozinho quando esquentar demais.'
            ''
            'Segurança primeiro: faça antes do combustível.'
            ''
            'Objetivo: fazer o adaptador lógico do reator de fissão.'
        ); item = 'mekanismgenerators:fission_reactor_logic_adapter' }
        @{ t = 'Barras de controle'; depois = 'Adaptador lógico'; d = @(
            'As &ebarras de controle&r descem entre o combustível e deixam o reator mais frio.'
            ''
            'Objetivo: fazer o conjunto de barras de controle.'
        ); item = 'mekanismgenerators:control_rod_assembly' }
        @{ t = 'Combustível nuclear'; depois = 'Barras de controle'; d = @(
            'O &econjunto de combustível&r vai no centro do reator e leva o combustível. Só coloque depois de conferir tudo.'
            ''
            'Objetivo: fazer o conjunto de combustível de fissão.'
        ); item = 'mekanismgenerators:fission_fuel_assembly' }
        @{ t = 'Reator de fusão'; depois = 'Combustível nuclear'; marco = $true; opcional = $true; sub = 'O fim da energia'; d = @(
            '{image:mekanismgenerators:textures/block/reactor_controller.png width:32 height:32 align:center}'
            'O &ereator de fusão&r usa &bdeutério&r e &btrítio&r e é a maior fonte de &benergia&r do Mekanism. Projeto para o fim do jogo.'
            ''
            'Ele precisa de uma moldura, de uma matriz de foco para o laser e de um laser forte.'
            ''
            'Objetivo: fazer o controlador do reator de fusão.'
        ); item = 'mekanismgenerators:fusion_reactor_controller' }
        @{ t = 'Laser'; depois = 'Reator de fusão'; opcional = $true; d = @(
            'O &elaser&r aquece o combustível da fusão até começar a reação. Gasta muita &benergia&r de uma vez.'
            ''
            'Objetivo: fazer um laser.'
        ); item = 'mekanism:laser' }
        @{ t = 'Hohlraum'; depois = 'Laser'; opcional = $true; d = @(
            'O &ehohlraum&r é a cápsula que o laser acende para dar a partida no reator de fusão.'
            ''
            'Objetivo: fazer o hohlraum.'
        ); item = 'mekanismgenerators:hohlraum' }
    ) }
    @{ t = 'Fornalhas'; g = 'Tecnologia'; icone = 'ironfurnaces:iron_furnace'; sub = 'Iron Furnaces: cozinhar mais rápido'; m = @(
        @{ t = 'Fornalha de ferro'; marco = $true; sub = 'Iron Furnaces'; d = @(
            'As fornalhas do &eIron Furnaces&r cozinham e derretem mais rápido que a comum e sobem de nível: ferro, ouro, diamante e mais.'
            ''
            'A primeira usa uma melhoria de ferro em uma fornalha de pedra. Aperte &eR&r no item para ver como.'
            ''
            'Objetivo: fazer a fornalha de ferro.'
        ); item = 'ironfurnaces:iron_furnace' }
        @{ t = 'Melhorar sem quebrar'; depois = 'Fornalha de ferro'; d = @(
            'Clique com a &emelhoria&r direto na fornalha já colocada: ela sobe de nível sem perder o que está dentro.'
            ''
            'Objetivo: fazer a melhoria de ferro para ouro.'
        ); item = 'ironfurnaces:upgrade_gold' }
        @{ t = 'Fornalha de ouro'; depois = 'Melhorar sem quebrar'; d = @(
            'A &efornalha dourada&r é mais rápida que a de ferro e cozinha mais com o mesmo combustível.'
            ''
            'Objetivo: fazer a fornalha dourada.'
        ); item = 'ironfurnaces:gold_furnace' }
        @{ t = 'Fornalha de diamante'; depois = 'Fornalha de ouro'; marco = $true; sub = 'Alta velocidade'; d = @(
            'A &efornalha de diamante&r é mais rápida ainda. Vale para quem cozinha muito.'
            ''
            'Objetivo: fazer a fornalha de diamante.'
        ); item = 'ironfurnaces:diamond_furnace' }
        @{ t = 'Fornalha de esmeralda'; depois = 'Fornalha de diamante'; d = @(
            'A &efornalha de esmeralda&r é o próximo degrau depois do diamante.'
            ''
            'Objetivo: fazer a fornalha de esmeralda.'
        ); item = 'ironfurnaces:emerald_furnace' }
        @{ t = 'Fornalha de obsidiana'; depois = 'Fornalha de esmeralda'; opcional = $true; d = @(
            'A &efornalha de obsidiana&r é muito resistente e rápida.'
            ''
            'Objetivo: fazer a fornalha de obsidiana.'
        ); item = 'ironfurnaces:obsidian_furnace' }
        @{ t = 'Fornalha de netherita'; depois = 'Fornalha de obsidiana'; marco = $true; opcional = $true; sub = 'A mais rápida'; d = @(
            'A &efornalha de netherita&r é a mais rápida de todas. Projeto para quem já tem netherita sobrando.'
            ''
            'Objetivo: fazer a fornalha de netherita.'
        ); item = 'ironfurnaces:netherite_furnace' }
        @{ t = 'Aumentos'; depois = 'Fornalha de ferro'; marco = $true; sub = 'Poderes extras'; d = @(
            'Os &eaumentos&r dão poderes à fornalha: velocidade, economia de combustível, alto-forno, defumador e mais.'
            ''
            'Coloque o aumento no espaço dele na tela da fornalha. Comece pelo de velocidade.'
            ''
            'Objetivo: fazer o aumento de velocidade.'
        ); item = 'ironfurnaces:augment_speed' }
        @{ t = 'Economia de combustível'; depois = 'Aumentos'; d = @(
            'O aumento de &eeconomia&r faz a fornalha gastar menos combustível para cozinhar a mesma coisa.'
            ''
            'Objetivo: fazer o aumento de economia de combustível.'
        ); item = 'ironfurnaces:augment_fuel' }
        @{ t = 'Alto-forno'; depois = 'Economia de combustível'; d = @(
            'O aumento de &ealto-forno&r derrete minérios mais rápido, como o alto-forno do jogo.'
            ''
            'Objetivo: fazer o aumento de alto-forno.'
        ); item = 'ironfurnaces:augment_blasting' }
        @{ t = 'Defumador'; depois = 'Alto-forno'; d = @(
            'O aumento de &edefumador&r cozinha comida mais rápido, como o defumador do jogo.'
            ''
            'Objetivo: fazer o aumento de defumador.'
        ); item = 'ironfurnaces:augment_smoking' }
        @{ t = 'Fábrica de fornalha'; depois = 'Defumador'; d = @(
            'O aumento de &efábrica&r deixa a fornalha trabalhar com vários itens de uma vez. Veja os detalhes no JEI.'
            ''
            'Objetivo: fazer o aumento de fábrica.'
        ); item = 'ironfurnaces:augment_factory' }
        @{ t = 'Fornalha geradora'; depois = 'Fábrica de fornalha'; opcional = $true; d = @(
            'O &eaumento gerador&r faz a fornalha queimar combustível para gerar &benergia&r. Veja no JEI.'
            ''
            'Objetivo: fazer o aumento gerador.'
        ); item = 'ironfurnaces:augment_generator' }
        @{ t = 'Copiador de ajustes'; depois = 'Aumentos'; opcional = $true; d = @(
            'O &ecopiador de ajustes&r copia os lados e os ajustes de uma fornalha para outra, sem refazer tudo.'
            ''
            'Objetivo: fazer o copiador de ajustes.'
        ); item = 'ironfurnaces:item_copy' }
    ) }
    @{ t = 'Dimensões'; g = 'Dimensões'; icone = 'minecraft:ender_eye'; sub = 'Outros mundos para visitar'; m = @(
        @{ t = 'Além do mundo normal'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Além do Nether e do End, o pack tem outros &emundos&r, cada um com bichos, minérios, chefes e itens que só existem nele.'
            ''
            'Este capítulo mostra &ecomo entrar&r em cada um. O passo a passo de cada mundo fica no capítulo dele, neste mesmo grupo.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Antes de viajar'; depois = 'Além do mundo normal'; d = @(
            'Outro mundo é outro perigo. Leve &ecomida&r, uma arma boa, uma armadura e blocos para tampar buracos ou fugir.'
            ''
            '&cNão durma em cama no Nether nem no End:&r ela explode.'
            ''
            '&7Se morrer, os seus itens ficam no chão onde você caiu. Volte rápido para pegar, porque eles somem depois de 5 minutos.&r'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Obsidiana'; depois = 'Antes de viajar'; d = @(
            'A moldura do portal do Nether é feita de &eobsidiana&r: 4 blocos de largura e 5 de altura, com os 4 cantos vazios.'
            ''
            'Obsidiana nasce quando água cai em uma fonte de lava parada. Só quebra com picareta de &ediamante&r (ou netherite).'
            ''
            'Objetivo: 10 obsidianas.'
        ); item = 'minecraft:obsidian'; q = 10 }
        @{ t = 'Isqueiro'; depois = 'Obsidiana'; d = @(
            'O &eisqueiro&r acende o portal: aperte o botão direito na obsidiana de baixo da moldura.'
            ''
            'Aperte &eR&r no item no JEI para ver como faz.'
            ''
            'Objetivo: fazer um isqueiro.'
        ); item = 'minecraft:flint_and_steel' }
        @{ t = 'Nether'; depois = 'Isqueiro'; marco = $true; sub = 'O mundo de fogo'; d = @(
            'Monte a moldura, use o isqueiro nela e entre no portal roxo.'
            ''
            'Lá tem &aouro, quartzo e restos antigos&r (para fazer netherite). &cCuidado:&r lava e ghasts matam rápido. Ande devagar e leve blocos para se proteger.'
            ''
            'Objetivo: entrar no Nether.'
        ); dim = 'minecraft:the_nether' }
        @{ t = 'Fortaleza do Nether'; depois = 'Nether'; d = @(
            'As &efortalezas&r são construções de tijolo escuro do Nether. Nelas moram os &eblazes&r, que dão as varetas de blaze para o próximo passo.'
            ''
            'Objetivo: achar uma fortaleza do Nether.'
        ); estrutura = 'minecraft:fortress' }
        @{ t = 'Olhos de ender'; depois = 'Fortaleza do Nether'; d = @(
            'O &eolho de ender&r aponta o caminho para o portal do End. Aperte &eR&r no item no JEI para ver o que ele leva.'
            ''
            'O portal usa até 12 olhos. Leve alguns a mais, porque cada um jogado pode quebrar.'
            ''
            'Objetivo: 12 olhos de ender.'
        ); item = 'minecraft:ender_eye'; q = 12 }
        @{ t = 'Fortaleza do End'; depois = 'Olhos de ender'; d = @(
            'Jogue um olho de ender para cima (botão direito). Ele voa na direção da &efortaleza&r. Ande atrás dele e jogue de novo.'
            ''
            'Quando o olho afundar no chão, cave ali. O portal fica em uma sala lá embaixo.'
            ''
            'Objetivo: achar a fortaleza do End.'
        ); estrutura = 'minecraft:stronghold' }
        @{ t = 'End'; depois = 'Fortaleza do End'; marco = $true; sub = 'O fim do jogo normal'; d = @(
            'Coloque um olho de ender em cada moldura vazia do portal (botão direito) e pule dentro.'
            ''
            '&cCuidado:&r o End tem ilhas soltas sobre o vazio. Leve muitos blocos, arco, flechas e poções.'
            ''
            'Objetivo: entrar no End.'
        ); dim = 'minecraft:the_end' }
        @{ t = 'Dragão do End'; depois = 'End'; forma = 'diamond'; d = @(
            'O &edragão&r tem cristais nas torres que curam a vida dele. Destrua os cristais primeiro, com flechas.'
            ''
            'Depois bata nele quando descer para o portal.'
            ''
            'Objetivo: derrotar o dragão do End.'
        ); mata = 'minecraft:ender_dragon' }
        @{ t = 'Mundos do pack'; depois = 'Antes de viajar'; marco = $true; sub = 'Cada um com o seu capítulo'; d = @(
            'O pack tem cinco mundos além dos do jogo normal: &eAether&r (o céu), &eTwilight Forest&r (a floresta do crepúsculo), &eUndergarden&r (o mundo de baixo), &eOtherside&r (as profundezas escuras) e &eEspaço&r (a Lua).'
            ''
            'Faça na ordem que quiser. Cada um explica o que fazer nele no capítulo dele.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Aether'; depois = 'Mundos do pack'; sub = 'O céu'; d = @(
            'Faça uma moldura de &eglowstone&r no formato do portal do Nether e jogue um &ebalde de água&r dentro dela. O portal azul abre.'
            ''
            'Ilhas flutuantes, três masmorras e chefes. Veja o capítulo &aAether&r.'
            ''
            'Objetivo: entrar no Aether.'
        ); dim = 'aether:the_aether' }
        @{ t = 'Twilight Forest'; depois = 'Aether'; sub = 'A floresta do crepúsculo'; d = @(
            'Faça uma poça de água &e2x2&r, cerque com &eflores&r e jogue um &ediamante&r dentro (tecla &eQ&r).'
            ''
            'Uma floresta em eterno pôr do sol, cheia de chefes. Veja o capítulo &aTwilight Forest&r.'
            ''
            'Objetivo: entrar na Twilight Forest.'
        ); dim = 'twilightforest:twilight_forest' }
        @{ t = 'Undergarden'; depois = 'Twilight Forest'; sub = 'O mundo de baixo'; d = @(
            'Monte uma moldura de &etijolos de pedra&r (ou de deepslate) no formato do portal do Nether e use o &eCatalyst&r nela. Aperte &eR&r no Catalyst para ver o que ele leva.'
            ''
            'Escuro, perigoso e com metais novos. Veja o capítulo &aUndergarden&r.'
            ''
            'Objetivo: entrar no Undergarden.'
        ); dim = 'undergarden:undergarden' }
        @{ t = 'Cidade antiga'; depois = 'Undergarden'; d = @(
            'As &ecidades antigas&r ficam bem fundo, no deepslate. São escuras e silenciosas: ande agachado (&eShift&r) e evite fazer barulho.'
            ''
            '&cPerigo:&r o &eWarden&r mora lá e mata em poucos golpes. Só entre com boa armadura e saída pronta.'
            ''
            'Objetivo: achar uma cidade antiga.'
        ); estrutura = 'minecraft:ancient_city' }
        @{ t = 'Otherside'; depois = 'Cidade antiga'; sub = 'Deeper Darker'; d = @(
            'O portal do &eOtherside&r abre com o &eHeart of the Deep&r, que o Warden deixa cair quando morre. Aperte &eU&r no item no JEI para ver onde usar.'
            ''
            'Do outro lado fica um mundo escuro e silencioso, cheio de criaturas do sculk.'
            ''
            'Objetivo: entrar no Otherside.'
        ); dim = 'deeperdarker:otherside' }
        @{ t = 'Espaço'; depois = 'Otherside'; sub = 'Lua, planetas e foguetes'; d = @(
            'Com o &eAd Astra&r você monta foguetes na &eNasa Workbench&r e voa para a Lua e outros planetas.'
            ''
            'É o mundo mais demorado. Aperte &eR&r no foguete (Tier 1 Rocket) no JEI para ver o que ele leva. Veja o capítulo &aEspaço&r.'
            ''
            'Objetivo: chegar na Lua.'
        ); dim = 'ad_astra:moon' }
    ) }
    @{ t = 'Aether'; g = 'Dimensões'; icone = 'aether:ambrosium_shard'; sub = 'Ilhas no céu, três masmorras e um chefe final'; m = @(
        @{ t = 'O que é o Aether'; marco = $true; sub = 'Comece por aqui'; d = @(
            '{image:aether:textures/item/materials/zanite_gemstone.png width:32 height:32 align:center}'
            'O &eAether&r é um mundo de &eilhas flutuantes&r sobre as nuvens, com bichos mansos, ferramentas e armaduras próprias e três masmorras com chefes.'
            ''
            'Aqui tudo está no alto. Os minérios têm nomes novos: ambrosium, zanite e gravitite.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Chegar no Aether'; depois = 'O que é o Aether'; d = @(
            'Faça uma moldura de &eglowstone&r no formato do portal do Nether e jogue um &ebalde de água&r dentro dela.'
            ''
            '&cCuidado:&r cair da beira de uma ilha leva de volta ao mundo normal, de bem alto. Ande agachado (&eShift&r) perto das bordas.'
            ''
            'Objetivo: entrar no Aether.'
        ); dim = 'aether:the_aether' }
        @{ t = 'Livro do saber'; depois = 'Chegar no Aether'; opcional = $true; sub = 'Tutorial do mod'; d = @(
            '{image:aether:textures/item/miscellaneous/book_of_lore.png width:32 height:32 align:center}'
            'O &eBook of Lore&r explica cada item e bloco do Aether em detalhe. Segure o livro e clique com o botão direito para abrir, depois escolha um item para ler sobre ele.'
            ''
            'Para fazer outro: aperte &eR&r no livro no JEI.'
            ''
            'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
        ); p = 'aether:book_of_lore' }
        @{ t = 'Ferramentas do céu'; depois = 'Chegar no Aether'; d = @(
            'Ferramentas normais rendem pouco aqui. Faça as do Aether: primeiro as de &eskyroot&r (a madeira do céu) e depois as de &eholystone&r (a pedra do céu).'
            ''
            'A Skyroot Pickaxe &edobra&r o que cai de holystone e de ambrosium. A Holystone Pickaxe também solta fragmentos de ambrosium ao quebrar.'
            ''
            'Aperte &eR&r na picareta no JEI para ver o que ela leva.'
            ''
            'Objetivo: fazer a picareta de holystone.'
        ); item = 'aether:holystone_pickaxe' }
        @{ t = 'Ambrosium'; depois = 'Ferramentas do céu'; d = @(
            '{image:aether:textures/item/materials/ambrosium_shard.png width:32 height:32 align:center}'
            'O &eAmbrosium Shard&r vem do &eAmbrosium Ore&r, o minério mais comum do Aether. Quebre com picareta de skyroot para dobrar o que cai.'
            ''
            'É o &acarvão&r do Aether: serve de combustível e de ingrediente. Comido, &acura&r um pouco de vida.'
            ''
            'Objetivo: 8 fragmentos de ambrosium.'
        ); item = 'aether:ambrosium_shard'; q = 8 }
        @{ t = 'Zanite'; depois = 'Ferramentas do céu'; d = @(
            'A &eZanite Gemstone&r é o ferro do Aether: serve para ferramentas, armadura, anéis e pingentes. Ela cai do &eZanite Ore&r, que é mais raro.'
            ''
            'Ferramentas de zanite ficam &amais rápidas&r quanto mais gastas, mas voltam a ficar lentas depois de consertadas.'
            ''
            'Objetivo: 3 gemas de zanite.'
        ); item = 'aether:zanite_gemstone'; q = 3 }
        @{ t = 'Altar'; depois = @('Ambrosium', 'Zanite'); marco = $true; sub = 'Encantar e consertar'; d = @(
            'O &eAltar&r encanta itens e conserta armaduras. Ele funciona com fragmentos de ambrosium como combustível.'
            ''
            'Faça com holystone e uma gema de zanite. Aperte &eR&r no altar no JEI para ver o formato.'
            ''
            'Objetivo: fazer o altar.'
        ); item = 'aether:altar' }
        @{ t = 'Gravitite'; depois = 'Altar'; d = @(
            'O &eGravitite Ore&r é o minério mais raro do Aether e flutua para cima quando não tem nada em cima dele.'
            ''
            'Ponha o minério no altar, com ambrosium de combustível, para fazer o &eEnchanted Gravitite&r. Com ele se faz o set de gravitite, que dá um &apulo extra alto&r quando você veste o set completo.'
            ''
            'Objetivo: 1 gravitite encantada.'
        ); item = 'aether:enchanted_gravitite' }
        @{ t = 'Gelo nos acessórios'; depois = 'Altar'; opcional = $true; d = @(
            'O &eFreezer&r usa &eicestone&r como combustível. Dentro dele, um anel ou pingente de ferro ou de ouro vira um de &egelo&r.'
            ''
            'Quem usa o &eIce Ring&r ou o &eIce Pendant&r congela a água e a lava onde pisa.'
            ''
            'Objetivo: criar um acessório de gelo.'
        ); conquista = 'aether:ice_accessory' }
        @{ t = 'Bichos do céu'; depois = 'Ferramentas do céu'; marco = $true; sub = 'Mansos e perigosos'; d = @(
            'As &emoas&r são aves grandes do Aether. Elas pulam várias vezes no ar e viram &amontaria&r.'
            ''
            'Quanto mais pulos a moa dá, mais rara ela é: a azul dá 3, a branca 4 e a preta 8.'
            ''
            'Objetivo: olhar uma moa.'
        ); olhaBicho = 'aether:moa' }
        @{ t = 'Ovo de moa'; depois = 'Bichos do céu'; d = @(
            'As moas botam &eovos&r. Há ovo azul, branco (sai de baús da masmorra de prata) e preto.'
            ''
            'Ponha o ovo na &eincubadora&r, que usa &eAmbrosium Torch&r de combustível. Demora um pouco. Aperte &eR&r na incubadora no JEI para ver o que ela leva.'
            ''
            'O filhote nasce com fome: dê uma &eAechor Petal&r (a pétala da Aechor Plant). Depois ponha uma &esela&r (saddle) nele para montar.'
            ''
            'Objetivo: chocar uma moa.'
        ); conquista = 'aether:incubate_moa' }
        @{ t = 'Voar de moa preta'; depois = 'Ovo de moa'; opcional = $true; d = @(
            'A &emoa preta&r é a mais rara e a que dá mais pulos no ar (8).'
            ''
            'Você precisa do ovo preto, que é raro. Choque como o ovo comum e monte nela com uma sela.'
            ''
            'Objetivo: montar em uma moa preta.'
        ); conquista = 'aether:black_moa' }
        @{ t = 'Porco voador'; depois = 'Bichos do céu'; opcional = $true; d = @(
            'O &ePhyg&r é um porco com asas. Coloque uma &esela&r (saddle) nele com o botão direito e monte.'
            ''
            'Objetivo: montar em um phyg.'
        ); conquista = 'aether:mount_phyg' }
        @{ t = 'Cockatrice'; depois = 'Bichos do céu'; d = @(
            '&cPerigo:&r a &eCockatrice&r é uma ave hostil do Aether. Olhe de longe, atrás de um bloco, e só chegue perto com escudo e armadura.'
            ''
            'Objetivo: olhar uma cockatrice.'
        ); olhaBicho = 'aether:cockatrice' }
        @{ t = 'Nuvem azul'; depois = 'Bichos do céu'; opcional = $true; d = @(
            'A &eBlue Aercloud&r é uma nuvem azul bem perto do chão. Quem pula nela é lançado para o alto: é o jeito mais rápido de chegar em ilhas altas.'
            ''
            'Objetivo: olhar uma nuvem azul.'
        ); observa = 'aether:blue_aercloud' }
        @{ t = 'Masmorra de bronze'; depois = 'Gravitite'; marco = $true; sub = 'Primeira masmorra'; d = @(
            'A &eBronze Dungeon&r é feita de pedra cinza esculpida (Carved Stone). O chefe é o &eSlider&r.'
            ''
            '&cCuidado:&r as salas têm armadilhas. Leve armadura boa, comida e uma picareta.'
            ''
            'Objetivo: entrar na masmorra de bronze.'
        ); estrutura = 'aether:bronze_dungeon' }
        @{ t = 'Slider'; depois = 'Masmorra de bronze'; forma = 'diamond'; d = @(
            'O &eSlider&r é um bloco gigante que desliza pela sala. Ele só leva dano de &epicareta&r: use a melhor que tiver.'
            ''
            'Saia do caminho quando ele avançar. Ele deixa cair a &eBronze Dungeon Key&r. Use a chave no &eTreasure Chest&r que aparece depois da luta.'
            ''
            'Objetivo: derrotar o Slider.'
        ); mata = 'aether:slider' }
        @{ t = 'Martelo dos deuses'; depois = 'Slider'; opcional = $true; d = @(
            'O &eHammer of Kingbdogz&r pode sair do baú da masmorra de bronze. Ele atira projéteis pesados nos bichos.'
            ''
            'Objetivo: ter o martelo.'
        ); item = 'aether:hammer_of_kingbdogz' }
        @{ t = 'Masmorra de prata'; depois = 'Slider'; marco = $true; sub = 'A Rainha Valquíria'; d = @(
            'A &eSilver Dungeon&r é feita de &eAngelic Stone&r e flutua acima do terreno. Dentro moram as &evalquírias&r.'
            ''
            'Vá com armadura boa e escudo. O desafio é longo: leve comida e poções de cura.'
            ''
            'Objetivo: entrar na masmorra de prata.'
        ); estrutura = 'aether:silver_dungeon' }
        @{ t = 'Rainha Valquíria'; depois = 'Masmorra de prata'; forma = 'diamond'; d = @(
            'No fim do templo espera a &eValkyrie Queen&r. Quando ela cair, o Treasure Chest abre com a chave que ela deixa.'
            ''
            'O baú pode ter a &eRegeneration Stone&r (cura quem usa), armas e outros tesouros.'
            ''
            'Objetivo: derrotar a Rainha Valquíria.'
        ); mata = 'aether:valkyrie_queen' }
        @{ t = 'Masmorra de ouro'; depois = 'Rainha Valquíria'; marco = $true; sub = 'O chefe final do Aether'; d = @(
            'A &eGold Dungeon&r fica em uma ilha. O interior é de &eHellfire Stone&r, que só quebra depois que o chefe morre. O chefe é o &eSun Spirit&r.'
            ''
            '&cCuidado:&r leve armadura boa, comida e poções. Esta é a masmorra mais difícil.'
            ''
            'Objetivo: entrar na masmorra de ouro.'
        ); estrutura = 'aether:gold_dungeon' }
        @{ t = 'Espírito do Sol'; depois = 'Masmorra de ouro'; forma = 'diamond'; d = @(
            'O &eSun Spirit&r é o chefe final do Aether e solta fogo em você. Ele só leva dano quando está &acongelado&r: o jogo avisa na tela quando for a hora de bater.'
            ''
            'No baú do fim ficam a &ePhoenix Armor&r e o &eEnchanted Gravitite&r.'
            ''
            'Objetivo: derrotar o Espírito do Sol.'
        ); mata = 'aether:sun_spirit' }
        @{ t = 'Dormir no céu'; depois = 'Espírito do Sol'; d = @(
            'Faça uma &eSkyroot Bed&r (lã mais tábuas de skyroot; aperte &eR&r no item no JEI). Ela só pula a noite se você dormir de noite.'
            ''
            'De dia, ela só marca o seu ponto de volta no Aether. Não dá para dormir com monstro por perto.'
            ''
            'Objetivo: dormir no Aether.'
        ); conquista = 'aether:aether_sleep' }
        @{ t = 'Armadura de fênix'; depois = 'Espírito do Sol'; opcional = $true; d = @(
            'A &ePhoenix Armor&r vem do baú da masmorra de ouro. Com as 5 peças, você fica &aresistente ao fogo&r e nada na lava.'
            ''
            '&cCuidado:&r em contato com a água, a armadura vira obsidiana.'
            ''
            'Objetivo: conseguir a armadura de fênix.'
        ); conquista = 'aether:phoenix_armor' }
        @{ t = 'Vila do Aether'; depois = 'Ferramentas do céu'; opcional = $true; sub = 'Aether Villages'; d = @(
            'Pelas ilhas do Aether tem uma &ecidadela&r grande, com moradores e baús.'
            ''
            'Objetivo: achar a cidadela do Aether.'
        ); estrutura = 'aether_villages:olympic_citadel' }
    ) }
    @{ t = 'Deep Aether'; g = 'Dimensões'; icone = 'deep_aether:skyjade'; sub = 'Mais biomas, bichos e uma masmorra nova no Aether'; m = @(
        @{ t = 'O que é o Deep Aether'; depois = 'Aether > Chegar no Aether'; marco = $true; sub = 'Comece por aqui'; d = @(
            '{image:deep_aether:textures/item/skyjade.png width:32 height:32 align:center}'
            'O &eDeep Aether&r acrescenta ao Aether &ebiomas novos&r, bichos, um metal (a &eJade Celeste&r, ou skyjade), uma masmorra de latão e armaduras.'
            ''
            'Tudo fica no mesmo mundo do Aether: entre pelo mesmo portal.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Explorar o Aether'; depois = 'O que é o Deep Aether'; d = @(
            'Ande pelo Aether e visite 10 biomas: os 4 de skyroot do Aether original (floresta, bosque, prado e mata) e 6 do Deep Aether (Floresta Brilhariso, Campos de Lavandérea, Floresta Brilhariso Azul, Floresta Brilhariso Mítica, Pântano Venenoso e Colinas Douradas).'
            ''
            'O jogo avisa quando você entra em um bioma novo. Ao completar a lista, sai a conquista &aAtrações Paradisíacas&r.'
            ''
            'Objetivo: visitar todos os biomas do Aether.'
        ); conquista = 'deep_aether:explore_aether' }
        @{ t = 'Floresta Aerglow'; depois = 'Explorar o Aether'; opcional = $true; d = @(
            'A &eFloresta Brilhariso&r (aerglow forest) é um dos biomas novos do Deep Aether. O nome dela aparece na tela quando você entra.'
            ''
            'Objetivo: visitar a Floresta Brilhariso.'
        ); bioma = 'deep_aether:aerglow_forest' }
        @{ t = 'Codorna'; depois = 'Explorar o Aether'; d = @(
            'A &ecodorna&r é a galinha do Aether. Ela solta &ecodorna crua&r e bota &eovos de codorna&r, que dá para comer.'
            ''
            'Chegue perto de uma e olhe para ela.'
            ''
            'Objetivo: olhar uma codorna.'
        ); olhaBicho = 'deep_aether:quail' }
        @{ t = 'Skyjade'; depois = 'Explorar o Aether'; marco = $true; sub = 'Metal novo'; d = @(
            'O &eMinério de Jade Celeste&r fica dentro das ilhas, na pedra (holystone). Quebre com picareta de &eferro&r ou melhor: ele solta a &eJade Celeste&r direto, sem fornalha.'
            ''
            'Se não achar, aperte &eU&r na Jade Celeste no JEI para ver de onde ela vem.'
            ''
            'Objetivo: 4 Jades Celestes.'
        ); item = 'deep_aether:skyjade'; q = 4 }
        @{ t = 'Ferramentas de skyjade'; depois = 'Skyjade'; d = @(
            'A picareta de Jade Celeste minera pedra mais rápido que a de diamante, mas fica mais lenta conforme gasta.'
            ''
            'Aperte &eR&r na Picareta de Jade Celeste no JEI para ver a receita. Ela usa Jade Celeste e gravetos de skyroot.'
            ''
            'Objetivo: fazer a Picareta de Jade Celeste.'
        ); item = 'deep_aether:skyjade_pickaxe' }
        @{ t = 'Armadura de skyjade'; depois = 'Ferramentas de skyjade'; opcional = $true; d = @(
            'O Peitoral de Jade Celeste protege muito, mas tem pouca durabilidade e protege menos conforme gasta.'
            ''
            'Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: fazer o Peitoral de Jade Celeste.'
        ); item = 'deep_aether:skyjade_chestplate' }
        @{ t = 'Masmorra de latão'; depois = 'Ferramentas de skyjade'; marco = $true; sub = 'A masmorra do Deep Aether'; d = @(
            'A &eMasmorra de Latão&r fica nas &enuvens&r, bem no alto do Aether. O chefe dela é o &eOlho da Tempestade&r.'
            ''
            '&cCuidado:&r leve armadura boa, comida e poções. Sem isso, é fácil morrer lá dentro.'
            ''
            'Objetivo: entrar na Masmorra de Latão.'
        ); estrutura = 'deep_aether:brass_dungeon' }
        @{ t = 'Chefe da tempestade'; depois = 'Masmorra de latão'; forma = 'diamond'; d = @(
            'Vença o &eOlho da Tempestade&r, o chefe da masmorra. Ele solta a &eChave de Latão&r, que abre o baú do tesouro.'
            ''
            'A conquista que o jogo marca se chama &aRei da Tempestade&r.'
            ''
            'Objetivo: vencer o Olho da Tempestade.'
        ); conquista = 'deep_aether:brass_dungeon' }
        @{ t = 'Armadura de tempestade'; depois = 'Chefe da tempestade'; opcional = $true; d = @(
            'A armadura da tempestade vem em um baú da masmorra ou do molde de ferraria com uma &eChapa de Aço dos Ventos&r e uma peça de Jade Celeste.'
            ''
            'Ela segura quase toda a repulsão que você sofreria e empurra quem te ataca.'
            ''
            'Aperte &eR&r no Peitoral da Tempestade para ver como se faz.'
            ''
            'Objetivo: ter o Peitoral da Tempestade.'
        ); item = 'deep_aether:stormforged_chestplate' }
        @{ t = 'Lingote de stratus'; depois = 'Chefe da tempestade'; marco = $true; sub = 'O metal final'; d = @(
            'O &eLingote de Stratus&r é o metal final. Ele leva 5 &eaeronuvens cromáticas&r, 1 gravitita, 1 gema de zanita, 1 fragmento de ambrosia e 1 Jade Celeste.'
            ''
            'A aeronuvem cromática sai de uma &eAeronuvem Esterlina&r encantada no altar (Altar do Aether). Aperte &eR&r no lingote para ver tudo.'
            ''
            'Objetivo: 1 Lingote de Stratus.'
        ); item = 'deep_aether:stratus_ingot' }
        @{ t = 'Armadura de stratus'; depois = 'Lingote de stratus'; d = @(
            'A armadura de stratus é um upgrade da armadura de gravitita. Você usa a peça de gravitita, o Lingote de Stratus e o &eMolde de Ferraria de Stratus&r em uma mesa de ferraria.'
            ''
            'O molde fica em Masmorras de Ouro. A conquista &aCubra-me de Nuvens&r pede as 4 peças.'
            ''
            'Objetivo: ter a armadura de stratus completa.'
        ); conquista = 'deep_aether:stratus_armor' }
        @{ t = 'Campeão do Aether'; depois = 'Armadura de stratus'; marco = $true; forma = 'diamond'; sub = 'Fim do Deep Aether'; d = @(
            'A conquista &aCampeão do Aether&r pede vencer &etodos os chefes do Aether sem levar nenhum golpe&r: Slider, Olho da Tempestade, Valquíria Rainha e Espírito do Sol.'
            ''
            'Vá bem preparado e use escudo.'
            ''
            'Objetivo: virar campeão do Aether.'
        ); conquista = 'deep_aether:aether_champion' }
    ) }
    @{ t = 'Twilight Forest'; g = 'Dimensões'; icone = 'twilightforest:naga_scale'; sub = 'Chefes em ordem: cada um libera a próxima região'; m = @(
        @{ t = 'O que é a Twilight Forest'; marco = $true; sub = 'Comece por aqui'; d = @(
            '{image:twilightforest:textures/item/naga_scale.png width:32 height:32 align:center}'
            'A &eTwilight Forest&r é uma floresta em eterno pôr do sol, cheia de &eestruturas&r, bichos novos e &echefes&r em sequência.'
            ''
            'Algumas estruturas têm uma &ebarreira mágica&r: você precisa vencer o chefe anterior para abrir. Siga a ordem deste capítulo.'
            ''
            '&cLeve comida, cama e armadura: é fácil se perder.&r'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Entrar no crepúsculo'; depois = 'O que é a Twilight Forest'; d = @(
            'Faça uma poça de &eágua&r em um buraco no chão, com terra em volta, e coloque &eflores&r ou plantas em volta. Depois jogue um &ediamante&r na água (tecla &eQ&r).'
            ''
            'Se o portal não abrir, o jogo avisa na tela: confira se a poça está cercada.'
            ''
            'Objetivo: entrar na Twilight Forest.'
        ); dim = 'twilightforest:twilight_forest' }
        @{ t = 'Livro da cozinha do crepúsculo'; depois = 'Entrar no crepúsculo'; opcional = $true; sub = 'Tutorial do Twilight Delight'; d = @(
            'O livro do &eTwilight Delight&r ensina as comidas feitas com o que você acha na Twilight Forest.'
            ''
            'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
        ); p = 'patchouli:guide_book'; livro = 'twilightdelight:twilight_guide' }
        @{ t = 'Colinas ocas'; depois = 'Entrar no crepúsculo'; d = @(
            'As &eColinas Ocas&r (pequena, média e grande) são montes de terra com uma entrada. Comece pela &eColina Oca Pequena&r.'
            ''
            'Entre e explore por dentro.'
            ''
            'Objetivo: entrar em uma Colina Oca Pequena.'
        ); estrutura = 'twilightforest:small_hollow_hill' }
        @{ t = 'Ironwood'; depois = 'Entrar no crepúsculo'; d = @(
            '{image:twilightforest:textures/item/ironwood_ingot.png width:32 height:32 align:center}'
            'A &eBarra de Madeira-Ferro&r (ironwood) é o primeiro metal da floresta. Você faz ela na fornalha com &eMadeira-ferro bruta&r.'
            ''
            'Aperte &eR&r na barra para ver a receita completa.'
            ''
            'Objetivo: 4 Barras de Madeira-Ferro.'
        ); item = 'twilightforest:ironwood_ingot'; q = 4 }
        @{ t = 'Equipamento de viajante'; depois = 'Entrar no crepúsculo'; opcional = $true; d = @(
            'A &earmadura de viajante&r (Traveller''s) é feita com couro curtido (&eTanned Leather&r) e fio.'
            ''
            'Aperte &eR&r em Traveller''s Boots para ver a receita.'
            ''
            'Objetivo: fazer uma peça de equipamento de viajante.'
        ); conquista = 'twilightforest:craft_travellers_gear' }
        @{ t = 'Corvo'; depois = 'Entrar no crepúsculo'; d = @(
            'O &eCorvo&r é um pássaro da floresta. Ele solta &epenas de corvo&r, usadas no mapa mágico.'
            ''
            'Objetivo: olhar um corvo.'
        ); olhaBicho = 'twilightforest:raven' }
        @{ t = 'Pena de corvo'; depois = 'Corvo'; d = @(
            'Derrote corvos para pegar uma &ePena de Corvo&r.'
            ''
            'Objetivo: 1 Pena de Corvo.'
        ); item = 'twilightforest:raven_feather' }
        @{ t = 'Torchberries'; depois = 'Pena de corvo'; d = @(
            'As &eBagas de Tocha&r (torchberries) crescem em plantas da floresta e brilham. Colha da planta.'
            ''
            'Objetivo: 1 Baga de Tocha.'
        ); item = 'twilightforest:torchberries' }
        @{ t = 'Foco do mapa'; depois = 'Torchberries'; d = @(
            '{image:twilightforest:textures/item/magic_map_focus.png width:32 height:32 align:center}'
            'O &eFoco do Mapa Mágico&r leva 1 pena de corvo, 1 baga de tocha e 1 pó de glowstone. É só juntar os três na bancada de trabalho.'
            ''
            'Objetivo: fazer o Foco do Mapa Mágico.'
        ); conquista = 'twilightforest:magic_map_focus' }
        @{ t = 'Mapa mágico'; depois = 'Foco do mapa'; marco = $true; sub = 'Ache os chefes'; d = @(
            'O &eMapa Mágico&r ajuda a &eachar as estruturas&r da floresta. Faça com o foco no meio e 8 papéis em volta (aperte &eR&r no mapa para ver).'
            ''
            'Segure o mapa e ande: ele vai se preenchendo.'
            ''
            'Objetivo: fazer o Mapa Mágico.'
        ); conquista = 'twilightforest:magic_map' }
        @{ t = 'Pátio da Naga'; depois = 'Mapa mágico'; d = @(
            'Use o mapa para achar o &ePátio da Naga&r, uma área aberta na floresta onde vive o chefe.'
            ''
            'Objetivo: chegar ao Pátio da Naga.'
        ); estrutura = 'twilightforest:naga_courtyard' }
        @{ t = 'Naga'; depois = 'Pátio da Naga'; marco = $true; forma = 'diamond'; sub = 'Chefe 1'; d = @(
            'A &eNaga&r é uma cobra gigante. Fique longe do corpo dela e bata quando ela passar.'
            ''
            'Ela solta &eEscamas da Naga&r, que abrem a barreira da torre do Lich.'
            ''
            'Objetivo: derrotar a Naga.'
        ); mata = 'twilightforest:naga' }
        @{ t = 'Armadura de naga'; depois = 'Naga'; opcional = $true; d = @(
            'Com as escamas você faz a &eTúnica de Escama da Naga&r e as &eCalças de Escama da Naga&r.'
            ''
            'Aperte &eR&r em cada peça para ver a receita.'
            ''
            'Objetivo: fazer a túnica e as calças de Escama da Naga.'
        ); conquista = 'twilightforest:naga_armors' }
        @{ t = 'Torre do Lich'; depois = 'Naga'; d = @(
            'A &eTorre do Lich&r é alta e tem uma barreira mágica. Com a Escama da Naga você passa. Suba até o topo.'
            ''
            'Objetivo: chegar à Torre do Lich.'
        ); estrutura = 'twilightforest:lich_tower' }
        @{ t = 'Lich'; depois = 'Torre do Lich'; marco = $true; forma = 'diamond'; sub = 'Chefe 2'; d = @(
            'O &eLich&r mora no topo da torre.'
            ''
            '&cPerigo:&r ele ataca de longe e chama ajudantes.'
            ''
            'Ele solta um &ecetro&r. Os cetros protegem de perigos de outras regiões: os mosquitos do pântano, a escuridão da floresta negra e o frio da floresta de neve.'
            ''
            'Objetivo: derrotar o Lich.'
        ); mata = 'twilightforest:lich' }
        @{ t = 'Quatro cetros'; depois = 'Lich'; opcional = $true; d = @(
            'Junte os &equatro cetros&r: do Crepúsculo, da Drenagem de Vida, Zumbi e da Fortificação.'
            ''
            'O Lich solta um deles. Aperte &eU&r em cada cetro para ver de onde vem.'
            ''
            'Objetivo: ter os quatro cetros.'
        ); conquista = 'twilightforest:lich_scepters' }
        @{ t = 'Labirinto do minotauro'; depois = 'Lich'; sub = 'No pântano'; d = @(
            'O &eLabirinto&r fica no pântano, embaixo da terra, e é feito de pedra. Leve tochas para não se perder.'
            ''
            'Objetivo: entrar no Labirinto.'
        ); estrutura = 'twilightforest:labyrinth' }
        @{ t = 'Minoshroom'; depois = 'Labirinto do minotauro'; marco = $true; forma = 'diamond'; sub = 'Chefe 3'; d = @(
            'No fundo do labirinto vive o &eMinogumelo&r (Minoshroom), um minotauro de cogumelo.'
            ''
            'Ele solta o &eEstrogonofe de Carne&r e às vezes o Machado de Minotauro de Diamante.'
            ''
            'Objetivo: derrotar o Minogumelo.'
        ); mata = 'twilightforest:minoshroom' }
        @{ t = 'Mesa de desmontar'; depois = 'Minoshroom'; opcional = $true; d = @(
            'A &eBancada de Desfabricação&r (Uncrafting Table) desfaz itens e devolve os materiais. Ela também recria, repara e passa encantamento entre peças.'
            ''
            'Para fazer, você precisa de um &eFoco do Mapa de Labirinto&r, que o Minogumelo às vezes solta.'
            ''
            'Objetivo: fazer a Bancada de Desfabricação.'
        ); item = 'twilightforest:uncrafting_table' }
        @{ t = 'Estrogonofe de Meef'; depois = 'Minoshroom'; forma = 'heart'; d = @(
            'O &eEstrogonofe de Carne&r (Meef Stroganoff) é solto pelo Minogumelo.'
            ''
            'Comer ele prepara o corpo para o calor do &ePântano de Fogo&r. A conquista se chama &aO Poderoso Estrogonofe&r.'
            ''
            'Objetivo: ter um Estrogonofe de Carne.'
        ); item = 'twilightforest:meef_stroganoff' }
        @{ t = 'Covil da Hidra'; depois = 'Estrogonofe de Meef'; sub = 'Pântano de fogo'; d = @(
            'O &eCovil da Hidra&r fica no &ePântano de Fogo&r. Coma o estrogonofe antes de entrar.'
            ''
            'Objetivo: chegar ao Covil da Hidra.'
        ); estrutura = 'twilightforest:hydra_lair' }
        @{ t = 'Hidra'; depois = 'Covil da Hidra'; marco = $true; forma = 'diamond'; sub = 'Chefe 4'; d = @(
            'A &eHidra&r é um chefe grande com várias cabeças.'
            ''
            '&cPerigo:&r o Pântano de Fogo queima. Leve comida.'
            ''
            'Ela solta &eSangue Ardente&r e costela de Hidra.'
            ''
            'Objetivo: derrotar a Hidra.'
        ); mata = 'twilightforest:hydra' }
        @{ t = 'Ferramentas de fogo'; depois = 'Hidra'; opcional = $true; d = @(
            'Com o &eSangue Ardente&r e ferro você faz a &eBarra Ardente&r (aperte &eR&r para ver). Ela vira ferramentas e armadura que queimam o inimigo.'
            ''
            'A conquista &aGalões de Sangue e Lágrimas&r pede a armadura completa e também a picareta ou a espada ardente.'
            ''
            'Objetivo: fazer o conjunto ardente.'
        ); conquista = 'twilightforest:fiery_set' }
    ) }
    @{ t = 'Twilight Forest 2: torres e gelo'; g = 'Dimensões'; icone = 'twilightforest:knightmetal_ingot'; sub = 'Floresta escura, neve e planaltos'; m = @(
        @{ t = 'Três caminhos'; depois = 'Twilight Forest > Lich'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Depois do Lich a floresta abre dois caminhos novos: a &eFloresta Sombria&r (cavaleiros e torre negra) e a &eFloresta Nevada&r (Iéti e palácio). Você pode fazer em qualquer ordem.'
            ''
            'Vencer o Ur-Ghast, a Rainha da Neve e a Hidra abre os &ePlanaltos&r.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Floresta escura'; depois = 'Três caminhos'; d = @(
            'A &eFloresta Sombria&r tem árvores escuras que bloqueiam a luz. Monstros aparecem mesmo de dia.'
            ''
            '&cLeve tochas e uma arma boa.&r'
            ''
            'Objetivo: visitar a Floresta Sombria.'
        ); bioma = 'twilightforest:dark_forest' }
        @{ t = 'Fortaleza dos cavaleiros'; depois = 'Floresta escura'; d = @(
            'A &eFortaleza do Cavaleiro&r fica dentro da Floresta Sombria. Explore a floresta a pé até o jogo avisar a estrutura.'
            ''
            'Objetivo: entrar na Fortaleza do Cavaleiro.'
        ); estrutura = 'twilightforest:knight_stronghold' }
        @{ t = 'Cavaleiros fantasmas'; depois = 'Fortaleza dos cavaleiros'; forma = 'diamond'; d = @(
            'Na fortaleza vivem os &eCavaleiros Espectrais&r, chefes que deixam um troféu. Derrote todos eles.'
            ''
            'Isso libera os aparelhos da &etorre de carminite&r (a Torre Negra).'
            ''
            'Objetivo: derrotar todos os cavaleiros espectrais.'
        ); conquista = 'twilightforest:progress_knights' }
        @{ t = 'Knightmetal'; depois = 'Cavaleiros fantasmas'; d = @(
            'Os monstros da fortaleza deixam &eFragmentos de Armadura&r. Junte 9 deles na bancada para fazer um &eConjunto de Fragmentos de Armadura&r e leve ele ao forno.'
            ''
            'O resultado é a &eBarra de Metal de Cavaleiro&r, usada em ferramentas e armadura fortes. Aperte &eR&r na barra para ver as receitas.'
            ''
            'Objetivo: 1 barra de metal de cavaleiro.'
        ); item = 'twilightforest:knightmetal_ingot' }
        @{ t = 'Torre escura'; depois = 'Cavaleiros fantasmas'; d = @(
            'A &eTorre Negra&r fica no centro da Floresta Sombria e tem armadilhas dentro. Leve armadura e poções.'
            ''
            'Objetivo: chegar à Torre Negra.'
        ); estrutura = 'twilightforest:dark_tower' }
        @{ t = 'Ur-Ghast'; depois = 'Torre escura'; marco = $true; forma = 'diamond'; sub = 'Chefe da torre escura'; d = @(
            'No topo da torre, mate os ghasts que rodeiam a &eArmadilha de Ghast&r e ative ela. Isso puxa o &eUr-Ghast&r do céu.'
            ''
            'Depois de derrotar o chefe, toque nas lágrimas vermelhas dele para registrar o progresso.'
            ''
            'Objetivo: derrotar o Ur-Ghast.'
        ); mata = 'twilightforest:ur_ghast' }
        @{ t = 'Floresta de neve'; depois = 'Três caminhos'; d = @(
            'A &eFloresta Nevada&r é fria e silenciosa. Leve comida e luz.'
            ''
            'Objetivo: visitar a Floresta Nevada.'
        ); bioma = 'twilightforest:snowy_forest' }
        @{ t = 'Caverna do Yeti'; depois = 'Floresta de neve'; d = @(
            'A &eCaverna do Iéti&r fica na Floresta Nevada.'
            ''
            'Os &eIétis&r de dentro soltam &ePelo Ártico&r, que serve para a armadura.'
            ''
            'Objetivo: entrar na Caverna do Iéti.'
        ); estrutura = 'twilightforest:yeti_cave' }
        @{ t = 'Yeti alfa'; depois = 'Caverna do Yeti'; forma = 'diamond'; sub = 'Floresta de neve'; d = @(
            'Na caverna vive o &eIéti Alfa&r. Ele solta &ePelo de Iéti Alfa&r, que protege do frio da &eGeleira&r.'
            ''
            'Leve armadura e comida. Fique em movimento e bata de longe quando puder.'
            ''
            'Objetivo: derrotar o Iéti Alfa.'
        ); mata = 'twilightforest:alpha_yeti' }
        @{ t = 'Armadura ártica'; depois = 'Yeti alfa'; opcional = $true; d = @(
            'O &ePelo Ártico&r (dos Iétis e Lobos do Inverno) vira armadura. A &eJaqueta Ártica&r usa 8 pelos.'
            ''
            'Aperte &eR&r na jaqueta no JEI para ver o desenho na bancada.'
            ''
            'Objetivo: fazer a Jaqueta Ártica.'
        ); item = 'twilightforest:arctic_chestplate' }
        @{ t = 'Palácio da Aurora'; depois = 'Yeti alfa'; d = @(
            'O &ePalácio Aurora&r fica na &eGeleira do Crepúsculo&r. Explore a neve a pé até o jogo avisar a estrutura.'
            ''
            'Objetivo: chegar ao Palácio Aurora.'
        ); estrutura = 'twilightforest:aurora_palace' }
        @{ t = 'Rainha da Neve'; depois = 'Palácio da Aurora'; marco = $true; forma = 'diamond'; sub = 'Chefe do palácio'; d = @(
            'No topo do palácio está a &eRainha da Neve&r. Leve armadura boa e poções.'
            ''
            'Objetivo: derrotar a Rainha da Neve.'
        ); mata = 'twilightforest:snow_queen' }
        @{ t = 'Planaltos'; depois = @('Ur-Ghast', 'Rainha da Neve', 'Twilight Forest > Hidra'); marco = $true; sub = 'Fim da chuva ácida'; d = @(
            'Matar o &eUr-Ghast&r, a &eRainha da Neve&r e a &eHidra&r limpa a chuva ácida e abre os &ePlanaltos do Crepúsculo&r.'
            ''
            'Objetivo: abrir os Planaltos.'
        ); conquista = 'twilightforest:progress_merge' }
        @{ t = 'Cavernas dos trolls'; depois = 'Planaltos'; d = @(
            'As &eCavernas dos Trolls&r ficam nos Planaltos do Crepúsculo. Lá vivem os &eTrolls&r.'
            ''
            'Mate um troll para ganhar os &eFeijões Mágicos&r.'
            ''
            'Objetivo: entrar em uma Caverna dos Trolls.'
        ); estrutura = 'twilightforest:troll_cave' }
        @{ t = 'Pé de feijão'; depois = 'Cavernas dos trolls'; d = @(
            'Use os &eFeijões Mágicos&r no solo luminoso embaixo das nuvens. Um &ePé de Feijão Enorme&r cresce e leva você até as nuvens.'
            ''
            'Objetivo: subir o Pé de Feijão.'
        ); conquista = 'twilightforest:beanstalk' }
        @{ t = 'Gigante'; depois = 'Pé de feijão'; d = @(
            'Nas nuvens vivem os &eMineiros Gigantes&r. Derrote um e pegue a &ePicareta do Gigante&r que ele solta.'
            ''
            'Objetivo: derrotar um Mineiro Gigante.'
        ); mata = 'twilightforest:giant_miner' }
        @{ t = 'Lâmpada de cinzas'; depois = 'Gigante'; marco = $true; d = @(
            'Volte às Cavernas dos Trolls com a picareta e procure o cofre dos trolls. Lá dentro está a &eLâmpada de Cinzas&r, que queima as barreiras de espinhos.'
            ''
            '&7Por enquanto este é o fim da história do Twilight. O resto dos Planaltos ainda está em construção no mod.&r'
            ''
            'Objetivo: pegar a Lâmpada de Cinzas.'
        ); conquista = 'twilightforest:progress_troll' }
        @{ t = 'Labirinto de sebes'; depois = 'Três caminhos'; opcional = $true; d = @(
            'O &eLabirinto de Cobertura&r tem baús e &eAranhas de Cobertura&r. Ele aparece em bosques e florestas comuns da dimensão.'
            ''
            'Objetivo: entrar no Labirinto de Cobertura.'
        ); estrutura = 'twilightforest:hedge_maze' }
    ) }
    @{ t = 'Undergarden'; g = 'Dimensões'; icone = 'undergarden:catalyst'; sub = 'Um mundo escuro embaixo de tudo'; m = @(
        @{ t = 'O Undergarden'; marco = $true; sub = 'Uma dimensão nova'; d = @(
            'O &eUndergarden&r é uma dimensão &eescura&r, embaixo de tudo, com cavernas, cogumelos gigantes e criaturas podres.'
            ''
            'Ele tem metais próprios, armas novas e chefes. Leve armadura de ferro ou melhor, comida e muitas tochas.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Catalisador'; depois = 'O Undergarden'; d = @(
            '{image:undergarden:textures/item/catalyst.png width:32 height:32 align:center}'
            'O &eCatalisador&r é a chave do portal. Ele leva &e4 lingotes de cobre&r, &e4 pedras&r e &e1 pérola do Fim&r.'
            ''
            'Aperte &eR&r no item no JEI para ver o desenho na bancada.'
            ''
            'Objetivo: fazer o Catalisador.'
        ); item = 'undergarden:catalyst' }
        @{ t = 'Entrar no Undergarden'; depois = 'Catalisador'; d = @(
            'Monte uma moldura no formato do portal do Nether com &etijolos de pedra&r (ou tijolos de ardósia, entre outros). Segure o Catalisador e clique com o &ebotão direito&r na moldura.'
            ''
            'Se o portal não acender, confira se a moldura está completa e só com blocos permitidos.'
            ''
            'Lá é escuro o tempo todo. Ponha &etochas&r por onde passar para achar a volta.'
            ''
            'Objetivo: entrar no Undergarden.'
        ); dim = 'undergarden:undergarden'; p = 'minecraft:torch'; n = 16 }
        @{ t = 'Cuidado com os podres'; depois = 'Entrar no Undergarden'; d = @(
            'Os &ePodres&r são os monstros do Undergarden. O &ePodrito&r é o mais fraco deles.'
            ''
            'Olhe para um Podrito de longe. Depois decida se enfrenta ou foge.'
            ''
            'Objetivo: olhar para um Podrito.'
        ); olhaBicho = 'undergarden:rotling' }
        @{ t = 'Estilingue'; depois = 'Entrar no Undergarden'; d = @(
            'O &eEstilingue&r atira &eseixos&r e outras munições que você acha por lá. Ele faz o dano de longe.'
            ''
            'A receita pede um &eGalho Retorcido&r (cai das folhas de madeira ondulante) e gravetos. Aperte &eR&r no JEI.'
            ''
            'Objetivo: fazer o Estilingue.'
        ); item = 'undergarden:slingshot' }
        @{ t = 'Primeiro tiro'; depois = 'Estilingue'; d = @(
            'Segure o &ebotão direito&r para esticar o estilingue e solte para atirar. Os &eseixos de rocha das profundezas&r são a munição mais fácil.'
            ''
            'Objetivo: atirar um seixo em algo.'
        ); conquista = 'undergarden:undergarden/shoot_slingshot' }
        @{ t = 'Minério'; depois = 'Entrar no Undergarden'; d = @(
            'A pedra do Undergarden se chama &eRocha das Profundezas&r e guarda minérios que não existem lá em cima. Cave com a sua melhor picareta.'
            ''
            'Objetivo: pegar qualquer minério do Undergarden.'
        ); conquista = 'undergarden:undergarden/mine_ore' }
        @{ t = 'Cloggrum'; depois = 'Minério'; marco = $true; sub = 'Metais do Undergarden'; d = @(
            '{image:undergarden:textures/item/cloggrum_ingot.png width:32 height:32 align:center}'
            'O &eObstrúmio&r é o primeiro metal do Undergarden. O minério solta obstrúmio bruto: leve ao forno ou à fornalha de minérios.'
            ''
            'Com ele você faz ferramentas, armadura e um escudo.'
            ''
            'Objetivo: 4 lingotes de obstrúmio.'
        ); item = 'undergarden:cloggrum_ingot'; q = 4 }
        @{ t = 'Armadura de cloggrum'; depois = 'Cloggrum'; d = @(
            'Faça &ecapacete, peitoral, calças e botas&r de obstrúmio. Aperte &eR&r em cada peça no JEI.'
            ''
            'Objetivo: vestir a armadura de obstrúmio completa.'
        ); conquista = 'undergarden:undergarden/cloggrum_armor' }
        @{ t = 'Froststeel'; depois = 'Armadura de cloggrum'; d = @(
            'O &eAço Gélido&r vem de um minério que fica na &ePedra dos Calafrios&r (bioma gelado). Derreta o bruto como o obstrúmio.'
            ''
            'Objetivo: 1 lingote de aço gélido.'
        ); item = 'undergarden:froststeel_ingot' }
        @{ t = 'Utherium'; depois = 'Cloggrum'; d = @(
            'O minério de &eutherium&r solta um &eAglomerado Utárico&r. Você também faz um juntando 9 &eFragmentos Utáricos&r na bancada.'
            ''
            '&cCuidado:&r o Undergarden tem uma &einfecção utárica&r. Fique longe dos blocos de crescimento de utherium.'
            ''
            'Objetivo: pegar 1 aglomerado utárico.'
        ); item = 'undergarden:utheric_cluster' }
        @{ t = 'Tocha de fragmento'; depois = 'Utherium'; opcional = $true; d = @(
            'A &eTocha de Fragmento&r leva um Fragmento Utárico e um graveto. Aperte &eR&r no item no JEI.'
            ''
            'Objetivo: fazer uma Tocha de Fragmento.'
        ); item = 'undergarden:shard_torch' }
        @{ t = 'Catacumbas'; depois = 'Cloggrum'; d = @(
            'As &eCatacumbas&r são corredores antigos com baús de tesouro. Dentro vivem os &eEsquecidos&r.'
            ''
            '&cLeve armadura boa:&r eles batem forte.'
            ''
            'Objetivo: achar as Catacumbas.'
        ); estrutura = 'undergarden:catacombs' }
        @{ t = 'Molde de ferreiro'; depois = 'Catacumbas'; d = @(
            'Nos baús das catacumbas dá para achar o &eMolde de Ferraria&r esquecido. Ele é usado na &emesa de ferraria&r para melhorar ferramentas de obstrúmio.'
            ''
            'Objetivo: pegar o Molde de Ferraria esquecido.'
        ); item = 'undergarden:forgotten_upgrade_smithing_template' }
        @{ t = 'Guardião esquecido'; depois = 'Molde de ferreiro'; marco = $true; forma = 'diamond'; sub = 'Chefe'; d = @(
            'O &eGuardião Esquecido&r protege as catacumbas. É um chefe perigoso: leve armadura, poções e use o estilingue de longe.'
            ''
            'Se você matar ele, ele solta de 4 a 16 &epepitas esquecidas&r.'
            ''
            'Objetivo: derrotar um Guardião Esquecido.'
        ); mata = 'undergarden:forgotten_guardian' }
        @{ t = 'Lingote esquecido'; depois = 'Guardião esquecido'; d = @(
            'Junte 9 pepitas do guardião na bancada para fazer o &eLingote Esquecido&r.'
            ''
            'Objetivo: fazer 1 Lingote Esquecido.'
        ); item = 'undergarden:forgotten_ingot' }
        @{ t = 'Picareta esquecida'; depois = 'Lingote esquecido'; d = @(
            'Na &emesa de ferraria&r, ponha o molde, uma picareta de obstrúmio e o lingote esquecido. A &ePicareta Esquecida&r quebra blocos que as outras não quebram.'
            ''
            'Objetivo: fazer uma Picareta Esquecida.'
        ); item = 'undergarden:forgotten_pickaxe' }
        @{ t = 'As profundezas'; depois = 'Lingote esquecido'; marco = $true; sub = 'O fundo do mundo'; d = @(
            'No fundo do Undergarden há uma barreira de &ePavorrocha&r. Só ferramentas esquecidas quebram ela. Quebre e entre nas &eProfundezas&r.'
            ''
            'Lá tem minérios raros. &cOs podres são mais fortes.&r'
            ''
            'Objetivo: entrar nas Profundezas.'
        ); bioma = 'undergarden:depths' }
        @{ t = 'Rogdorium'; depois = 'As profundezas'; d = @(
            'O &eRogdório&r vem de um minério em &ePavorrocha&r, e só ferramentas esquecidas quebram ela. Ele é usado no infusor.'
            ''
            'Objetivo: pegar 1 rogdório.'
        ); item = 'undergarden:rogdorium' }
        @{ t = 'Infusor'; depois = 'Rogdorium'; marco = $true; sub = 'Purificar e infundir'; d = @(
            '{image:undergarden:textures/block/infuser_inactive.png width:48 height:48 align:center}'
            'O &eInfusor&r usa rogdório para transformar itens. Ele leva um &eAglomerado Utárico&r, pavorrocha e rogdório para ser feito.'
            ''
            'Veja o que ele faz apertando &eU&r no JEI.'
            ''
            'Objetivo: fazer o Infusor.'
        ); item = 'undergarden:infuser' }
        @{ t = 'Cristal de utherium'; depois = 'Infusor'; d = @(
            'Ponha o &eAglomerado Utárico&r no infusor junto com o rogdório. O resultado é o &eCristal de Utherium&r.'
            ''
            'Objetivo: 1 cristal de utherium.'
        ); item = 'undergarden:utherium_crystal' }
        @{ t = 'Acampamento dos Denizens'; depois = 'As profundezas'; opcional = $true; d = @(
            'Os &eCidadãos&r (Denizens) são o povo do Undergarden. Procure um acampamento deles.'
            ''
            '&cNão quebre a fogueira:&r eles ficam bravos.'
            ''
            'Objetivo: achar um acampamento de Cidadãos.'
        ); estrutura = 'undergarden:denizen_camp' }
        @{ t = 'Feijões'; depois = 'Entrar no Undergarden'; opcional = $true; forma = 'heart'; d = @(
            'O &eFeijão Subterrâneo&r cresce em &earbustos&r e serve de comida para a viagem.'
            ''
            'Objetivo: achar um arbusto de feijões subterrâneos.'
        ); conquista = 'undergarden:undergarden/underbeans' }
        @{ t = 'Abóbora roxa'; depois = 'Feijões'; opcional = $true; d = @(
            'O &eJerimum Deprimido&r é a abóbora do Undergarden. Plante a semente como a de abóbora e espere o talo crescer.'
            ''
            'Objetivo: plantar uma semente de jerimum deprimido.'
        ); conquista = 'undergarden:undergarden/plant_gloomgourd' }
        @{ t = 'Negociar com Stoneborn'; depois = 'Entrar no Undergarden'; opcional = $true; d = @(
            'Os &ePedrudos&r (Stoneborn) fazem trocas. Clique com o botão direito em um deles para ver o que ele quer.'
            ''
            'Objetivo: fazer uma troca com um Pedrudo.'
        ); conquista = 'undergarden:undergarden/stoneborn_trade' }
    ) }
    @{ t = 'Espaço'; g = 'Dimensões'; icone = 'ad_astra:tier_1_rocket'; sub = 'Energia, aço, combustível e o primeiro foguete'; m = @(
        @{ t = 'Rumo ao espaço'; marco = $true; sub = 'Ad Astra'; d = @(
            'O &eAd Astra&r leva você para fora do planeta. O caminho é: &benergia&r, chapas, &eaço&r, combustível, &efoguete&r e Lua.'
            ''
            'É um capítulo longo: faça uma missão por vez. O capítulo seguinte continua até os outros planetas.'
            ''
            'Os nomes dos itens do Ad Astra aparecem em inglês no jogo. Aperte &eR&r em um item no JEI para ver a receita.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Astrodux'; depois = 'Rumo ao espaço'; opcional = $true; sub = 'Tutorial do Ad Astra'; d = @(
            'O &eAstrodux&r é o livro-guia do Ad Astra: o primeiro lançamento, a Lua, Marte e os planetas quentes.'
            ''
            'Pegue o seu como prêmio desta missão. Clique direito com o livro na mão para abrir.'
            ''
            'Clique em &aConcluir&r.'
        ); p = 'patchouli:guide_book'; livro = 'ad_astra:astrodux' }
        @{ t = 'Gerador a carvão'; depois = 'Rumo ao espaço'; marco = $true; sub = 'Energia'; d = @(
            'As máquinas do Ad Astra gastam &benergia&r. O jeito mais simples de fazer é o &egerador a carvão&r (Coal Generator).'
            ''
            'Ponha dentro dele algo que queima, como carvão ou madeira, e ele gera energia. Ponha o gerador encostado na máquina e confira a barra de energia na tela dela.'
            ''
            'Aperte &eR&r no gerador no JEI para ver a receita.'
            ''
            'Objetivo: fazer o gerador a carvão.'
        ); item = 'ad_astra:coal_generator' }
        @{ t = 'Compressor'; depois = 'Gerador a carvão'; d = @(
            'O &ecompressor&r (Compressor) transforma lingotes e blocos em &echapas&r. As chapas entram em quase tudo do foguete.'
            ''
            'Ele precisa de &benergia&r: ligue ao gerador. Aperte &eR&r no compressor no JEI para ver a receita.'
            ''
            'Objetivo: fazer o compressor.'
        ); item = 'ad_astra:compressor' }
        @{ t = 'Chapas de ferro'; depois = 'Compressor'; d = @(
            'Ponha um &elingote de ferro&r no compressor, com o gerador ligado. Sai 1 &echapa de ferro&r (Iron Plate).'
            ''
            'Um bloco de ferro dá 9 chapas de uma vez.'
            ''
            'Objetivo: 8 chapas de ferro.'
        ); item = 'ad_astra:iron_plate'; q = 8 }
        @{ t = 'Alto-forno etriônico'; depois = 'Chapas de ferro'; d = @(
            'O &ealto-forno etriônico&r (Etrionic Blast Furnace) é um alto-forno que gasta &benergia&r e tem 4 espaços. É nele que se faz o &eaço&r.'
            ''
            'A receita pede chapas de ferro, um alto-forno e redstone. Aperte &eR&r no JEI para ver.'
            ''
            'Objetivo: fazer o alto-forno etriônico.'
        ); item = 'ad_astra:etrionic_blast_furnace' }
        @{ t = 'Aço'; depois = 'Alto-forno etriônico'; d = @(
            'O alto-forno etriônico tem dois modos: &eBlasting&r (derrete, como um alto-forno) e &eAlloying&r (liga dois materiais). O modo aparece na tela da máquina.'
            ''
            'Troque para &eAlloying&r. Ponha &e1 lingote de ferro&r e &e1 carvão&r para sair 1 &elingote de aço&r. Ligue a máquina na energia.'
            ''
            'Objetivo: 8 lingotes de aço.'
        ); item = 'ad_astra:steel_ingot'; q = 8 }
        @{ t = 'Bancada da NASA'; depois = 'Aço'; marco = $true; sub = 'Onde nascem os foguetes'; d = @(
            'A &ebancada da NASA&r (NASA Workbench) é a mesa de fazer foguetes. Clique direito para abrir.'
            ''
            'Ela pede &echapas de aço&r, um bloco de aço, mesa de trabalho, tochas de redstone e hastes de ferro. Aperte &eR&r no JEI para ver a receita.'
            ''
            'Objetivo: fazer a bancada da NASA.'
        ); item = 'ad_astra:nasa_workbench' }
        @{ t = 'Petróleo'; depois = 'Aço'; d = @(
            'O &epetróleo&r jorra em &epoços de petróleo&r (oil wells) em cima do oceano. Use um balde vazio no petróleo.'
            ''
            'Ele não se renova e cada viagem gasta bastante. Junte pelo menos 6 baldes: 3 para ir e 3 para voltar.'
            ''
            'Objetivo: encher um balde de petróleo.'
        ); item = 'ad_astra:oil_bucket' }
        @{ t = 'Refinaria'; depois = 'Petróleo'; d = @(
            'A &erefinaria&r (Fuel Refinery) transforma petróleo em combustível. Ligue na energia e ponha o petróleo no espaço da esquerda.'
            ''
            'Aperte &eR&r no JEI para ver a receita.'
            ''
            'Objetivo: fazer a refinaria.'
        ); item = 'ad_astra:fuel_refinery' }
        @{ t = 'Combustível'; depois = 'Refinaria'; d = @(
            'Refine o petróleo na refinaria e pegue o combustível com um balde vazio (Fuel Bucket).'
            ''
            'Para ir e voltar da Lua, você usa 6 baldes: 3 para a ida e 3 para guardar no foguete para a volta.'
            ''
            'Objetivo: encher um balde de combustível.'
        ); item = 'ad_astra:fuel_bucket' }
        @{ t = 'Plataforma de lançamento'; depois = 'Bancada da NASA'; d = @(
            'A &eplataforma de lançamento&r (Launch Pad) é onde o foguete decola. Ponha em um lugar aberto, com espaço livre acima.'
            ''
            'Fique com uma sobrando: você vai precisar levar uma para a volta da Lua. Se você ligar redstone na plataforma, o foguete abastecido lança sozinho.'
            ''
            'Objetivo: fazer a plataforma de lançamento.'
        ); item = 'ad_astra:launch_pad' }
        @{ t = 'Traje espacial'; depois = 'Aço'; d = @(
            'Fora da Terra não tem ar. O &etraje espacial&r (Space Suit) dá oxigênio e protege do frio extremo do espaço.'
            ''
            'São 4 peças: capacete (Space Helmet), traje (Space Suit), calças (Space Pants) e botas (Space Boots). Aperte &eR&r no JEI para ver cada receita. O objetivo pede o traje (peitoral).'
            ''
            'Objetivo: fazer o traje espacial.'
        ); item = 'ad_astra:space_suit' }
        @{ t = 'Carregador de oxigênio'; depois = 'Traje espacial'; d = @(
            'O &ecarregador de oxigênio&r (Oxygen Loader) transforma &eágua&r em &boxigênio&r. Ponha água no tanque da esquerda e ligue na energia.'
            ''
            'Pegue o oxigênio com o traje, um tanque de gás (Gas Tank) ou um balde. Repita até encher.'
            ''
            'Objetivo: fazer o carregador de oxigênio.'
        ); item = 'ad_astra:oxygen_loader' }
        @{ t = 'Foguete nível 1'; depois = 'Plataforma de lançamento'; marco = $true; sub = 'Decolar'; d = @(
            'Na bancada da NASA monte o &efoguete nível 1&r: 1 cone, 4 aletas, 2 tanques de aço, 1 motor de aço e 6 blocos de aço. Aperte &eR&r no JEI em cada peça para ver a receita.'
            ''
            '{@pagebreak}'
            'Ponha o foguete no centro da plataforma. Abra com &eShift&r + clique direito, ponha 3 baldes de combustível na entrada e 3 dentro do inventário do foguete (para a volta). Leve também uma plataforma e comida.'
            ''
            'Entre no foguete e aperte &eEspaço&r para decolar.'
            ''
            'Objetivo: fazer o foguete nível 1.'
        ); item = 'ad_astra:tier_1_rocket' }
        @{ t = 'Lua'; depois = 'Foguete nível 1'; marco = $true; sub = 'Um pequeno passo'; d = @(
            'Chegue na &eLua&r. Lá não tem ar e faz muito frio: &cSem traje com oxigênio você morre.&r Tochas comuns apagam: use tochas de alma ou glowstone. Água congela e plantas morrem.'
            ''
            'O &edesh&r, metal do próximo foguete, fica embaixo da terra.'
            ''
            'Para voltar: &eShift&r + clique direito no foguete, pegue o foguete, o combustível e a plataforma, monte tudo e aperte &eEspaço&r.'
            ''
            'Objetivo: chegar na Lua.'
        ); dim = 'ad_astra:moon' }
        @{ t = 'Rastejador estelar'; depois = 'Lua'; d = @(
            'O &erastejador estelar&r (Star Crawler) é um bicho que nasce na Lua, no bioma Lunar Wastelands.'
            ''
            'Chegue perto com cuidado e olhe para um. Ele vive sem oxigênio.'
            ''
            'Objetivo: olhar para um rastejador estelar.'
        ); olhaBicho = 'ad_astra:star_crawler' }
        @{ t = 'Vila lunar'; depois = 'Lua'; opcional = $true; d = @(
            'Os &elunarianos&r têm vilas grandes e subterrâneas na Lua, no bioma Lunar Wastelands. Eles vivem sem oxigênio e trocam itens como aldeões.'
            ''
            'Se não achar, procure em outro lugar da Lua. Esta missão é opcional.'
            ''
            'Objetivo: achar uma vila lunar.'
        ); estrutura = 'ad_astra:lunarian_village' }
    ) }
    @{ t = 'Espaço: outros planetas'; g = 'Dimensões'; icone = 'ad_astra:tier_3_rocket'; sub = 'Marte, Vênus, Mercúrio e Glacio'; m = @(
        @{ t = 'Mais longe'; depois = 'Espaço > Lua'; marco = $true; sub = 'Cada planeta, um foguete'; d = @(
            'Cada foguete chega mais longe: o &enível 2&r vai a Marte, o &enível 3&r a Vênus e Mercúrio, o &enível 4&r a Glacio.'
            ''
            'Cada planeta dá um metal novo que faz o foguete seguinte: &edesh&r (Lua), &eostrum&r (Marte) e &ecalorite&r (Vênus). O foguete novo usa as mesmas peças, só trocando o aço pelo metal novo.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Desh'; depois = 'Mais longe'; d = @(
            'O &edesh&r (Desh Ingot) vem do minério de desh da Lua, embaixo da terra. Quebre o minério e derreta em uma fornalha ou alto-forno.'
            ''
            'Com ele você faz o foguete nível 2 e novas máquinas.'
            ''
            'Objetivo: 8 lingotes de desh.'
        ); item = 'ad_astra:desh_ingot'; q = 8 }
        @{ t = 'Painel solar'; depois = 'Desh'; opcional = $true; d = @(
            'O &epainel solar&r (Solar Panel) gera &benergia&r com a luz do Sol, sem combustível. A quantidade depende do planeta.'
            ''
            'Veja a receita com &eR&r no JEI. Esta missão é opcional.'
            ''
            'Objetivo: fazer um painel solar.'
        ); item = 'ad_astra:solar_panel' }
        @{ t = 'Distribuidor de oxigênio'; depois = 'Painel solar'; opcional = $true; d = @(
            'O &edistribuidor de oxigênio&r (Oxygen Distributor) enche uma sala fechada de ar: dentro dela você vive sem traje.'
            ''
            'Ponha água no tanque e ligue na energia. A sala precisa ser &eselada&r, sem buracos. Cabo não fecha a parede: use o duto de cabo (Cable Duct).'
            ''
            'Objetivo: fazer um distribuidor de oxigênio.'
        ); item = 'ad_astra:oxygen_distributor' }
        @{ t = 'Foguete nível 2'; depois = 'Desh'; d = @(
            'Monte o &efoguete nível 2&r na bancada da NASA. A receita é igual à do nível 1, mas com peças de desh. Aperte &eR&r no JEI para ver.'
            ''
            'Objetivo: fazer o foguete nível 2.'
        ); item = 'ad_astra:tier_2_rocket' }
        @{ t = 'Marte'; depois = 'Foguete nível 2'; marco = $true; sub = 'O planeta vermelho'; d = @(
            'Chegue em &eMarte&r. Também não tem ar: leve o traje com oxigênio.'
            ''
            'Lá fica o &eostrum&r, o metal do nível 3. Leve combustível, plataforma e oxigênio para a volta.'
            ''
            'Objetivo: chegar em Marte.'
        ); dim = 'ad_astra:mars' }
        @{ t = 'Raptor marciano'; depois = 'Marte'; d = @(
            'O &eraptor marciano&r (Martian Raptor) nasce em Marte, nos biomas Martian Wastelands, Canyon Creek e Polar Caps.'
            ''
            'Olhe para um com cuidado.'
            ''
            'Objetivo: olhar para um raptor marciano.'
        ); olhaBicho = 'ad_astra:martian_raptor' }
        @{ t = 'Templo marciano'; depois = 'Marte'; opcional = $true; d = @(
            'Os &etemplos de Marte&r (Mars Temple) aparecem nos biomas Martian Wastelands e Martian Canyon Creek.'
            ''
            'Esta missão é opcional.'
            ''
            'Objetivo: achar um templo marciano.'
        ); estrutura = 'ad_astra:mars_temple' }
        @{ t = 'Ostrum'; depois = 'Marte'; d = @(
            'O &eostrum&r (Ostrum Ingot) é o metal de Marte. Quebre o minério de ostrum e derreta.'
            ''
            'Faz o foguete nível 3 e o traje de netherite.'
            ''
            'Objetivo: 8 lingotes de ostrum.'
        ); item = 'ad_astra:ostrum_ingot'; q = 8 }
        @{ t = 'Traje de netherite'; depois = 'Ostrum'; d = @(
            'Vênus e Mercúrio queimam &cquem entrar sem o traje certo&r. O &etraje espacial de netherite&r (Netherite Space Suit) dá resistência ao fogo.'
            ''
            'Faça as 4 peças: capacete, traje, calças e botas. Cada uma leva a peça de netherite correspondente, chapas de ostrum e itens do traje comum. Aperte &eR&r no JEI. O objetivo pede o traje (peitoral).'
            ''
            'Objetivo: fazer o traje espacial de netherite.'
        ); item = 'ad_astra:netherite_space_suit' }
        @{ t = 'Foguete nível 3'; depois = 'Traje de netherite'; d = @(
            'Com &eostrum&r monte o &efoguete nível 3&r na bancada da NASA, igual aos anteriores. Aperte &eR&r no JEI.'
            ''
            'Objetivo: fazer o foguete nível 3.'
        ); item = 'ad_astra:tier_3_rocket' }
        @{ t = 'Vênus'; depois = 'Foguete nível 3'; marco = $true; sub = 'Quente e ácido'; d = @(
            'Vênus é muito quente e tem chuva ácida. &cA chuva ácida mata&r: fique perto de abrigo. Precisa do traje de netherite.'
            ''
            'Lá fica a &ecalorite&r, o metal do nível 4.'
            ''
            'Objetivo: chegar em Vênus.'
        ); dim = 'ad_astra:venus' }
        @{ t = 'Creeper de enxofre'; depois = 'Vênus'; d = @(
            'O &ecreeper de enxofre&r (Sulfur Creeper) nasce em Vênus, nos biomas Venus Wastelands e Infernal Venus Barrens.'
            ''
            'Por ser um creeper, olhe de longe.'
            ''
            'Objetivo: olhar para um creeper de enxofre.'
        ); olhaBicho = 'ad_astra:sulfur_creeper' }
        @{ t = 'Calorite'; depois = 'Vênus'; d = @(
            'A &ecalorite&r (Calorite Ingot) é o metal de Vênus. Quebre o minério e derreta.'
            ''
            'Faz o foguete nível 4.'
            ''
            'Objetivo: 8 lingotes de calorite.'
        ); item = 'ad_astra:calorite_ingot'; q = 8 }
        @{ t = 'Traje a jato'; depois = 'Calorite'; opcional = $true; d = @(
            'O &etraje a jato&r (Jet Suit) é o netherite com jatos. Pulo sobe e Pulo + correr dá impulso. Ele gasta &benergia&r: carregue em um energizador. Ligue e desligue o voo com a tecla &eToggle Suit Flight&r.'
            ''
            'É caro. Veja as peças com &eR&r no JEI. Esta missão é opcional.'
            ''
            'Objetivo: fazer o traje a jato.'
        ); item = 'ad_astra:jet_suit' }
        @{ t = 'Mercúrio'; depois = 'Foguete nível 3'; opcional = $true; d = @(
            'Mercúrio fica perto do Sol. Entre com o traje de netherite, como em Vênus, e o foguete nível 3.'
            ''
            'Esta missão é opcional.'
            ''
            'Objetivo: chegar em Mercúrio.'
        ); dim = 'ad_astra:mercury' }
        @{ t = 'Foguete nível 4'; depois = 'Calorite'; marco = $true; sub = 'O mais forte'; d = @(
            'Com &ecalorite&r monte o &efoguete nível 4&r. É o mais forte do mod. Aperte &eR&r no JEI.'
            ''
            'Objetivo: fazer o foguete nível 4.'
        ); item = 'ad_astra:tier_4_rocket' }
        @{ t = 'Glacio'; depois = 'Foguete nível 4'; marco = $true; sub = 'Outro sistema solar'; d = @(
            'O foguete nível 4 leva a &eGlacio&r, um planeta de outro sistema solar (Proxima Centauri).'
            ''
            'Lá tem ar, então não precisa de oxigênio, mas o frio é extremo.'
            ''
            'Objetivo: chegar em Glacio.'
        ); dim = 'ad_astra:glacio' }
        @{ t = 'Carneiro glacial'; depois = 'Glacio'; d = @(
            'O &ecarneiro glacial&r (Glacian Ram) nasce em Glacio, nos biomas Ice Peaks e Snowy Barrens.'
            ''
            'Olhe para um.'
            ''
            'Objetivo: olhar para um carneiro glacial.'
        ); olhaBicho = 'ad_astra:glacian_ram' }
    ) }
    @{ t = 'Utilidades 1: mineração e ajudas'; g = 'Começo'; icone = 'ironfurnaces:iron_furnace'; sub = 'Ferramentas e truques que facilitam a vida'; m = @(
        @{ t = 'Minerar em bloco'; mod = @('cf:386134'); marco = $true; sub = 'FTB Ultimine'; d = @(
            'Equipe uma ferramenta, segure a &etecla Ultimine&r (a tecla ao lado do 1, a crase) e quebre um bloco: os blocos iguais grudados vêm junto, até 64. Funciona com minério, tronco e outros.'
            ''
            'Um contorno mostra o que vai quebrar. Com a tecla segurada, &erole o mouse&r (ou use as setas &eCima/Baixo&r) para trocar o formato, como &eTúnel Pequeno&r e &eQuadrado Pequeno (3x3)&r. Segurar &eShift&r abre o menu de formatos.'
            ''
            'Se a tecla for outra no seu jogo, procure &eFTB Ultimine&r em &eOpções > Controles&r.'
            ''
            'Quando tiver testado, clique em &aConcluir&r.'
        ) }
        @{ t = 'Ultimine cansa'; depois = 'Minerar em bloco'; mod = @('cf:386134'); d = @(
            'Quebrar muitos blocos de uma vez com o &eUltimine&r gasta &efome&r em cada bloco. Leve comida.'
            ''
            'Os itens e o XP caem juntos no lugar do primeiro bloco.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Fornalha rápida'; depois = 'Minerar em bloco'; sub = 'Iron Furnaces'; d = @(
            'A &eIron Furnace&r é uma fornalha de ferro. Receita: 8 lingotes de ferro em volta de uma fornalha comum. Aperte &eR&r no item para ver.'
            ''
            'Dá para subir de nível: existem fornalhas de ouro, diamante, esmeralda, obsidiana, cristal e netherite. Cada subida usa um item &eUpgrade&r (por exemplo &eStone to Iron Furnace Upgrade&r): segure o item e clique com o botão direito &eagachado&r na fornalha.'
            ''
            'Objetivo: fazer a Iron Furnace.'
        ); item = 'ironfurnaces:iron_furnace'; p = 'minecraft:coal'; n = 16 }
        @{ t = 'Altura dos minérios'; depois = 'Minerar em bloco'; mod = @('just-enough-resources-jer'); sub = 'Just Enough Resources'; d = @(
            'No JEI, aperte &eU&r em cima de um minério: aparecem as abas do &eJust Enough Resources&r. A aba de geração do mundo mostra &aem que altura o minério aparece&r.'
            ''
            'Em cima de um bicho ou monstro, a aba &eMob Drops&r mostra o que ele solta, a experiência e os biomas onde aparece.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Encantamentos explicados'; depois = 'Minerar em bloco'; mod = @('enchantment-descriptions'); marco = $true; sub = 'Enchantment Descriptions'; d = @(
            'Passe o mouse em um livro encantado: aparece uma frase explicando o que &ecada encantamento faz&r.'
            ''
            'O &eEasy Anvils&r deixa a bigorna melhor: os itens ficam nela quando você fecha a tela, e a etiqueta de nome (name tag) pode ser renomeada sem bigorna.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Encantar sem surpresa'; depois = 'Encantamentos explicados'; mod = @('easy-magic', 'enchanted-book-redesign'); sub = 'Easy Magic'; d = @(
            'Na &emesa de encantamento&r, os itens ficam guardados quando você fecha a tela (&eEasy Magic&r). O &elápis-lazúli&r é o item que paga o encantamento.'
            ''
            'Não gostou das opções? O botão &eReroll enchantments&r troca as ofertas e gasta &eestilhaços de ametista&r.'
            ''
            'O livro encantado muda de cor conforme o que ele encanta (&eEnchanted Book Redesign&r).'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Tirar e passar encantamentos'; depois = 'Encantar sem surpresa'; mod = @('grind-enchantments', 'enchantment-transfer'); sub = 'Grind Enchantments'; d = @(
            '&eNa bigorna&r: ponha um item encantado e um livro comum. A saída é um livro com os encantamentos, e o jogo cobra XP. Passe o mouse no livro de saída para ver o que volta e se o item original some.'
            ''
            '&eNo rebolo (grindstone)&r: o &eGrind Enchantments&r também mexe nele. Teste com um item encantado e um livro comum.'
            ''
            'Depois junte o livro com outro item na bigorna. Clique em &aConcluir&r.'
        ) }
        @{ t = 'Saco de dormir'; depois = 'Minerar em bloco'; sub = 'Comforts'; d = @(
            'O &esaco de dormir&r serve para dormir fora de casa. Receita: 3 lãs brancas em coluna na mesa de trabalho. Dá para tingir com corante.'
            ''
            'O mod também tem a &erede de dormir&r (&ePano de Rede&r). Aperte &eU&r nos itens para ver o uso.'
            ''
            'Objetivo: fazer o saco de dormir.'
        ); item = 'comforts:sleeping_bag_white' }
        @{ t = 'Zoom'; depois = 'Minerar em bloco'; mod = @('ok-zoomer'); sub = 'Ok Zoomer'; d = @(
            'O &eOk Zoomer&r dá zoom. Procure a tecla na categoria &eZoom&r em &eOpções > Controles&r. Neste pack ela costuma ser &eC&r.'
            ''
            'Segure a tecla para aproximar e role o mouse para ajustar.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Tocha na mão'; depois = 'Minerar em bloco'; sub = 'Dynamic Torches'; d = @(
            'O &eDynamic Torches&r faz itens que brilham ficarem acesos na sua mão: segure uma &etocha&r e ela ilumina em volta de você. Bom para explorar caverna sem pôr tocha em todo lugar.'
            ''
            'Objetivo: 16 tochas.'
        ); item = 'minecraft:torch'; q = 16 }
        @{ t = 'Baús de saque'; depois = 'Minerar em bloco'; sub = 'Lootr'; d = @(
            'Os baús de saque de estruturas (masmorras, templos, vilas) são do &eLootr&r: cada jogador tem o &aseu próprio saque&r. Todo mundo pode abrir o mesmo baú e ganhar itens.'
            ''
            'Esses baús não quebram (o jogo avisa na tela). Os que você ainda não abriu soltam partículas.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Trocar ofertas do aldeão'; depois = 'Minerar em bloco'; mod = @('trade-cycling'); opcional = $true; sub = 'Trade Cycling'; d = @(
            'Aldeão com ofertas ruins? Na tela de troca tem o botão &eAlterar Trocas&r, que sorteia ofertas novas. Também existe uma tecla com o mesmo nome em &eOpções > Controles&r.'
            ''
            'O botão só funciona em aldeão que ainda não negociou com ninguém.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Netherite melhor'; marco = $true; depois = 'Minerar em bloco'; sub = 'Advanced Netherite'; d = @(
            'O &eAdvanced Netherite&r tem lingotes de netherite melhorados, cada um com ferramentas e armaduras próprias. A receita é sem forma: um lingote da etapa anterior e &e4 itens do material&r.'
            ''
            'Na ordem do pack: netherite, ferro, ouro, esmeralda e diamante. Aperte &eR&r no lingote para ver a receita e &eU&r para ver o uso.'
            ''
            'Objetivo: fazer o lingote de netherite com diamante.'
        ); item = 'advancednetherite:netherite_diamond_ingot' }
        @{ t = 'Lingote de netherita com ferro'; depois = 'Netherite melhor'; d = @(
            'Este é o primeiro degrau. A receita usa um lingote de netherite e 4 lingotes de ferro, sem forma na mesa de trabalho.'
            ''
            'Aperte &eR&r no lingote para ver a receita.'
            ''
            'Objetivo: fazer o lingote de netherita com ferro.'
        ); item = 'advancednetherite:netherite_iron_ingot' }
        @{ t = 'Picareta de netherita com diamante'; depois = 'Lingote de netherita com ferro'; opcional = $true; d = @(
            'Uma das picaretas mais fortes do jogo. Faça na &emesa de ferraria&r: modelo de netherite, a picareta do degrau anterior (esmeralda) e o lingote de netherite com diamante.'
            ''
            'Projeto para o fim. Aperte &eR&r na picareta para ver.'
            ''
            'Objetivo: fazer a picareta de netherita com diamante.'
        ); item = 'advancednetherite:netherite_diamond_pickaxe' }
        @{ t = 'Construção gigante'; depois = 'Minerar em bloco'; opcional = $true; sub = 'Building Gadgets'; d = @(
            'O &eBuilding Gadget&r coloca vários blocos de uma vez, e o gadget de cópia copia e cola construções (botões &eCopiar&r e &eColar&r).'
            ''
            'Eles gastam energia (FE): sem energia, o jogo avisa &eEnergia insuficiente&r. A tecla &eAlternar Modos&r muda o modo.'
            ''
            'Receita: ferro, lápis-lazúli, redstone e diamante. Aperte &eR&r para ver.'
            ''
            'Objetivo: fazer o gadget de construção.'
        ); item = 'buildinggadgets2:gadget_building' }
        @{ t = 'Bancada que mostra'; depois = 'Minerar em bloco'; mod = @('visual-workbench'); sub = 'Visual Workbench'; d = @(
            'No &eVisual Workbench&r, os itens que você coloca na &emesa de trabalho&r ficam guardados dentro dela e aparecem em cima.'
            ''
            'Objetivo: fazer uma mesa de trabalho.'
        ); item = 'minecraft:crafting_table' }
        @{ t = 'Atravessar a grama'; depois = 'Minerar em bloco'; mod = @('cut-through'); sub = 'Cut Through'; d = @(
            'O &eCut Through&r deixa você &eatacar bichos atrás de blocos transparentes&r, como grama alta, sem quebrar o bloco.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Folhas somem'; depois = 'Minerar em bloco'; mod = @('leaves-be-gone'); sub = 'Leaves Be Gone'; d = @(
            'Corte o tronco de uma árvore: as &efolhas&r somem rápido, sem esperar elas apodrecerem.'
            ''
            'Corte uma árvore inteira e clique em &aConcluir&r.'
        ) }
        @{ t = 'Clique através da grama'; depois = 'Minerar em bloco'; mod = @('reach-behind'); sub = 'Reach Behind'; d = @(
            'O &eReach Behind&r faz o clique &aatravessar&r decorações (como placas e itens colocados) e acertar o bloco de trás.'
            ''
            'Teste em uma placa ou moldura e clique em &aConcluir&r.'
        ) }
        @{ t = 'Onde eu morri'; depois = 'Minerar em bloco'; mod = @('death-finder'); sub = 'Death Finder'; d = @(
            'A mensagem de morte no chat mostra as &ecoordenadas&r do lugar onde você morreu (&eDeath Finder&r). Anote ou copie.'
            ''
            'Seus itens ficam no chão e somem depois de 5 minutos: volte rápido.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Barco e cama'; depois = 'Minerar em bloco'; mod = @('boat-break-fix', 'better-beds'); opcional = $true; sub = 'Correções pequenas'; d = @(
            'O &ebarco&r não quebra mais ao cair de certas alturas (&eBoat Break Fix&r), e as &ecamas&r ficam desenhadas como blocos, sem custo de desempenho (&eBetter Beds&r).'
            ''
            'Nada para fazer: só saber. Clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Utilidades 2: trocas, vilas e música'; g = 'Começo'; icone = 'barteringstation:bartering_station'; sub = 'Trocas, vilas, troféus, tabaco e música'; m = @(
        @{ t = 'Posto de troca'; marco = $true; sub = 'Bartering Station'; d = @(
            'O &ePosto de troca&r (Bartering Station) faz a troca de ouro com os &epiglins&r por perto. A tela diz quantos piglins ele achou.'
            ''
            'Receita: 2 lingotes de ouro e 4 tábuas. Aperte &eR&r no item para ver.'
            ''
            'Objetivo: fazer o posto de troca.'
        ); item = 'barteringstation:bartering_station' }
        @{ t = 'Ouro na troca'; depois = 'Posto de troca'; mod = @('bartering-station'); d = @(
            'Ponha &elingotes de ouro&r no posto com um piglin por perto e pegue o que ele dá em troca.'
            ''
            'Objetivo: 16 lingotes de ouro.'
        ); item = 'minecraft:gold_ingot'; q = 16 }
        @{ t = 'Troca automática'; depois = 'Ouro na troca'; opcional = $true; mod = @('bartering-station'); d = @(
            'Ligue funis no posto de troca: um para pôr ouro e outro para tirar os itens sozinho.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Novas profissões'; marco = $true; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; sub = 'Villagers Plus'; d = @(
            'O &eVillagers Plus&r dá novas profissões aos aldeões. Cada uma tem a sua estação de trabalho.'
            ''
            'Faça uma &eBacia encantada&r, a estação do ocultista. Receita: calcita, bloco de ametista e basalto liso.'
            ''
            'Objetivo: fazer a bacia encantada.'
        ); item = 'villagersplus:occultist_table' }
        @{ t = 'Aquário'; depois = 'Novas profissões'; d = @(
            'O &eAquário&r é a estação do oceanógrafo. Receita: 8 vidros em volta de um espaço vazio, na mesa de trabalho.'
            ''
            'Objetivo: fazer o aquário.'
        ); item = 'villagersplus:oceanographer_table' }
        @{ t = 'Canteiro de flores'; depois = 'Aquário'; d = @(
            'A &eJardineira de carvalho&r é a estação do horticultor. Receita: 5 troncos de carvalho sem casca e 1 terra. Aperte &eR&r no item para ver.'
            ''
            'Objetivo: fazer a jardineira de carvalho.'
        ); item = 'villagersplus:oak_horticulturist_table' }
        @{ t = 'Portal gun'; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; opcional = $true; sub = 'Aperture Innovations'; d = @(
            'A &ePortal Gun&r do jogo Portal: atire um portal &bazul&r e um &6laranja&r e atravesse de um para o outro. O modo &ePaired&r liga os dois.'
            ''
            'Ela usa energia: a dica do item mostra &eEnergy&r. Receita: estrela do Nether, lingote de netherite, olho do Ender, ametista e ferro.'
            ''
            'Objetivo: fazer a portal gun.'
        ); item = 'aperture_innovations:portal_gun' }
        @{ t = 'Botas de queda longa'; depois = 'Portal gun'; d = @(
            'As &eLong Fall Boots&r evitam o dano de queda. Combinam com a portal gun.'
            ''
            'Receita: botas de netherite, 2 blocos de ferro, 2 lingotes de ferro e 2 lãs pretas. Aperte &eR&r no item para ver.'
            ''
            'Objetivo: fazer as botas de queda longa.'
        ); item = 'aperture_innovations:long_fall_boots' }
        @{ t = 'Cubo companheiro'; depois = 'Portal gun'; mod = @('aperture-innovations'); opcional = $true; d = @(
            'Faça um &eWeighted Storage Cube&r (aperte &eR&r no item). O mod tem também o &eWeighted Companion Cube&r, o cubo com coração.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Fumar'; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; mod = @('cf:896915'); opcional = $true; sub = 'Tobacconist'; d = @(
            'O &eTobacconist&r é só diversão: plante tabaco, seque as folhas e fume no cachimbo. Cada tipo de folha tem um efeito.'
            ''
            'O jogo traz um livro, o &eManual do Tabaqueiro&r, com tudo explicado. A missão &aGuia do tabaco&r ensina a fazer o livro.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Cachimbo de madeira'; depois = 'Fumar'; d = @(
            'O &eCachimbo de madeira&r é o primeiro cachimbo. Aperte &eR&r no item para ver como fazer.'
            ''
            'Objetivo: fazer o cachimbo de madeira.'
        ); item = 'tobacconistmod:wooden_smoking_pipe' }
        @{ t = 'Plantar tabaco'; depois = 'Fumar'; d = @(
            'Plante as &esementes de tabaco&r como qualquer semente e seque as folhas (veja como no JEI).'
            ''
            'Objetivo: 4 sementes de tabaco.'
        ); item = 'tobacconistmod:virginia_tobacco_seeds'; q = 4 }
        @{ t = 'Guia do tabaco'; depois = 'Plantar tabaco'; d = @(
            'O &eManual do Tabaqueiro&r explica os tipos de tabaco, cachimbos e charutos.'
            ''
            'Receita: 1 livro e 1 cachimbo de madeira, sem forma na mesa de trabalho.'
            ''
            'Objetivo: fazer o guia do tabaco.'
        ); item = 'tobacconistmod:tobacco_guide' }
        @{ t = 'Cachimbo de ouro'; depois = 'Guia do tabaco'; opcional = $true; d = @(
            'Cachimbos melhores duram mais. O de ouro é feito com 4 lingotes de ouro em volta de um cachimbo de madeira. Também há de cobre, ferro e cravejados de gema.'
            ''
            'Objetivo: fazer o cachimbo de ouro.'
        ); item = 'tobacconistmod:gold_smoking_pipe' }
        @{ t = 'Charuto'; depois = 'Guia do tabaco'; opcional = $true; d = @(
            'O &echaruto&r tem receita especial: aperte &eR&r no item no JEI para ver como montar com a folha seca.'
            ''
            'Objetivo: fazer um charuto.'
        ); item = 'tobacconistmod:cigar' }
        @{ t = 'Cigarro'; depois = 'Plantar tabaco'; opcional = $true; d = @(
            'O &ecigarro&r também tem receita especial. Aperte &eR&r no item no JEI para ver os ingredientes.'
            ''
            'Objetivo: fazer um cigarro.'
        ); item = 'tobacconistmod:cigarette' }
        @{ t = 'Alaúde'; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; sub = 'Immersive Melodies'; d = @(
            'O &eImmersive Melodies&r tem instrumentos para tocar músicas, sozinho ou com os amigos.'
            ''
            'Receita do alaúde: 3 tábuas, 1 fio e 1 graveto. Segure o alaúde e clique com o botão direito para abrir a tela do instrumento.'
            ''
            'Objetivo: fazer o alaúde.'
        ); item = 'immersive_melodies:lute' }
        @{ t = 'Flauta'; depois = 'Alaúde'; d = @(
            'A &eflauta&r é simples. Receita: 1 osso e 2 gravetos. Segure e clique com o botão direito.'
            ''
            'Objetivo: fazer a flauta.'
        ); item = 'immersive_melodies:flute' }
        @{ t = 'Piano'; depois = 'Flauta'; d = @(
            'O &epiano&r tem uma opção de tocar com o teclado do computador (&ePlay with your keyboard!&r). Receita: 3 ossos e 3 blocos de nota.'
            ''
            'Objetivo: fazer o piano.'
        ); item = 'immersive_melodies:piano' }
        @{ t = 'Troféu de bicho'; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; sub = 'Jonn''s Trophies'; d = @(
            'O &eJonn''s Trophies&r tem troféus de bichos. O dragão do End sempre solta o seu. Aperte &eR&r no troféu no JEI para ver a receita de fazer um.'
            ''
            'Objetivo: pegar um troféu.'
        ); item = 'trophymanager:trophy' }
        @{ t = 'Estante de troféus'; depois = 'Troféu de bicho'; mod = @('jonns-trophies'); d = @(
            'Os troféus são blocos: coloque eles no chão ou sobre uma laje e monte a sua coleção.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Troféu de chefe'; depois = 'Estante de troféus'; opcional = $true; mod = @('jonns-trophies'); d = @(
            'Os &echefes&r podem soltar troféus. O dragão do End sempre solta o dele.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Guardas da vila'; marco = $true; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; mod = @('guard-villagers'); sub = 'Guard Villagers'; d = @(
            'O &eGuard Villagers&r traz &eguardas&r para as vilas. Eles ficam agressivos contra mobs que atacam os aldeões.'
            ''
            'Os &eclérigos&r da vila podem curar você e os aldeões.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Armar um guarda'; depois = 'Guardas da vila'; mod = @('guard-villagers'); d = @(
            'Para virar guarda, o aldeão precisa receber uma arma. Segure uma &eespada&r e tente com o botão direito no aldeão (agachado). Se nada acontecer, aperte &eU&r na espada no JEI e veja o texto do mod.'
            ''
            'Objetivo: ter uma espada de ferro no inventário.'
        ); item = 'minecraft:iron_sword' }
        @{ t = 'Guarda ferido'; depois = 'Armar um guarda'; opcional = $true; mod = @('guard-villagers'); d = @(
            'Os &eclérigos&r da vila podem curar jogadores e aldeões (ligado na configuração do mod).'
            ''
            'Clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Create: energia'; g = 'Tecnologia'; icone = 'createaddition:electric_motor'; sub = 'Create Crafts and Additions: eletricidade'; m = @(
        @{ t = 'Giro vira energia'; marco = $true; mod = @('createaddition'); sub = 'Comece por aqui'; d = @(
            'O &eCreate Crafts and Additions&r liga o Create à &eenergia elétrica&r (FE), a mesma que as máquinas de outros mods usam.'
            ''
            'O giro vira energia no &ealternador&r. A energia anda por &efio&r e vira giro de novo no &emotor elétrico&r. Assim uma fábrica longe recebe força sem eixos.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = '> Create 1'; link = 'Create 1: o básico > O que é o Create'; depois = 'Giro vira energia' }
        @{ t = 'Laminador'; depois = 'Giro vira energia'; d = @(
            'O &elaminador&r é uma máquina do Create que gira e achata lingotes em chapas ou estica em &efios&r. Ele precisa de força de giro.'
            ''
            'Veja no Ponder (&eW&r no item) como encaixar o laminador.'
            ''
            'Objetivo: fazer o laminador.'
        ); item = 'createaddition:rolling_mill' }
        @{ t = 'Fio de cobre'; depois = 'Laminador'; d = @(
            'Com o laminador girando, jogue um &elingote de cobre&r nele: sai &efio de cobre&r.'
            ''
            'Objetivo: 8 fios de cobre.'
        ); item = 'createaddition:copper_wire'; q = 8 }
        @{ t = 'Carretel'; depois = 'Fio de cobre'; d = @(
            'O &ecarretel&r guarda o fio. Sem ele você não consegue ligar um conector ao outro.'
            ''
            'Não sabe a receita? Aperte &eR&r no item, no JEI.'
            ''
            'Objetivo: 2 carretéis de cobre.'
        ); item = 'createaddition:copper_spool'; q = 2 }
        @{ t = 'Alternador'; depois = 'Carretel'; marco = $true; sub = 'Gerar energia'; d = @(
            'O &ealternador&r recebe giro e faz &benergia elétrica&r. Quanto mais forte o giro, mais energia.'
            ''
            'Ligue o alternador em uma roda d''água, em um moinho de vento ou em outra fonte de força do Create.'
            ''
            'Objetivo: fazer o alternador.'
        ); item = 'createaddition:alternator' }
        @{ t = 'Conectores'; depois = 'Alternador'; d = @(
            'Cada máquina precisa de um &econector&r. O conector é a tomada: a energia entra e sai por ele.'
            ''
            'Objetivo: 2 conectores.'
        ); item = 'createaddition:connector'; q = 2 }
        @{ t = 'Ligar o fio'; depois = 'Conectores'; mod = @('createaddition'); d = @(
            'Ponha um conector junto do alternador e outro junto da máquina que vai usar a energia.'
            ''
            'Clique com o &ecarretel&r em um conector e depois no outro: o fio liga os dois.'
            ''
            'Objetivo: ligar dois conectores e clicar em &aConcluir&r.'
        ) }
        @{ t = 'Motor elétrico'; depois = 'Ligar o fio'; marco = $true; sub = 'Energia vira giro'; d = @(
            'O &emotor elétrico&r faz o contrário do alternador: &benergia&r vira giro. Dá para escolher a velocidade.'
            ''
            'Com ele, uma máquina do Create funciona longe da fonte, só com um fio.'
            ''
            'Objetivo: fazer o motor elétrico.'
        ); item = 'createaddition:electric_motor' }
        @{ t = 'Acumulador'; depois = 'Ligar o fio'; marco = $true; sub = 'Guardar energia'; d = @(
            'O &eacumulador&r é uma bateria grande. Guarda energia para a noite e para quando o giro para.'
            ''
            'Objetivo: fazer o acumulador.'
        ); item = 'createaddition:modular_accumulator' }
        @{ t = 'Energia portátil'; depois = 'Acumulador'; opcional = $true; d = @(
            'A &einterface de energia portátil&r passa energia entre uma construção que se move (trem, veículo) e a sua base.'
            ''
            'Veja no Ponder (&eW&r no item) como ligar.'
            ''
            'Objetivo: fazer a interface de energia portátil.'
        ); item = 'createaddition:portable_energy_interface' }
        @{ t = 'Electrum'; depois = 'Motor elétrico'; marco = $true; sub = 'Fio melhor'; d = @(
            'O &eelectrum&r é uma liga que leva energia melhor que o cobre. Misture os metais no misturador do Create.'
            ''
            'Aperte &eR&r no lingote, no JEI, para ver a mistura.'
            ''
            'Objetivo: 4 lingotes de electrum.'
        ); item = 'createaddition:electrum_ingot'; q = 4 }
        @{ t = 'Conector grande'; depois = 'Electrum'; d = @(
            'O &econector grande&r leva mais energia e mais longe. Use-o nos fios principais da base.'
            ''
            'Objetivo: 2 conectores grandes.'
        ); item = 'createaddition:large_connector'; q = 2 }
        @{ t = 'Bobina de Tesla'; depois = 'Conector grande'; opcional = $true; d = @(
            'A &ebobina de Tesla&r carrega com energia os itens que passam embaixo dela e dá choque nos bichos.'
            ''
            'Objetivo: fazer a bobina de Tesla.'
        ); item = 'createaddition:tesla_coil' }
        @{ t = 'Combustível líquido'; depois = 'Ligar o fio'; marco = $true; mod = @('createaddition'); sub = 'Biocombustível'; d = @(
            'Sementes na prensa dão &eóleo de sementes&r. Misturado, o óleo vira &ebiocombustível&r, um líquido que queima.'
            ''
            'Líquidos andam por canos: veja o capítulo de fluidos.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = '> Create 4'; link = 'Create 4: fluidos e vapor > Canos'; depois = 'Combustível líquido' }
        @{ t = 'Canudo'; depois = 'Combustível líquido'; opcional = $true; d = @(
            'O &ecanudo&r deixa o queimador de blaze usar combustível líquido em vez de itens.'
            ''
            'Objetivo: fazer um canudo.'
        ); item = 'createaddition:straw' }
    ) }
    @{ t = 'Create: addons'; g = 'Tecnologia'; icone = 'create_jetpack:jetpack'; sub = 'Equipamentos de ar e cozinha automática'; m = @(
        @{ t = 'Equipamentos do Create'; marco = $true; mod = @('create-jetpack'); sub = 'Comece por aqui'; d = @(
            'Os &eaddons&r do Create são mods pequenos que acrescentam máquinas e equipamentos. Este capítulo trata do jetpack, dos óculos e da cozinha.'
            ''
            'Os outros addons têm capítulo próprio: &aencantamento&r, &aminério&r, &aConnected&r, &aDreams and Desires&r, &adecoração&r, &atrens extras&r e &aAeronautics&r.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Tanque de ar'; depois = 'Equipamentos do Create'; d = @(
            'O &etanque de ar de cobre&r é uma mochila do Create que guarda ar. Os equipamentos deste capítulo usam esse ar.'
            ''
            'Objetivo: fazer o tanque de ar de cobre.'
        ); item = 'create:copper_backtank' }
        @{ t = 'Jetpack'; depois = 'Tanque de ar'; marco = $true; sub = 'Create Jetpack'; d = @(
            'O &ejetpack&r usa o ar do tanque para você &avoar&r. Ele é feito a partir do tanque de ar de cobre.'
            ''
            'Encha o jetpack de ar como o tanque normal. Aperte &eR&r no item, no JEI, para ver a receita.'
            ''
            'Objetivo: fazer o jetpack.'
        ); item = 'create_jetpack:jetpack' }
        @{ t = 'Voar com o jetpack'; depois = 'Jetpack'; mod = @('create-jetpack'); d = @(
            'Com o jetpack cheio no peito, segure &eEspaço&r no ar para subir.'
            ''
            'Veja em &eControles&r a tecla do modo pairar.'
            ''
            'Objetivo: voar e clicar em &aConcluir&r.'
        ) }
        @{ t = 'Jetpack de netherita'; depois = 'Jetpack'; opcional = $true; d = @(
            'A versão de netherita aguenta mais ar e protege como o peitoral de netherita.'
            ''
            'Objetivo: fazer o jetpack de netherita.'
        ); item = 'create_jetpack:netherite_jetpack' }
        @{ t = 'Capacete com óculos'; depois = 'Tanque de ar'; marco = $true; sub = 'Create Goggles'; d = @(
            'Os &eóculos de engenheiro&r do Create mostram a velocidade e o esforço das máquinas. Aqui eles vêm embutidos em um capacete.'
            ''
            'Aperte &eR&r no item, no JEI, para ver a receita.'
            ''
            'Objetivo: fazer o capacete de ferro com óculos.'
        ); item = 'creategoggles:goggle_iron_helmet' }
        @{ t = 'Tanque de diamante'; depois = 'Capacete com óculos'; d = @(
            'Os tanques de ar de ferro, ouro e diamante protegem como peitoral. O &etanque de diamante&r é o mais forte e guarda ar.'
            ''
            'Objetivo: fazer o tanque de ar de diamante.'
        ); item = 'creategoggles:diamond_backtank' }
        @{ t = 'Mergulho com óculos'; depois = 'Capacete com óculos'; opcional = $true; d = @(
            'O &ecapacete de mergulho com óculos&r deixa respirar na água e mostra as máquinas.'
            ''
            'Objetivo: fazer o capacete de mergulho com óculos.'
        ); item = 'creategoggles:goggle_diving_helmet' }
        @{ t = 'Cortadora'; depois = 'Equipamentos do Create'; marco = $true; sub = 'Slice and Dice'; d = @(
            'A &ecortadora&r segura uma faca e corta comida no depósito: as receitas da tábua do Farmer''s Delight, sozinhas.'
            ''
            'Veja no Ponder (&eW&r no item) como montar.'
            ''
            'Objetivo: fazer a cortadora.'
        ); item = 'sliceanddice:slicer' }
        @{ t = 'Regador'; depois = 'Cortadora'; d = @(
            'O &eregador&r molha a plantação em volta e faz as plantas crescerem mais rápido.'
            ''
            'Objetivo: fazer o regador.'
        ); item = 'sliceanddice:sprinkler' }
        @{ t = 'Cozinha automática'; depois = 'Cortadora'; marco = $true; mod = @('create-central-kitchen'); sub = 'Create Central Kitchen'; d = @(
            'Com o Central Kitchen, &ebicos&r, &ebraços&r e &edeployers&r cozinham as receitas da panela e da frigideira dos mods de comida.'
            ''
            'Objetivo: montar uma cozinha que prepare um prato e clicar em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Create: encantamento'; g = 'Tecnologia'; icone = 'create_enchantment_industry:blaze_enchanter'; sub = 'Create Enchantment Industry: encantar com XP líquido'; m = @(
        @{ t = 'Encantar com máquinas'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O &eencantador de blaze&r encanta itens sozinho, usando &eXP líquido&r no lugar da mesa de encantamento.'
            ''
            'Veja no JEI e no Ponder (&eW&r no item) como juntar o XP líquido e montar a linha.'
            ''
            'Objetivo: fazer o encantador de blaze.'
        ); item = 'create_enchantment_industry:blaze_enchanter' }
        @{ t = '> Create 4'; link = 'Create 4: fluidos e vapor > Canos'; depois = 'Encantar com máquinas' }
        @{ t = 'Esmeril mecânico'; depois = 'Encantar com máquinas'; d = @(
            'O &eesmeril mecânico&r tira os encantos de um item e devolve o XP em líquido.'
            ''
            'Objetivo: fazer o esmeril mecânico.'
        ); item = 'create_enchantment_industry:mechanical_grindstone' }
        @{ t = 'Forja de blaze'; depois = 'Encantar com máquinas'; opcional = $true; d = @(
            'A &eforja de blaze&r junta encantos e faz receitas especiais com XP líquido. Veja no JEI (&eR&r no item).'
            ''
            'Objetivo: fazer a forja de blaze.'
        ); item = 'create_enchantment_industry:blaze_forger' }
        @{ t = 'Impressora'; depois = 'Encantar com máquinas'; opcional = $true; d = @(
            'A &eimpressora&r copia livros encantados e livros escritos usando XP líquido.'
            ''
            'Objetivo: fazer a impressora.'
        ); item = 'create_enchantment_industry:printer' }
        @{ t = 'Lanterna de XP'; depois = 'Encantar com máquinas'; opcional = $true; d = @(
            'A &elanterna de experiência&r ilumina e guarda XP. Fica bonita na base.'
            ''
            'Objetivo: fazer a lanterna de experiência.'
        ); item = 'create_enchantment_industry:experience_lantern' }
    ) }
    @{ t = 'Create: minério'; g = 'Tecnologia'; icone = 'createoreexcavation:drilling_machine'; sub = 'Create Ore Excavation: veios de minério sem fim'; m = @(
        @{ t = 'Minério infinito'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Há &everos de minério&r escondidos embaixo dos chunks. O &elocalizador de veios&r diz o que tem no chunk onde você está.'
            ''
            'Depois de achar um veio, uma máquina tira minério dele &asem acabar&r.'
            ''
            'Objetivo: fazer o localizador de veios.'
        ); item = 'createoreexcavation:vein_finder' }
        @{ t = 'Broca'; depois = 'Minério infinito'; d = @(
            'A &ebroca&r é a peça que gasta e fura o veio. Quanto melhor o material, mais ela dura.'
            ''
            'Objetivo: fazer uma broca.'
        ); item = 'createoreexcavation:drill' }
        @{ t = 'Perfuratriz'; depois = 'Broca'; marco = $true; sub = 'Tirar minério'; d = @(
            'A &eperfuratriz&r fica em cima de um veio. Com uma broca e giro, ela tira minério sem acabar.'
            ''
            'Veja no Ponder (&eW&r no item) como montar.'
            ''
            'Objetivo: fazer a perfuratriz.'
        ); item = 'createoreexcavation:drilling_machine' }
        @{ t = 'Ligar o giro'; depois = 'Perfuratriz'; mod = @('create-ore-excavation'); d = @(
            'A perfuratriz precisa de força de giro, como as outras máquinas do Create. Ligue um eixo na entrada dela.'
            ''
            'Objetivo: ligar a perfuratriz e clicar em &aConcluir&r.'
        ) }
        @{ t = 'Broca de diamante'; depois = 'Broca'; opcional = $true; d = @(
            'A &ebroca de diamante&r é uma broca melhor, para quem já tem diamante de sobra.'
            ''
            'Objetivo: fazer a broca de diamante.'
        ); item = 'createoreexcavation:diamond_drill' }
        @{ t = 'Atlas de veios'; depois = 'Minério infinito'; opcional = $true; d = @(
            'O &eatlas&r guarda os veios que você já achou, para não perder o lugar.'
            ''
            'Objetivo: fazer o atlas de veios.'
        ); item = 'createoreexcavation:vein_atlas' }
    ) }
    @{ t = 'Create: Connected'; g = 'Tecnologia'; icone = 'create_connected:kinetic_battery'; sub = 'Create Connected: as peças que faltam'; m = @(
        @{ t = 'Bateria cinética'; marco = $true; sub = 'Guardar giro'; d = @(
            'O &eCreate Connected&r traz peças que faltam no Create. A &ebateria cinética&r guarda giro e solta quando você precisa.'
            ''
            'Objetivo: fazer a bateria cinética.'
        ); item = 'create_connected:kinetic_battery' }
        @{ t = 'Freio'; depois = 'Bateria cinética'; d = @(
            'O &efreio&r segura o giro de uma máquina quando recebe redstone.'
            ''
            'Objetivo: fazer o freio.'
        ); item = 'create_connected:brake' }
        @{ t = 'Embreagem de sobrecarga'; depois = 'Bateria cinética'; d = @(
            'A &eembreagem de sobrecarga&r protege a rede: ela desliga quando a força passa do limite.'
            ''
            'Objetivo: fazer a embreagem de sobrecarga.'
        ); item = 'create_connected:overstress_clutch' }
        @{ t = 'Caixa de 6 lados'; depois = 'Bateria cinética'; d = @(
            'A &ecaixa de engrenagens de 6 lados&r leva o giro para todas as direções ao mesmo tempo.'
            ''
            'Objetivo: fazer a caixa de 6 lados.'
        ); item = 'create_connected:six_way_gearbox' }
        @{ t = 'Guardar muito'; depois = 'Bateria cinética'; marco = $true; sub = 'Silo e vaso'; d = @(
            'O &esilo&r guarda muito item, empilhando em altura. O &evaso de fluido&r faz o mesmo com líquidos.'
            ''
            'Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: fazer o silo de itens.'
        ); item = 'create_connected:item_silo' }
        @{ t = 'Vaso de fluido'; depois = 'Guardar muito'; opcional = $true; d = @(
            'O &evaso de fluido&r guarda líquidos em grande quantidade.'
            ''
            'Objetivo: fazer o vaso de fluido.'
        ); item = 'create_connected:fluid_vessel' }
        @{ t = 'Controle sem fio'; depois = 'Guardar muito'; marco = $true; sub = 'Alavanca ligada'; d = @(
            'A &ealavanca ligada&r funciona sem fio, como a ligação de redstone do Create: ela liga e desliga o que estiver na mesma frequência.'
            ''
            'Aperte &eR&r no item para ver como fazer. Clique em &aConcluir&r.'
        ) }
        @{ t = '> Create 6'; link = 'Create 6: logística > Ligação de redstone'; depois = 'Controle sem fio' }
    ) }
    @{ t = 'Create: Dreams and Desires'; g = 'Tecnologia'; icone = 'dndesires:freezing_sail'; sub = 'Velas, máquinas e milk-shakes'; m = @(
        @{ t = 'Velas especiais'; marco = $true; sub = 'Dreams and Desires'; d = @(
            'As &evelas catalisadoras&r dão processos novos ao vento do ventilador: congelar, lixar, ferver e mais.'
            ''
            'Veja no Ponder (&eW&r no item) como usar.'
            ''
            'Objetivo: fazer a vela de congelar.'
        ); item = 'dndesires:freezing_sail' }
        @{ t = 'Vela de lixar'; depois = 'Velas especiais'; d = @(
            'A &evela de lixar&r faz o vento do ventilador lixar os itens que passam por ele.'
            ''
            'Objetivo: fazer a vela de lixar.'
        ); item = 'dndesires:sanding_sail' }
        @{ t = 'Vela de ferver'; depois = 'Vela de lixar'; opcional = $true; d = @(
            'A &evela de ferver&r faz o vento ferver o que passa por ele.'
            ''
            'Objetivo: fazer a vela de ferver.'
        ); item = 'dndesires:seething_sail' }
        @{ t = 'Prensa hidráulica'; depois = 'Velas especiais'; marco = $true; sub = 'Máquinas mais fortes'; d = @(
            'A &eprensa hidráulica&r e o &eventilador industrial&r são versões mais fortes das máquinas do Create.'
            ''
            'Objetivo: fazer a prensa hidráulica.'
        ); item = 'dndesires:hydraulic_press' }
        @{ t = 'Ventilador industrial'; depois = 'Prensa hidráulica'; opcional = $true; d = @(
            'O &eventilador industrial&r sopra mais forte que o ventilador comum.'
            ''
            'Objetivo: fazer o ventilador industrial.'
        ); item = 'dndesires:industrial_fan' }
        @{ t = 'Motor Stirling'; depois = 'Velas especiais'; marco = $true; sub = 'Força e ferramentas'; d = @(
            'O &emotor Stirling&r gira com calor. É uma fonte de força pequena e simples.'
            ''
            'Objetivo: fazer o motor Stirling.'
        ); item = 'dndesires:stirling_engine' }
        @{ t = 'Furadeira de mão'; depois = 'Motor Stirling'; d = @(
            'A &efuradeira de mão&r quebra blocos rápido usando a força do Create.'
            ''
            'Objetivo: fazer a furadeira de mão.'
        ); item = 'dndesires:handheld_drill' }
        @{ t = 'Serra de mão'; depois = 'Furadeira de mão'; opcional = $true; d = @(
            'A &eserra de mão&r corta madeira rápido, no mesmo estilo da furadeira.'
            ''
            'Objetivo: fazer a serra de mão.'
        ); item = 'dndesires:handheld_saw' }
        @{ t = 'Milk-shake'; depois = 'Velas especiais'; marco = $true; sub = 'Comida'; d = @(
            'O Dreams and Desires tem &emilk-shakes&r. Misture no misturador e encha com o bico.'
            ''
            'Objetivo: fazer um milk-shake de baunilha.'
        ); item = 'dndesires:vanilla_milkshake' }
    ) }
    @{ t = 'Create: decoração'; g = 'Tecnologia'; icone = 'copycats:copycat_slope'; sub = 'Copycats+, Create Deco e Interiors'; m = @(
        @{ t = 'Blocos que copiam'; marco = $true; sub = 'Copycats+'; d = @(
            'Os blocos &ecopycat&r copiam a textura de qualquer bloco. Segure o bloco que você quer copiar e clique com o botão direito no copycat.'
            ''
            'Dá para ter degraus, rampas, portas e cercas de qualquer material.'
            ''
            'Objetivo: 4 rampas copycat.'
        ); item = 'copycats:copycat_slope'; q = 4 }
        @{ t = 'Porta que copia'; depois = 'Blocos que copiam'; d = @(
            'Portas e alçapões copycat ficam com a textura do bloco que você escolher.'
            ''
            'Objetivo: fazer uma porta copycat.'
        ); item = 'copycats:copycat_door' }
        @{ t = 'Cerca que copia'; depois = 'Porta que copia'; opcional = $true; d = @(
            'A &ecerca copycat&r combina com a parede ou a fachada da sua casa.'
            ''
            'Objetivo: fazer uma cerca copycat.'
        ); item = 'copycats:copycat_fence' }
        @{ t = 'Decoração industrial'; depois = 'Blocos que copiam'; marco = $true; sub = 'Create Deco'; d = @(
            'O Create Deco traz passarelas, grades, janelas e chapas no estilo do Create. Veja tudo no JEI.'
            ''
            'Objetivo: 8 passarelas de andesito.'
        ); item = 'createdeco:andesite_catwalk'; q = 8 }
        @{ t = 'Grades e janelas'; depois = 'Decoração industrial'; d = @(
            'Grades de andesito e janelas de latão deixam a fábrica mais bonita.'
            ''
            'Objetivo: 4 janelas de latão.'
        ); item = 'createdeco:brass_window'; q = 4 }
        @{ t = 'Barras'; depois = 'Grades e janelas'; opcional = $true; d = @(
            'Barras de metal em vários materiais, para jaulas e cercas.'
            ''
            'Objetivo: 8 barras de andesito.'
        ); item = 'createdeco:andesite_bars'; q = 8 }
        @{ t = 'Cadeiras'; depois = 'Blocos que copiam'; marco = $true; sub = 'Interiors'; d = @(
            'O Interiors traz cadeiras e sofás no estilo do Create. Funcionam também dentro de trens.'
            ''
            'Objetivo: fazer uma cadeira de alga.'
        ); item = 'interiors:kelp_chair' }
        @{ t = 'Mesa de parede'; depois = 'Cadeiras'; opcional = $true; d = @(
            'A &emesa de parede&r ocupa pouco espaço e serve de apoio na cozinha ou na sala.'
            ''
            'Objetivo: fazer uma mesa de parede.'
        ); item = 'interiors:wall_mounted_table' }
    ) }
    @{ t = 'Create: trens extras'; g = 'Tecnologia'; icone = 'createrailwaysnavigator:navigator'; sub = 'Navegador, painéis e terminal'; m = @(
        @{ t = 'Navegador'; marco = $true; sub = 'Create Railways Navigator'; d = @(
            'O &enavegador&r acha a rota de trem entre duas estações, com horários.'
            ''
            'Ele precisa de uma rede de trilhos pronta: veja o capítulo de trens.'
            ''
            'Objetivo: fazer o navegador.'
        ); item = 'createrailwaysnavigator:navigator' }
        @{ t = '> Create 5'; link = 'Create 5: trens > Trilhos'; depois = 'Navegador' }
        @{ t = 'Relógio de estação'; depois = 'Navegador'; d = @(
            'O &erelógio de estação&r mostra os horários e destinos dos trens.'
            ''
            'Objetivo: fazer o relógio de estação.'
        ); item = 'createrailwaysnavigator:train_station_clock' }
        @{ t = 'Painel avançado'; depois = 'Relógio de estação'; opcional = $true; d = @(
            'Monte um painel de partidas igual ao de estação de verdade.'
            ''
            'Objetivo: fazer o painel avançado.'
        ); item = 'createrailwaysnavigator:advanced_display' }
        @{ t = 'Terminal no trem'; depois = 'Navegador'; opcional = $true; mod = @('create-contraption-terminals'); sub = 'Contraption Terminals'; d = @(
            'O terminal do &eTom''s Storage&r funciona dentro de trens e máquinas que andam.'
            ''
            'Objetivo: usar um terminal dentro de um trem e clicar em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Create: Aeronautics'; g = 'Tecnologia'; icone = 'create:white_sail'; sub = 'Dirigíveis, aviões, barcos e carros'; m = @(
        @{ t = 'Dirigíveis'; marco = $true; mod = @('create-aeronautics'); sub = 'Create Aeronautics'; d = @(
            'Com o &eAeronautics&r, construções do Create &avoam&r: dirigíveis, aviões, barcos e carros.'
            ''
            'Você monta o veículo com blocos e ele anda sozinho, do jeito do Create.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = '> Create 1'; link = 'Create 1: o básico > O que é o Create'; depois = 'Dirigíveis' }
        @{ t = 'Blocos novos'; depois = 'Dirigíveis'; mod = @('create-aeronautics'); d = @(
            'Procure os blocos do Aeronautics no JEI (&eR&r no item) e veja o Ponder (&eW&r) de cada um.'
            ''
            'Objetivo: abrir o Ponder de um bloco do Aeronautics e clicar em &aConcluir&r.'
        ) }
        @{ t = 'Primeiro veículo'; depois = 'Blocos novos'; mod = @('create-aeronautics'); d = @(
            'Monte um veículo pequeno seguindo o Ponder. Teste em campo aberto, longe de construções.'
            ''
            'Objetivo: montar o primeiro veículo e clicar em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Explorar'; g = 'Aventura'; icone = 'naturescompass:naturescompass'; sub = 'Ferramentas para achar tudo pelo mundo'; m = @(
        @{ t = 'Pé na estrada'; marco = $true; sub = 'Comece por aqui'; d = @(
            'O mundo do Minezada tem muitas &eestruturas&r e muitos &ebiomas&r para descobrir. Os capítulos deste grupo mostram as ferramentas para achar tudo.'
            ''
            'Os &ebaús de estruturas&r são de cada jogador (&eLootr&r): quem chega depois também ganha o tesouro.'
            ''
            '&7Leve cama, comida, tochas e blocos. Marque o caminho no mapa (tecla &eM&7).'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Bússola de biomas'; depois = 'Pé na estrada'; d = @(
            'A &eBússola da natureza&r aponta para o bioma que você escolher. Aperte &eR&r no item para ver a receita: ela leva uma bússola comum, mudas e troncos.'
            ''
            'Clique com o botão direito no ar para abrir a lista. Escolha o bioma, clique no botão de buscar e siga a agulha.'
            ''
            'Objetivo: 1 Bússola da natureza.'
        ); item = 'naturescompass:naturescompass' }
        @{ t = 'Ilha de cogumelos'; depois = 'Bússola de biomas'; mod = @('natures-compass'); d = @(
            'Escolha &ecampos de cogumelo&r na lista da bússola e siga a agulha. Nesse bioma monstros não nascem sozinhos.'
            ''
            '&7Se a busca falhar, tente de novo de outro ponto: ela olha só uma área ao redor de você.'
            ''
            'Objetivo: visitar os campos de cogumelo.'
        ); bioma = 'minecraft:mushroom_fields' }
        @{ t = 'Bioma raro'; depois = 'Ilha de cogumelos'; mod = @('natures-compass'); opcional = $true; d = @(
            'Abra a bússola, escolha um bioma que você nunca viu e vá até ele.'
            ''
            'Quando chegar, clique em &aConcluir&r.'
        ) }
        @{ t = 'Bússola de estruturas'; depois = 'Bússola de biomas'; d = @(
            'A &eBússola do Explorador&r faz o mesmo com &eestruturas&r: vilas, templos, masmorras e castelos. Aperte &eR&r no item para ver a receita: ela leva uma bússola comum, teia de aranha e tijolos de pedra rachados.'
            ''
            'Clique com o botão direito no ar para abrir a lista de estruturas.'
            ''
            'Objetivo: 1 Bússola do Explorador.'
        ); item = 'explorerscompass:explorerscompass' }
        @{ t = 'Mansão da floresta'; depois = 'Bússola de estruturas'; mod = @('explorers-compass'); d = @(
            'Abra a &eBússola do Explorador&r, escolha a &emansão da floresta&r e siga a busca. A mansão fica longe e tem &eillagers&r dentro.'
            ''
            '&cLeve armadura, comida e armas:&r os illagers são fortes.'
            ''
            'Objetivo: achar uma mansão da floresta.'
        ); estrutura = 'minecraft:mansion' }
        @{ t = 'Estrutura rara'; depois = 'Mansão da floresta'; mod = @('explorers-compass'); opcional = $true; d = @(
            'Abra a bússola, escolha uma estrutura que você nunca visitou e vá até ela.'
            ''
            'Quando chegar, clique em &aConcluir&r.'
        ) }
        @{ t = 'Atlas'; depois = 'Bússola de estruturas'; opcional = $true; d = @(
            'O &eAtlas&r junta mapas em um livro e mostra um minimapa na tela. Aperte &eR&r no item para ver a receita: ela leva um livro e uma bola de slime ou um frasco de mel.'
            ''
            'Deixe o atlas na &ebarra de itens&r (a faixa de baixo da tela). É lá que ele funciona.'
            ''
            'Objetivo: 1 Atlas.'
        ); item = 'map_atlases:atlas' }
        @{ t = 'Atlas na mão secundária'; depois = 'Atlas'; mod = @('map-atlases-forge'); opcional = $true; d = @(
            'Com o atlas na barra de itens, o minimapa aparece na tela enquanto você anda.'
            ''
            'Para guardar mapas nele, junte o atlas e mapas na mesa de trabalho. Em &eControles&r tem teclas do atlas, como abrir o mapa e marcar um ponto.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Atlas em outra dimensão'; depois = 'Atlas na mão secundária'; mod = @('map-atlases-forge'); opcional = $true; d = @(
            'Leve o atlas para o &eNether&r ou o &eEnd&r, mantenha ele na barra de itens e faça mapas lá também.'
            ''
            'Passe o mouse sobre o atlas para ver quantos mapas ele tem.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Waystone'; depois = 'Pé na estrada'; marco = $true; sub = 'Waystones'; d = @(
            'Os &eobeliscos&r (waystones) são pedras de teletransporte. Ache um em uma vila ou faça o seu: aperte &eR&r no item para ver a receita, que leva uma Pedra de Teletransporte.'
            ''
            'Clique com o botão direito no obelisco para ativar. Depois, em qualquer obelisco ativado, escolha o destino na lista.'
            ''
            'Objetivo: 1 obelisco.'
        ); item = 'waystones:waystone' }
        @{ t = 'Pergaminho de volta'; depois = 'Waystone'; d = @(
            'O &ePergaminho de Retorno&r é feito com papel, tinta e pepitas de ouro: aperte &eR&r no item para ver a receita.'
            ''
            'Segure o botão direito até a barra encher para usar. Passe o mouse sobre o item para ver o destino.'
            ''
            'Objetivo: 1 Pergaminho de Retorno.'
        ); item = 'waystones:return_scroll' }
        @{ t = 'Pedra de teleporte'; depois = 'Waystone'; d = @(
            'A &ePedra de Teletransporte&r leva você a um obelisco que você já ativou. Aperte &eR&r no item para ver a receita.'
            ''
            'Segure o botão direito para usar e escolha o destino na lista. Ela gasta durabilidade e tem tempo de recarga.'
            ''
            'Objetivo: 1 Pedra de Teletransporte.'
        ); item = 'waystones:warp_stone' }
        @{ t = 'Placa de teleporte'; depois = 'Pedra de teleporte'; opcional = $true; d = @(
            'A &ePlaca de Teletransporte&r liga dois pontos: pise em uma e saia na outra. Aperte &eR&r no item para ver a receita.'
            ''
            'Para ligar duas placas, coloque um &eDormant Shard&r em uma delas, leve o fragmento já sintonizado até a outra e coloque lá. Passe o mouse sobre o fragmento para ver a dica.'
            ''
            'Objetivo: 1 Placa de Teletransporte.'
        ); item = 'waystones:warp_plate' }
        @{ t = 'Saco de dormir'; depois = 'Pé na estrada'; marco = $true; sub = 'Comforts'; d = @(
            'O &eSaco de Dormir&r deixa você dormir em qualquer lugar. Aperte &eR&r no item para ver a receita: é só lã.'
            ''
            'Segure &eShift&r e clique com o botão direito no chão para colocar. Ele tenta dormir sozinho.'
            ''
            '&7Às vezes o saco quebra depois de usar. Se aparecer "ainda não está com sono", espere um pouco.'
            ''
            'Objetivo: 1 Saco de Dormir.'
        ); item = 'comforts:sleeping_bag_white' }
        @{ t = 'Rede'; depois = 'Saco de dormir'; d = @(
            'O &ePano de Rede&r é a cama de dia. Aperte &eR&r no item para ver a receita.'
            ''
            'Para colocar, você precisa de &eCorda e Prego&r no inventário. Se aparecer aviso de horário, leia o que ele pede.'
            ''
            'Objetivo: 1 Pano de Rede.'
        ); item = 'comforts:hammock_white' }
        @{ t = 'Corda e prego'; depois = 'Rede'; d = @(
            'A &eCorda e Prego&r é usada para colocar a rede. Aperte &eR&r no item para ver a receita: leva barbante e ferro.'
            ''
            'Objetivo: 1 Corda e Prego.'
        ); item = 'comforts:rope_and_nail' }
        @{ t = 'Cochilo na rede'; depois = 'Corda e prego'; mod = @('comforts'); opcional = $true; d = @(
            'Coloque o pano de rede e clique com o botão direito nele para deitar. Se o jogo disser que você não pode descansar agora, leia o aviso: ele diz o motivo.'
            ''
            'Quando acordar, clique em &aConcluir&r.'
        ) }
        @{ t = 'Escova de ferro'; depois = 'Pé na estrada'; marco = $true; sub = 'Better Archeology'; d = @(
            'O &eBetter Archeology&r deixa a arqueologia maior. Escove &eterra fossilífera&r e areia ou cascalho suspeitos para achar tesouros. Aperte &eR&r na Iron Brush para ver a receita: pena, ferro e graveto.'
            ''
            'Segure o botão direito sobre o bloco para escovar.'
            ''
            'Objetivo: 1 Iron Brush.'
        ); item = 'betterarcheology:iron_brush' }
        @{ t = 'Cacos de artefato'; depois = 'Escova de ferro'; d = @(
            'Escove blocos suspeitos (areia do deserto, cascalho da planície, areia vermelha, areia debaixo dágua) e a &eterra fossilífera&r. Às vezes saem &eArtifact Shards&r.'
            ''
            'Objetivo: 1 Artifact Shards.'
        ); item = 'betterarcheology:artifact_shards' }
        @{ t = 'Mesa de arqueologia'; depois = 'Cacos de artefato'; d = @(
            'A &eArcheology Table&r identifica os artefatos. Aperte &eR&r no item para ver a receita: leva uma escova, cacos e tábuas.'
            ''
            'Objetivo: 1 Archeology Table.'
        ); item = 'betterarcheology:archeology_table' }
        @{ t = 'Artefato identificado'; depois = 'Mesa de arqueologia'; mod = @('better-archeology'); d = @(
            'Junte 9 cacos na mesa de trabalho para fazer um &eUnidentified Artifact&r.'
            ''
            'Ponha ele na &eArcheology Table&r (botão direito) e pegue o resultado. Alguns dão livros com encantamentos novos.'
            ''
            'Quando identificar um, clique em &aConcluir&r.'
        ) }
        @{ t = 'Totem do crescimento'; depois = 'Artefato identificado'; opcional = $true; d = @(
            'O &eTotem of Growth&r não tem receita: ele aparece no mundo, entre ruínas. Perto dele, plantas crescem mais rápido.'
            ''
            'Aperte &eU&r no item para ver mais.'
            ''
            'Objetivo: 1 Totem of Growth.'
        ); item = 'betterarcheology:growth_totem' }
        @{ t = 'Chapéus'; depois = 'Pé na estrada'; mod = @('hats-renewed'); opcional = $true; sub = 'Hats Renewed'; d = @(
            'O &eHats Renewed&r tem centenas de chapéus que enfeitam o seu personagem. Derrote bichos para desbloquear o chapéu deles.'
            ''
            'Abra o menu com a tecla &eOpen Hats Menu&r (veja em Controles, categoria Hats) e clique em &eEquip&r.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Coleção de chapéus'; depois = 'Chapéus'; mod = @('hats-renewed'); opcional = $true; d = @(
            'No menu dos chapéus, veja a raridade de cada um (comum, incomum, raro, épico e lendário). Junte chapéus de cinco bichos diferentes.'
            ''
            'Quando tiver os cinco, clique em &aConcluir&r.'
        ) }
        @{ t = 'Chapéu de mob raro'; depois = 'Coleção de chapéus'; mod = @('hats-renewed'); opcional = $true; d = @(
            'Derrote um bicho difícil, como um chefe ou um monstro do Nether, para tentar desbloquear o chapéu dele. Depois use ele no menu.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Minecraft mais novo'; depois = 'Pé na estrada'; mod = @('vanillabackport'); marco = $true; sub = 'Vanilla Backport'; d = @(
            'O pack traz para a 1.21.1 coisas de versões mais novas do Minecraft: ferramentas de cobre, o jardim pálido, o ghast feliz e mais.'
            ''
            'Cada ramo abaixo mostra uma novidade.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Picareta de cobre'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
            'O cobre agora faz ferramentas e armadura. Aperte &eR&r na &eCopper Pickaxe&r para ver a receita.'
            ''
            'Objetivo: 1 Copper Pickaxe.'
        ); item = 'minecraft:copper_pickaxe' }
        @{ t = 'Espada de cobre'; depois = 'Picareta de cobre'; mod = @('vanillabackport'); d = @(
            'A &eCopper Sword&r também usa cobre. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: 1 Copper Sword.'
        ); item = 'minecraft:copper_sword' }
        @{ t = 'Capacete de cobre'; depois = 'Espada de cobre'; mod = @('vanillabackport'); d = @(
            'A armadura de cobre começa pelo &eCopper Helmet&r. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: 1 Copper Helmet.'
        ); item = 'minecraft:copper_helmet' }
        @{ t = 'Tocha de cobre'; depois = 'Capacete de cobre'; mod = @('vanillabackport'); d = @(
            'A &eCopper Torch&r é feita com pepita de cobre, carvão e graveto. Ela rende 4 por receita. Aperte &eR&r no item para ver como.'
            ''
            'Objetivo: 8 Copper Torch.'
        ); item = 'minecraft:copper_torch'; q = 8 }
        @{ t = 'Baú de cobre'; depois = 'Tocha de cobre'; mod = @('vanillabackport'); d = @(
            'O &eCopper Chest&r é um baú feito de lingotes de cobre ao redor de um baú comum. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: 1 Copper Chest.'
        ); item = 'minecraft:copper_chest' }
        @{ t = 'Jardim pálido'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
            'O &ejardim pálido&r é uma floresta cinza e silenciosa. Ache uma e corte o &eTronco de Carvalho Pálido&r.'
            ''
            'Objetivo: 8 Tronco de Carvalho Pálido.'
        ); item = 'minecraft:pale_oak_log'; q = 8 }
        @{ t = 'Coração do rangedor'; depois = 'Jardim pálido'; mod = @('vanillabackport'); d = @(
            'O &eCoração de Rangente&r fica em árvores do jardim pálido e os &eRangentes&r (monstros de madeira) vêm dele. Também dá para fazer um: aperte &eR&r no item para ver a receita.'
            ''
            '&cO Rangente só anda quando você não olha para ele.&r'
            ''
            'Objetivo: 1 Coração de Rangente.'
        ); item = 'minecraft:creaking_heart' }
        @{ t = 'Prateleira nova'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
            'A &eprateleira&r (Oak Shelf) mostra itens na parede. Aperte &eR&r no item para ver a receita: leva troncos descascados.'
            ''
            'Objetivo: 1 Oak Shelf.'
        ); item = 'minecraft:oak_shelf' }
        @{ t = 'Folhas caídas'; depois = 'Prateleira nova'; opcional = $true; mod = @('vanillabackport'); d = @(
            'A &eSerrapilheira&r enfeita o chão. Para fazer, derreta folhas na fornalha. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: 8 Serrapilheira.'
        ); item = 'minecraft:leaf_litter'; q = 8 }
        @{ t = 'Ghast seco'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
            'O &eGhast Seco&r é um bloco que você faz com lágrimas de ghast e areia de almas. Aperte &eR&r no item para ver a receita.'
            ''
            'Ponha ele na água: ele se hidrata e vira um &eGhast Feliz&r, que dá para montar com um arreio.'
            ''
            'Objetivo: 1 Ghast Seco.'
        ); item = 'minecraft:dried_ghast' }
        @{ t = 'Vilas e caminhos'; mod = @('mmv-moogs-missing-villages', 'mp-moogs-paths'); depois = 'Bússola de estruturas'; sub = 'Moog'; d = @(
            'Agora tem &evilas na selva, no pântano e na floresta escura&r. Também aparecem &ecaminhos de terra&r pelo mundo.'
            ''
            'Dica: aldeões cartógrafos podem vender mapas que apontam para essas vilas.'
            ''
            'Quando achar uma dessas vilas, clique em &aConcluir&r.'
        ) }
        @{ t = 'Acampar'; mod = @('lets-do-camping'); depois = 'Pé na estrada'; marco = $true; sub = "Let's Do Camping"; d = @(
            'O &eLets Do Camping&r traz barraca, mochila, churrasqueira e marshmallow para viagens longas. Aperte &eR&r em cada item para ver a receita.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Barraca'; depois = 'Acampar'; d = @(
            'A &eTenda&r (Tent) é uma cama que você monta longe de casa. É feita com lã e gravetos. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: 1 tenda (White Tent ou outra cor).'
        ); item = 'camping:tent_white' }
        @{ t = 'Mochila pequena'; depois = 'Barraca'; d = @(
            'A &eSmall Backpack&r guarda itens extras. Clique com o botão direito no chão para colocar, ou equipe nas costas pelo Curios (espaço &eback&r).'
            ''
            'Objetivo: 1 Small Backpack.'
        ); item = 'camping:small_backpack' }
        @{ t = 'Mochila de trilha'; depois = 'Mochila pequena'; d = @(
            'A &eHiking Backpack&r guarda mais. Ela vem da mochila pequena melhorada com saco de dormir, ferro e couro. Aperte &eR&r no item para ver.'
            ''
            'Objetivo: 1 Hiking Backpack.'
        ); item = 'camping:large_backpack' }
        @{ t = 'Churrasqueira'; depois = 'Acampar'; d = @(
            'A &eGrill&r assa carne. Aperte &eR&r no item para ver a receita: leva uma fogueira e ferro. Ponha carne crua nela.'
            ''
            'Objetivo: 1 Grill.'
        ); item = 'camping:grill' }
        @{ t = 'Marshmallow assado'; depois = 'Churrasqueira'; forma = 'heart'; d = @(
            'Faça &eMarshmallow&r com açúcar e ovo (aperte &eR&r para ver) e asse na fogueira, esperando uns segundos.'
            ''
            'Objetivo: 1 Roasted Marshmallow.'
        ); item = 'camping:roasted_marshmallow' }
        @{ t = 'Repelente'; depois = 'Acampar'; opcional = $true; d = @(
            'O &eMosquito Repellent&r é feito com frasco de vidro, frutinha doce e samambaia. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: 1 Mosquito Repellent.'
        ); item = 'camping:mosquito_repellent' }
    ) }
    @{ t = 'Masmorras e tesouros'; g = 'Aventura'; icone = 'artifacts:cloud_in_a_bottle'; sub = 'Masmorras, templos e minas reformulados'; m = @(
        @{ t = 'Baú só seu'; marco = $true; sub = 'Tesouro para cada jogador'; d = @(
            'Baús de masmorras, templos e minas são do &eLootr&r: cada jogador ganha o &apróprio tesouro&r em cada baú, então ninguém leva a sua parte.'
            ''
            'Não quebre o baú: é só clicar com o botão direito e pegar o que aparecer.'
            ''
            'Objetivo: abrir um baú de estrutura.'
        ); conquista = 'lootr:1chest' }
        @{ t = 'Barril do tesouro'; depois = 'Baú só seu'; opcional = $true; d = @(
            'O Lootr também vale para &ebarris&r. Procure barris em estruturas e abra um com o botão direito.'
            ''
            'Objetivo: abrir um barril de estrutura.'
        ); conquista = 'lootr:1barrel' }
        @{ t = 'Caçador de baús'; depois = 'Barril do tesouro'; opcional = $true; d = @(
            'Abra &e25 recipientes do Lootr&r (baús ou barris de estrutura). Vá explorando: o livro conta sozinho.'
            ''
            'Objetivo: abrir 25 baús ou barris do Lootr.'
        ); conquista = 'lootr:25loot' }
        @{ t = 'Masmorra'; depois = 'Baú só seu'; marco = $true; sub = 'YUNG''s Better Dungeons'; d = @(
            'As salas de monstro pequenas ficaram maiores e mudam conforme o bicho: zumbi, esqueleto ou aranha. Ache uma andando por cavernas e minas.'
            ''
            'Cuidado com o &egerador de monstros&r no meio: quebre com a picareta ou ilumine tudo com tochas. Depois abra os baús.'
            ''
            'Objetivo: achar uma sala de monstro reformada (masmorra pequena).'
        ); conquista = 'betterdungeons:small_dungeon' }
        @{ t = 'Todas as masmorras'; depois = 'Masmorra'; opcional = $true; d = @(
            'Explore todos os tipos de masmorra do YUNG''s Better Dungeons (zumbi, esqueleto e aranha, entre outros). Pode demorar: faça no seu ritmo.'
            ''
            'Objetivo: visitar todos os tipos de masmorra.'
        ); conquista = 'betterdungeons:all_dungeons' }
        @{ t = 'Mina abandonada'; depois = 'Masmorra'; d = @(
            'As minas abandonadas mudam com o bioma: de gelo, de deserto, de selva, de cogumelo, de mesa e outras.'
            ''
            'Leve tochas e uma picareta para não se perder no escuro. Para entrar em uma, ache a boca da mina na superfície ou cave e cruze com ela.'
            ''
            'Objetivo: achar uma mina abandonada.'
        ); estrutura = 'bettermineshafts:mineshaft_oak' }
        @{ t = 'Templo do deserto'; depois = 'Mina abandonada'; d = @(
            'O templo do deserto virou um &elabirinto com armadilhas&r, com um &aFaraó&r como chefe no fim.'
            ''
            '&cOlhe onde pisa.&r'
            ''
            'Objetivo: matar o Faraó do templo.'
        ); conquista = 'betterdeserttemples:temple_clear' }
        @{ t = 'Templo da selva'; depois = 'Templo do deserto'; d = @(
            'O templo da selva ficou maior e cheio de salas.'
            ''
            'Leve tochas, ande devagar e abra todos os baús que achar.'
            ''
            'Objetivo: achar um templo da selva.'
        ); estrutura = 'betterjungletemples:jungle_temple' }
        @{ t = 'Cabana da bruxa'; depois = 'Templo da selva'; opcional = $true; d = @(
            'As cabanas de bruxa ficam em pântanos. Ande pelo pântano com cuidado: a bruxa joga poções.'
            ''
            'Objetivo: achar uma cabana de bruxa.'
        ); estrutura = 'betterwitchhuts:witch_hut' }
        @{ t = 'Taverna'; depois = 'Masmorra'; d = @(
            'O &eDungeons and Taverns&r espalha &etavernas&r pelo mundo. O &ecartógrafo&r da taverna vende um &emapa de aventura&r que leva a uma missão.'
            ''
            'Objetivo: achar uma taverna.'
        ); conquista = 'nova_structures:adventure/find_tavern' }
        @{ t = 'Artefato'; depois = 'Baú só seu'; marco = $true; sub = 'Artifacts'; d = @(
            'Os &eArtifacts&r são itens mágicos achados em acampamentos subterrâneos, baús de estruturas e mímicos: &eNuvem na Garrafa&r (pulo duplo), &eTênis de Corrida&r, &ePingente de Chamas&r e muito mais.'
            ''
            'Para usar, coloque no espaço de &eacessório&r do inventário. Aperte &eU&r em um item no JEI para ver onde ele aparece.'
            ''
            'Objetivo: 1 Nuvem na Garrafa.'
        ); item = 'artifacts:cloud_in_a_bottle' }
        @{ t = 'Tênis de corrida'; depois = 'Artefato'; opcional = $true; d = @(
            'O &eTênis de Corrida&r deixa você mais rápido.'
            ''
            'Ele vai em um espaço de acessório.'
            ''
            'Objetivo: 1 Tênis de Corrida.'
        ); item = 'artifacts:running_shoes' }
        @{ t = 'Pingente de fogo'; depois = 'Tênis de corrida'; opcional = $true; d = @(
            'O &ePingente de Chamas&r tem chance de incendiar quem ataca você.'
            ''
            'Ele vai em um espaço de acessório.'
            ''
            'Objetivo: 1 Pingente de Chamas.'
        ); item = 'artifacts:flame_pendant' }
        @{ t = 'Garras de cavar'; depois = 'Artefato'; opcional = $true; d = @(
            'As &eGarras de Escavação&r aumentam a velocidade de quebrar blocos.'
            ''
            'Elas vão nos espaços de acessório.'
            ''
            'Objetivo: 1 Garras de Escavação.'
        ); item = 'artifacts:digging_claws' }
        @{ t = 'Baú que morde'; depois = 'Artefato'; opcional = $true; d = @(
            'Às vezes um baú de acampamento é um &emímico&r. Ele ataca quando você abre. Mate um: ele deixa artefatos.'
            ''
            'Objetivo: matar um mímico.'
        ); conquista = 'artifacts:chest_slayer' }
    ) }
    @{ t = 'Grandes estruturas'; g = 'Aventura'; icone = 'minecraft:netherite_sword'; sub = 'When Dungeons Arise: castelos, navios e torres gigantes'; m = @(
        @{ t = 'Estruturas gigantes'; marco = $true; sub = 'When Dungeons Arise'; d = @(
            'O &eWhen Dungeons Arise&r espalha construções enormes, cheias de inimigos e baús.'
            ''
            'Vá com &earmadura de ferro ou melhor&r, comida e amigos. Cada missão diz em que bioma procurar. Os &eMapas do Explorador&r (baús de acampamentos de mercador) apontam algumas delas.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Moinho dos illagers'; depois = 'Estruturas gigantes'; marco = $true; sub = 'Os illagers'; d = @(
            'Um &emoinho dos illagers&r, guardado por saqueadores. Procure em &aplanícies&r e campos floridos.'
            ''
            'Ataque de longe com arco e não entre sozinho. Dica: o arco é feito na mesa de trabalho (aperte &eR&r no item).'
            ''
            'Objetivo: achar um moinho dos illagers.'
        ); estrutura = 'dungeons_arise:illager_windmill' }
        @{ t = 'Forte illager'; depois = 'Moinho dos illagers'; d = @(
            'Um &eforte&r inteiro de illagers, com várias salas e baús. Procure em &abiomas de neve e taiga&r.'
            ''
            'Objetivo: achar um forte illager.'
        ); estrutura = 'dungeons_arise:illager_fort' }
        @{ t = 'Galé illager'; depois = 'Forte illager'; opcional = $true; d = @(
            'Os illagers também navegam: ache uma &egalé&r (navio grande) no &amar&r. Use um barco ou o mapa (&eM&r) para explorar.'
            ''
            'Objetivo: achar uma galé illager.'
        ); estrutura = 'dungeons_arise:illager_galley' }
        @{ t = 'Vila dos bandidos'; depois = 'Estruturas gigantes'; d = @(
            'Uma &evila de bandidos&r em &abiomas de mesa (badlands)&r. Os bandidos atacam em grupo.'
            ''
            'Objetivo: achar uma vila de bandidos.'
        ); estrutura = 'dungeons_arise:bandit_village' }
        @{ t = 'Palácio Shiraz'; depois = 'Vila dos bandidos'; d = @(
            'Um &epalácio&r enorme no &adeserto&r, com muitos salões.'
            ''
            'Objetivo: achar o palácio Shiraz.'
        ); estrutura = 'dungeons_arise:shiraz_palace' }
        @{ t = 'Coliseu'; depois = 'Estruturas gigantes'; marco = $true; sub = 'Arenas e templos'; d = @(
            'Uma &earena&r gigante, cheia de inimigos. Fica em &aplanícies&r.'
            ''
            'Entre com vida cheia e comida boa.'
            ''
            'Objetivo: achar um coliseu.'
        ); estrutura = 'dungeons_arise:coliseum' }
        @{ t = 'Templo infestado'; depois = 'Coliseu'; d = @(
            'Um templo tomado por &etraças&r, em &ataiga ou colinas&r.'
            ''
            'Traças saem de blocos infestados quando você os quebra. Cuidado.'
            ''
            'Objetivo: achar um templo infestado.'
        ); estrutura = 'dungeons_arise:infested_temple' }
        @{ t = 'Torres espinhosas'; depois = 'Templo infestado'; d = @(
            'As &eThornborn Towers&r ficam em &aflorestas&r e são cheias de espinhos.'
            ''
            'Objetivo: achar as torres espinhosas.'
        ); estrutura = 'dungeons_arise:thornborn_towers' }
        @{ t = 'Asilo da praga'; depois = 'Torres espinhosas'; marco = $true; sub = 'O lugar mais assustador do pack'; d = @(
            'O &eAsilo da Praga&r aparece em florestas e taigas. É perigoso: &cvá bem preparado&r, com armadura boa, poções e amigos.'
            ''
            'Objetivo: achar o asilo da praga.'
        ); estrutura = 'dungeons_arise:plague_asylum' }
        @{ t = 'Navio pirata fantasma'; depois = 'Estruturas gigantes'; d = @(
            'Um &enavio pirata morto-vivo&r no &amar&r, cheio de inimigos.'
            ''
            'Objetivo: achar um navio pirata fantasma.'
        ); estrutura = 'dungeons_arise:undead_pirate_ship' }
        @{ t = 'Farol'; depois = 'Navio pirata fantasma'; opcional = $true; d = @(
            'Um &efarol&r em &apraias ou planícies&r.'
            ''
            'Objetivo: achar um farol.'
        ); estrutura = 'dungeons_arise:lighthouse' }
        @{ t = 'Dirigível'; depois = 'Estruturas gigantes'; marco = $true; sub = 'Estruturas no céu'; d = @(
            'Um &edirigível&r voando alto no céu, sobre vários biomas de terra. Leve blocos para chegar até ele.'
            ''
            'Objetivo: achar um dirigível.'
        ); estrutura = 'dungeons_arise:small_blimp' }
        @{ t = 'Conquistador celeste'; depois = 'Dirigível'; d = @(
            'O &eConquistador Celestial&r é um navio voador gigante, também no céu sobre terra firme.'
            ''
            'Objetivo: achar o conquistador celeste.'
        ); estrutura = 'dungeons_arise:heavenly_conqueror' }
        @{ t = 'Minas profundas'; depois = 'Estruturas gigantes'; d = @(
            'Um &ecomplexo de mineração&r abandonado, no &asubsolo&r. Cave com cuidado e leve tochas.'
            ''
            'Objetivo: achar um complexo de mineração.'
        ); estrutura = 'dungeons_arise:mining_complex' }
        @{ t = 'Vila dos cogumelos'; depois = 'Minas profundas'; opcional = $true; d = @(
            'Uma &evila de cogumelos&r gigantes, em &aflorestas&r.'
            ''
            'Objetivo: achar uma vila de cogumelos.'
        ); estrutura = 'dungeons_arise:mushroom_village' }
        @{ t = 'Monastério'; depois = 'Vila dos cogumelos'; opcional = $true; d = @(
            'Um &emosteiro&r em taigas, colinas e montanhas.'
            ''
            'Objetivo: achar um monastério.'
        ); estrutura = 'dungeons_arise:monastery' }
    ) }
    @{ t = 'Pelo mundo'; g = 'Aventura'; icone = 'minecraft:filled_map'; sub = 'Vilas, ruínas, torres e acampamentos'; m = @(
        @{ t = 'Viajante'; marco = $true; sub = 'Comece por aqui'; d = @(
            'Vários mods espalham &eestruturas pequenas&r pelo mundo: ruínas, torres, acampamentos, pontes e vilas novas.'
            ''
            'Para achar uma estrutura sem andar à toa, faça uma &eBússola do Explorador&r (aperte &eR&r no item). Clique direito com ela, escolha a estrutura na lista e clique em &eBuscar grupo&r.'
            ''
            'Quase todas as construções têm baú. Vale parar para olhar.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Vila nova'; depois = 'Viajante'; marco = $true; sub = 'Vilas'; d = @(
            'O &eTowns and Towers&r traz vilas de estilos diferentes. A &evila sueca&r aparece em florestas e taigas frias.'
            ''
            'Clique direito em um aldeão para trocar esmeraldas por itens úteis.'
            ''
            'Objetivo: achar uma vila sueca.'
        ); estrutura = 'towns_and_towers:exclusives/village_swedish' }
        @{ t = 'Vila mediterrânea'; depois = 'Vila nova'; opcional = $true; d = @(
            'Outra vila do Towns and Towers. Ela aparece em matagais e terras secas e quentes.'
            ''
            'Objetivo: achar uma vila mediterrânea.'
        ); estrutura = 'towns_and_towers:exclusives/village_mediterranean' }
        @{ t = 'Vila dos sapos'; depois = 'Vila nova'; opcional = $true; d = @(
            'O &eRibbits&r tem vilas de sapos no &epântano&r. Eles trocam itens por &efragmentos de ametista&r: clique direito em um sapo para ver as ofertas.'
            ''
            'Objetivo: achar uma vila de sapos.'
        ); estrutura = 'ribbits:ribbit_village' }
        @{ t = 'Vila do pântano'; depois = 'Vila nova'; opcional = $true; d = @(
            'Uma &evila no pântano&r do Dungeons and Taverns. Procure em biomas de pântano.'
            ''
            'Objetivo: achar uma vila no pântano.'
        ); conquista = 'nova_structures:adventure/find_swamp_village' }
        @{ t = 'Torre do mago'; depois = 'Viajante'; marco = $true; sub = 'Torres e ruínas'; d = @(
            'O &eStructory Towers&r espalha torres pelo mundo. A &etorre do mago&r aparece em florestas.'
            ''
            'Entre com cuidado: pode ter bichos no caminho.'
            ''
            'Objetivo: achar a torre do mago.'
        ); estrutura = 'structory_towers:wizard_tower' }
        @{ t = 'Mansão velha'; depois = 'Torre do mago'; d = @(
            'O &eStructory&r tem ruínas com história. A &emansão velha&r aparece em floresta escura e em taiga de árvores gigantes.'
            ''
            'Objetivo: achar a mansão velha.'
        ); estrutura = 'structory:old_manor' }
        @{ t = 'Cemitério'; depois = 'Mansão velha'; opcional = $true; d = @(
            'Um &ecemitério&r com uma capela abandonada, do Structory.'
            ''
            'Objetivo: achar um cemitério.'
        ); estrutura = 'structory:graveyard' }
        @{ t = 'Acampamento'; depois = 'Torre do mago'; d = @(
            'O &eExplorify&r tem acampamentos, mausoléus e torres de vigia. O &eacampamento&r aparece em taigas.'
            ''
            'Objetivo: achar um acampamento.'
        ); estrutura = 'explorify:campsite' }
        @{ t = 'Mausoléu'; depois = 'Acampamento'; opcional = $true; d = @(
            'Um &emausoléu&r do Explorify. Procure em florestas e taigas.'
            ''
            'Objetivo: achar um mausoléu.'
        ); estrutura = 'explorify:mausoleum' }
        @{ t = 'Mansão illager'; depois = 'Torre do mago'; d = @(
            'O &eDungeons and Taverns&r tem uma &emansão illager&r nova. Dentro moram illagers: leve armadura e espada.'
            ''
            'Objetivo: achar uma mansão illager.'
        ); conquista = 'nova_structures:adventure/find_illager_manor' }
        @{ t = 'Ruínas de cristal'; depois = 'Acampamento'; opcional = $true; d = @(
            'As &eruínas esquecidas&r do Galosphere ficam na superfície, em rios, montanhas, taigas e selvas.'
            ''
            'Elas têm blocos suspeitos. Faça uma &epincel&r (aperte &eR&r no item) e use nos blocos para escavar tesouros.'
            ''
            'Objetivo: achar as ruínas esquecidas.'
        ); conquista = 'galosphere:adventure/find_forgotten_ruins' }
        @{ t = 'Cidade antiga'; depois = 'Viajante'; marco = $true; sub = 'Cuidado com o Warden'; d = @(
            'No subsolo bem fundo e escuro ficam as &ecidades antigas&r. Ande agachado: o barulho chama o &eWarden&r.'
            ''
            'Objetivo: achar uma cidade antiga.'
        ); estrutura = 'minecraft:ancient_city' }
        @{ t = 'Câmaras de desafio'; depois = 'Cidade antiga'; d = @(
            'Salas com &egeradores de desafio&r. Vença as ondas de bichos para ganhar &echaves de desafio&r e abrir os cofres.'
            ''
            'Objetivo: achar uma câmara de desafio.'
        ); estrutura = 'minecraft:trial_chambers' }
        @{ t = 'Monumento do oceano'; depois = 'Viajante'; marco = $true; sub = 'Oceano'; d = @(
            'O monumento do oceano fica em oceano fundo. Leve &epoção de respirar na água&r e leite para tirar a fadiga dos guardiões.'
            ''
            'Objetivo: achar um monumento do oceano.'
        ); estrutura = 'betteroceanmonuments:ocean_monument' }
        @{ t = 'Cem estruturas'; depois = 'Viajante'; mod = @('moogs-voyager-structures'); opcional = $true; sub = 'Moog''s Voyager Structures'; d = @(
            'O &eMoog''s Voyager Structures&r espalha mais de 130 estruturas pequenas pelo mundo: casas, poços, ilhas flutuantes e muito mais.'
            ''
            'Ache três diferentes e clique em &aConcluir&r.'
        ) }
    ) }
    @{ t = 'Nether e End'; g = 'Aventura'; icone = 'minecraft:end_crystal'; sub = 'Fortalezas, castelos e a luta com o dragão'; m = @(
        @{ t = 'Fortaleza do Nether'; marco = $true; sub = 'Casa dos blazes'; d = @(
            'A fortaleza do Nether ficou maior e mais bonita (YUNG''s). Procure no Nether, andando com cuidado. Lá nascem os &eblazes&r e os &eesqueletos wither&r.'
            ''
            'Leve armadura boa, blocos para ponte e comida. Cair na lava é o perigo número um.'
            ''
            'Objetivo: achar a fortaleza do Nether.'
        ); estrutura = 'betterfortresses:fortress' }
        @{ t = 'Vara de blaze'; depois = 'Fortaleza do Nether'; d = @(
            'Os blazes voam e atiram bolas de fogo. Use um &earco&r ou bolas de neve, e bata de perto só quando eles descerem.'
            ''
            'Eles deixam a &evara de blaze&r. Na mesa de trabalho ela vira pó de blaze, usado nos olhos de ender.'
            ''
            'Objetivo: 6 varas de blaze.'
        ); item = 'minecraft:blaze_rod'; q = 6 }
        @{ t = 'Seguir o olho'; depois = 'Vara de blaze'; d = @(
            'Faça um &eolho de ender&r e jogue (clique direito): ele voa na direção da fortaleza onde fica o portal do End. Aperte &eR&r no item para ver a receita.'
            ''
            'Objetivo: seguir um olho de ender.'
        ); conquista = 'minecraft:story/follow_ender_eye' }
        @{ t = 'Fortaleza do End'; depois = 'Seguir o olho'; marco = $true; sub = 'Caminho do dragão'; d = @(
            'Esta é a fortaleza do mundo normal, em versão &emaior&r do YUNG''s Better Strongholds. O portal para o End fica no fundo. Use os olhos de ender para achar o caminho.'
            ''
            'Objetivo: achar a fortaleza do End.'
        ); estrutura = 'betterstrongholds:stronghold' }
        @{ t = 'Dragão do Ender'; depois = 'Fortaleza do End'; marco = $true; forma = 'diamond'; sub = 'Ilha do dragão reformulada'; d = @(
            'Entre no portal e enfrente o dragão. Destrua os &ecristais&r nas torres antes de bater nele.'
            ''
            'Leve arco, muitos blocos e um &ebalde de água&r.'
            ''
            'Objetivo: matar o dragão do Ender.'
        ); mata = 'minecraft:ender_dragon'; p = 'minecraft:diamond'; n = 8 }
        @{ t = 'Cidade do End'; depois = 'Dragão do Ender'; marco = $true; sub = 'Ilhas de fora'; d = @(
            'Depois do dragão, jogue uma pérola de ender no portal pequeno que aparece. Ele leva às &eilhas de fora&r, onde ficam as &ecidades do End&r, com baús e navios.'
            ''
            'Objetivo: achar uma cidade do End.'
        ); estrutura = 'minecraft:end_city' }
        @{ t = 'Castelo proibido'; depois = 'Fortaleza do Nether'; d = @(
            'O &eIncendium&r tem estruturas novas no Nether. O &ecastelo proibido&r é uma delas, grande e com muitos inimigos.'
            ''
            'Objetivo: achar o castelo proibido.'
        ); estrutura = 'incendium:forbidden_castle' }
        @{ t = 'Vila piglin'; depois = 'Castelo proibido'; opcional = $true; d = @(
            'Uma &evila de piglins&r do Incendium. Vista uma peça de armadura de &eouro&r para os piglins não atacarem.'
            ''
            'Objetivo: achar a vila piglin.'
        ); estrutura = 'incendium:piglin_village' }
        @{ t = 'Fortaleza dos piglins'; depois = 'Castelo proibido'; opcional = $true; d = @(
            'O &eDungeons and Taverns&r tem um &edonjon&r dos piglins no Nether.'
            ''
            'Objetivo: achar o donjon dos piglins.'
        ); conquista = 'nova_structures:nether/find_donjon' }
        @{ t = 'Elytra'; depois = 'Cidade do End'; marco = $true; d = @(
            'Ache o &enavio&r de uma cidade do End: no fim dele, em uma moldura, fica a &eelytra&r. Vestida no peito, ela deixa você planar. Com foguetes, você voa.'
            ''
            'Objetivo: 1 elytra.'
        ); item = 'minecraft:elytra' }
        @{ t = 'Castelo do End'; depois = 'Dragão do Ender'; opcional = $true; d = @(
            'O &eDungeons and Taverns&r tem um &ecastelo&r nas ilhas de fora do End.'
            ''
            'Objetivo: achar um castelo do End.'
        ); conquista = 'nova_structures:end/find_end_castle' }
        @{ t = 'Navio gigante do End'; depois = 'Dragão do Ender'; opcional = $true; d = @(
            'O mod &eMoogs End Structures&r espalha estruturas pelas ilhas de fora do End. Ache um &enavio gigante&r.'
            ''
            'Objetivo: achar um navio gigante do End.'
        ); estrutura = 'mes:mega_ship' }
        @{ t = 'Esqueleto de dragão'; depois = 'Dragão do Ender'; opcional = $true; d = @(
            'O &eNullscape&r muda o End. Ache um &eesqueleto de dragão&r gigante nas ilhas.'
            ''
            'Objetivo: achar um esqueleto de dragão.'
        ); estrutura = 'nullscape:dragon_skeleton' }
        @{ t = 'Ilha do dragão nova'; depois = 'Fortaleza do End'; mod = @('yungs-better-end-island'); opcional = $true; sub = 'YUNG''s Better End Island'; d = @(
            'O mod &eYUNG''s Better End Island&r reformula a ilha do dragão. Olhe em volta quando chegar ao End.'
            ''
            'Clique em &aConcluir&r.'
        ) }
        @{ t = 'Castelo de pedra-negra'; depois = 'Fortaleza do Nether'; sub = 'Formations Nether'; mod = @('formations-nether'); d = @(
            'O mod &eFormations Nether&r traz construções pequenas e médias para o Nether, como castelos, templos e acampamentos.'
            ''
            'Objetivo: achar um &ecastelo de pedra-negra&r.'
        ); estrutura = 'formationsnether:blackstone_castle' }
        @{ t = 'Nether mais cheio'; depois = 'Fortaleza do Nether'; mod = @('mns-moogs-nether-structures', 'repurposed-structures-forge'); d = @(
            'Os mods de estruturas do Moogs e o Repurposed Structures colocam &econstruções&r novas no Nether.'
            ''
            'Explore e ache pelo menos uma construção que você nunca viu.'
            ''
            'Clique em &aConcluir&r quando achar.'
        ) }
    ) }
    @{ t = 'Caçador de chefes'; g = 'Aventura'; icone = 'minecraft:wither_skeleton_skull'; sub = 'Os monstros mais fortes do pack'; m = @(
        @{ t = 'Armado até os dentes'; marco = $true; sub = 'Antes da luta'; d = @(
            'Chefes batem forte. Antes de ir: &earmadura de diamante&r ou melhor, comida boa, poções e um &etotem&r se tiver.'
            ''
            'Os chefes do Aether, da Twilight e do Undergarden estão nos capítulos de &eDimensões&r.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Guardião ancião'; depois = 'Armado até os dentes'; forma = 'diamond'; d = @(
            'Mora no &emonumento do oceano&r, no fundo do mar. Ele deixa você com &efadiga de mineração&r (os braços ficam lentos): beba &eleite&r para tirar. Leve poção de respirar na água.'
            ''
            'Objetivo: matar um guardião ancião.'
        ); mata = 'minecraft:elder_guardian'; p = 'minecraft:sponge'; n = 4 }
        @{ t = 'Wither'; depois = 'Guardião ancião'; marco = $true; forma = 'diamond'; sub = 'Chefe do Nether'; d = @(
            'Monte um T de &eareia das almas&r (4 blocos) e ponha 3 &ecrânios de esqueleto wither&r em cima. Faça &elonge de casa&r: ele explode blocos. Aperte &eR&r no crânio para ver de onde vem.'
            ''
            'Objetivo: matar o Wither.'
        ); mata = 'minecraft:wither'; p = 'minecraft:diamond'; n = 8 }
        @{ t = 'Warden'; depois = 'Wither'; opcional = $true; forma = 'diamond'; d = @(
            'Mora nas &ecidades antigas&r, no fundo das cavernas. Ele é cego e acha você pelo barulho. Ande agachado (&eShift&r) e, se puder, fuja em vez de lutar.'
            ''
            'Objetivo: matar o Warden.'
        ); mata = 'minecraft:warden'; p = 'minecraft:diamond'; n = 8 }
        @{ t = 'Cavaleiro de ferro'; depois = 'Armado até os dentes'; marco = $true; forma = 'diamond'; sub = 'Mowzie''s Mobs'; d = @(
            'O &eFerrous Wroughtnaut&r guarda uma câmara de ferro (&ecâmara forjada&r) em um bioma do mundo normal. Desvie do machado e bata nele logo depois que ele errar o golpe.'
            ''
            'Objetivo: matar o Ferrous Wroughtnaut.'
        ); mata = 'mowziesmobs:ferrous_wroughtnaut' }
        @{ t = 'Frostmaw'; depois = 'Cavaleiro de ferro'; forma = 'diamond'; sub = 'Mowzie''s Mobs'; d = @(
            'Um gigante de gelo que &edorme&r em um local de gelo (&eFrostmaw&r) no mundo normal.'
            ''
            'Objetivo: matar o Frostmaw.'
        ); mata = 'mowziesmobs:frostmaw' }
        @{ t = 'Umvuthi'; depois = 'Frostmaw'; forma = 'diamond'; sub = 'Mowzie''s Mobs'; d = @(
            'O líder dos &eumvuthana&r, o povo da máscara de sol. Procure um &abosque dos umvuthana&r no mundo normal.'
            ''
            'Objetivo: matar o Umvuthi.'
        ); mata = 'mowziesmobs:umvuthi' }
        @{ t = 'Escultor'; depois = 'Umvuthi'; forma = 'diamond'; sub = 'Mowzie''s Mobs'; opcional = $true; d = @(
            'O &eEscultor&r espera em um &emosteiro&r do Mowzie''s Mobs, em uma montanha.'
            ''
            'Objetivo: matar o Escultor.'
        ); mata = 'mowziesmobs:sculptor' }
        @{ t = 'Capitã Cornélia'; depois = 'Armado até os dentes'; marco = $true; forma = 'diamond'; sub = 'Aquamirae'; d = @(
            'O fantasma da capitã mora em &enavios piratas&r do mod Aquamirae, no &aoceano congelado profundo&r.'
            ''
            'Objetivo: matar a Capitã Cornélia.'
        ); mata = 'aquamirae:captain_cornelia' }
        @{ t = 'Maw'; depois = 'Capitã Cornélia'; forma = 'diamond'; sub = 'Aquamirae'; opcional = $true; d = @(
            'Um monstro do Aquamirae. Leve armadura boa e prepare-se: ele luta no mar gelado.'
            ''
            'Objetivo: matar o Maw.'
        ); mata = 'aquamirae:maw' }
        @{ t = 'Chefes das estruturas'; depois = 'Armado até os dentes'; sub = 'Dungeons and Taverns'; d = @(
            'Várias estruturas do Dungeons and Taverns têm um &eminichefe&r. Vença cada um uma vez. O jogo conta sozinho.'
            ''
            'Objetivo: matar todos os minichefes.'
        ); conquista = 'nova_structures:adventure/kill_all_minibosses' }
    ) }
    @{ t = 'Volta ao mundo'; g = 'Aventura'; icone = 'minecraft:compass'; sub = 'Biomas novos do Terralith, Biomes O'' Plenty e mais'; m = @(
        @{ t = 'Mundo novo'; marco = $true; sub = 'Comece a explorar'; d = @(
            'O &eTerralith&r, o &eBiomes O'' Plenty&r e o &eTectonic&r mudaram o relevo e os biomas do mundo. Cada missão abaixo manda você visitar um bioma.'
            'Para achar um bioma, faça a &eNature''s Compass&r: 4 mudas, 4 troncos e 1 bússola na mesa de trabalho (aperte &eR&r para ver).'
            'Segure a bússola, clique com o botão direito, escolha o bioma na lista (&eSelect Biome&r) e aperte &eStart Search&r. Ela aponta o caminho.'
            ''
            'Quando terminar de ler, clique em &aConcluir&r.'
        ) }
        @{ t = 'Cerejeiras'; depois = 'Mundo novo'; d = @(
            'Vale das cerejeiras do Terralith (Sakura Valley). Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar o vale das cerejeiras.'
        ); bioma = 'terralith:sakura_valley' }
        @{ t = 'Cânion vermelho'; depois = 'Cerejeiras'; d = @(
            'O Bryce Canyon do Terralith. Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar o cânion vermelho.'
        ); bioma = 'terralith:bryce_canyon' }
        @{ t = 'Vulcão'; depois = 'Cânion vermelho'; d = @(
            'A cratera vulcânica do Terralith (Volcanic Crater). Tome cuidado com lava na beirada.'
            ''
            'Objetivo: visitar a cratera do vulcão.'
        ); bioma = 'terralith:volcanic_crater' }
        @{ t = 'Ilhas no céu'; depois = 'Vulcão'; marco = $true; sub = 'No alto'; d = @(
            'As Skylands (Summer) do Terralith ficam no alto. Procure pela bússola e leve blocos para fazer uma ponte.'
            ''
            'Objetivo: visitar as ilhas no céu.'
        ); bioma = 'terralith:skylands_summer' }
        @{ t = 'Penhascos brancos'; depois = 'Ilhas no céu'; opcional = $true; d = @(
            'White Cliffs do Terralith, na beira do mar. Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar os penhascos brancos.'
        ); bioma = 'terralith:white_cliffs' }
        @{ t = 'Oásis'; depois = 'Penhascos brancos'; opcional = $true; d = @(
            'O Desert Oasis do Terralith fica dentro do deserto. Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar o oásis.'
        ); bioma = 'terralith:desert_oasis' }
        @{ t = 'Floresta de sequoias'; depois = 'Mundo novo'; d = @(
            'O Redwood Forest do Biomes O'' Plenty. Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar a floresta de sequoias.'
        ); bioma = 'biomesoplenty:redwood_forest' }
        @{ t = 'Sequoia'; depois = 'Floresta de sequoias'; d = @(
            'Quebre troncos de sequoia com um machado. É madeira nova para construir: aperte &eR&r para ver o que dá para fazer com ela.'
            ''
            'Objetivo: 16 troncos de sequoia.'
        ); item = 'biomesoplenty:redwood_log'; q = 16 }
        @{ t = 'Bosque místico'; depois = 'Sequoia'; d = @(
            'O Mystic Grove do Biomes O'' Plenty. Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar o bosque místico.'
        ); bioma = 'biomesoplenty:mystic_grove' }
        @{ t = 'Campo de lavanda'; depois = 'Bosque místico'; opcional = $true; d = @(
            'O Lavender Field do Biomes O'' Plenty. Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar o campo de lavanda.'
        ); bioma = 'biomesoplenty:lavender_field' }
        @{ t = 'Fontes termais'; depois = 'Campo de lavanda'; opcional = $true; d = @(
            'Os Hot Springs do Biomes O'' Plenty. Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar as fontes termais.'
        ); bioma = 'biomesoplenty:hot_springs' }
        @{ t = 'Vale da origem'; depois = 'Fontes termais'; opcional = $true; d = @(
            'O Origin Valley do Biomes O'' Plenty. Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar o vale da origem.'
        ); bioma = 'biomesoplenty:origin_valley' }
        @{ t = 'Vulcão do Biomes'; depois = 'Vale da origem'; opcional = $true; d = @(
            'O Volcano do Biomes O'' Plenty. Procure pela bússola de biomas e tome cuidado com a lava.'
            ''
            'Objetivo: visitar o vulcão.'
        ); bioma = 'biomesoplenty:volcano' }
        @{ t = 'Quartzo rosa'; depois = 'Vulcão do Biomes'; opcional = $true; d = @(
            'O quartzo rosa vem de cachos de cristal (rose quartz cluster). Quebre um cacho com uma picareta para pegar os pedaços.'
            'Aperte &eR&r no pedaço para ver o que ele faz.'
            ''
            'Objetivo: 1 pedaço de quartzo rosa.'
        ); item = 'biomesoplenty:rose_quartz_chunk' }
        @{ t = 'Selva subterrânea'; depois = 'Mundo novo'; marco = $true; sub = 'Cavernas'; d = @(
            'A Underground Jungle do Terralith fica dentro de uma caverna. Procure pela bússola de biomas e leve tochas.'
            ''
            'Objetivo: visitar a selva subterrânea.'
        ); bioma = 'terralith:cave/underground_jungle' }
        @{ t = 'Cânion de cristal'; depois = 'Selva subterrânea'; marco = $true; sub = 'Galosphere'; d = @(
            'O &eGalosphere&r tem as Crystal Canyons, cavernas com cristais de &eallurite&r e &elumiere&r. Procure pela bússola de biomas e leve tochas.'
            ''
            'Objetivo: visitar o cânion de cristal.'
        ); bioma = 'galosphere:crystal_canyons' }
        @{ t = 'Cristal de allurite'; depois = 'Cânion de cristal'; opcional = $true; d = @(
            'Pegue um fragmento de &eallurite&r nos cristais do cânion. 4 fragmentos fazem um bloco de allurite (aperte &eR&r para ver os usos).'
            ''
            'Objetivo: 1 fragmento de allurite.'
        ); item = 'galosphere:allurite_shard' }
        @{ t = 'Cavernas de sal rosa'; depois = 'Cânion de cristal'; d = @(
            'As Pink Salt Caves do Galosphere. Procure pela bússola de biomas e leve tochas.'
            ''
            'Objetivo: visitar as cavernas de sal rosa.'
        ); bioma = 'galosphere:pink_salt_caves' }
        @{ t = 'Paládio'; depois = 'Cavernas de sal rosa'; d = @(
            'O &epaládio&r é o metal do Galosphere. Cave o minério de paládio e derreta o bruto em um alto-forno (blast furnace) para ter o lingote.'
            ''
            'Objetivo: 1 lingote de paládio.'
        ); item = 'galosphere:palladium_ingot' }
        @{ t = 'Capacete de sterling'; depois = 'Paládio'; d = @(
            'Receita: 3 lingotes de paládio e 2 couros na mesa de trabalho. O capacete evita o congelamento da neve em pó e aceita um estandarte.'
            ''
            'Objetivo: fazer o capacete de sterling.'
        ); item = 'galosphere:sterling_helmet' }
        @{ t = 'Sinalizador brilhante'; depois = 'Cânion de cristal'; opcional = $true; d = @(
            'Receita: 1 tinta brilhante, 1 lingote de cobre e 1 graveto em fila (rende 4). Jogue em uma caverna escura para iluminar.'
            ''
            'Objetivo: 1 sinalizador brilhante.'
        ); item = 'galosphere:glow_flare' }
        @{ t = 'Cavernas de gelo'; depois = 'Selva subterrânea'; sub = 'YUNG''s Cave Biomes'; d = @(
            'As Frosted Caves do YUNG''s Cave Biomes são cavernas geladas. Procure pela bússola de biomas e leve roupa quente: tochas ajudam.'
            ''
            'Objetivo: visitar as cavernas de gelo.'
        ); bioma = 'yungscavebiomes:frosted_caves' }
        @{ t = 'Lírio de gelo'; depois = 'Cavernas de gelo'; opcional = $true; d = @(
            'O lírio de gelo (Frost Lily) cresce nas cavernas geladas. Quebre para pegar.'
            ''
            'Objetivo: 1 lírio de gelo.'
        ); item = 'yungscavebiomes:frost_lily' }
        @{ t = 'Cavernas perdidas'; depois = 'Cavernas de gelo'; sub = 'YUNG''s Cave Biomes'; d = @(
            'As Lost Caves do YUNG''s Cave Biomes são um deserto embaixo da terra. Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar as cavernas perdidas.'
        ); bioma = 'yungscavebiomes:lost_caves' }
        @{ t = 'Arenito antigo'; depois = 'Cavernas perdidas'; d = @(
            'O arenito antigo das cavernas perdidas serve para construir e tem várias versões (cortado, liso, em escada).'
            ''
            'Objetivo: 16 blocos de arenito antigo.'
        ); item = 'yungscavebiomes:ancient_sandstone'; q = 16 }
        @{ t = 'Pêssego espinhoso'; depois = 'Arenito antigo'; opcional = $true; d = @(
            'O pêssego espinhoso (Prickly Peach) vem do cacto de pêssego espinhoso (Prickly Peach Cactus) das cavernas perdidas.'
            ''
            'Objetivo: 1 pêssego espinhoso.'
        ); item = 'yungscavebiomes:prickly_peach' }
        @{ t = 'Floresta invertida'; depois = 'Mundo novo'; marco = $true; sub = 'Nether'; d = @(
            'No Nether, o &eIncendium&r tem a Inverted Forest. Procure pela bússola de biomas e leve blocos para andar com segurança.'
            ''
            'Objetivo: visitar a floresta invertida.'
        ); bioma = 'incendium:inverted_forest' }
        @{ t = 'Vale do choro'; depois = 'Floresta invertida'; opcional = $true; d = @(
            'O Weeping Valley, outro bioma do Nether do Incendium. Procure pela bússola de biomas.'
            ''
            'Objetivo: visitar o vale do choro.'
        ); bioma = 'incendium:weeping_valley' }
        @{ t = 'Calendário'; depois = 'Mundo novo'; sub = 'Serene Seasons'; d = @(
            'O mundo tem &eestações do ano&r. O calendário mostra a estação e o dia dentro dela. Receita: 1 relógio cercado por 8 papéis.'
            'As plantas só crescem bem nas estações certas. Leia as dicas do item ao passar o mouse.'
            ''
            'Objetivo: fazer um calendário.'
        ); item = 'sereneseasons:calendar' }
    ) }
    @{ t = 'Colecionador'; g = 'Aventura'; icone = 'minecraft:diamond'; sub = 'Os itens mais raros do jogo'; m = @(
        @{ t = 'Montinho de diamante'; marco = $true; sub = 'Comece a juntar'; d = @(
            'Junte &e64 diamantes&r. Eles aparecem em baixo da terra, perto da lava. Segure a tecla &eao lado do 1&r enquanto quebra um bloco para minerar o veio inteiro (FTB Ultimine).'
            ''
            'Objetivo: 64 diamantes.'
        ); item = 'minecraft:diamond'; q = 64; p = 'minecraft:diamond_block'; n = 1 }
        @{ t = 'Netherite'; depois = 'Montinho de diamante'; marco = $true; sub = 'O metal mais forte'; d = @(
            'Os &erestos antigos&r ficam no fundo do Nether (cave na altura de lava). Derreta na fornalha para ter &esucata de netherite&r. Na mesa de trabalho, junte 4 sucatas com 4 lingotes de ouro e vire &elingote de netherite&r.'
            ''
            'Aperte &eR&r no lingote para ver a receita.'
            ''
            'Objetivo: 1 lingote de netherite.'
        ); item = 'minecraft:netherite_ingot' }
        @{ t = 'Totem'; depois = 'Montinho de diamante'; d = @(
            'O &etotem da imortalidade&r salva da morte uma vez, se estiver na mão. Vem dos &eevocadores&r, que moram nas mansões dos exploradores e em invasões.'
            ''
            'Objetivo: 1 totem da imortalidade.'
        ); item = 'minecraft:totem_of_undying' }
        @{ t = 'Tridente'; depois = 'Totem'; opcional = $true; d = @(
            'Os &eafogados&r que seguram um tridente às vezes o deixam cair. Ache-os em rios e no mar, à noite.'
            ''
            'Objetivo: 1 tridente.'
        ); item = 'minecraft:trident' }
        @{ t = 'Cabeça de dragão'; depois = 'Tridente'; opcional = $true; d = @(
            'Fica na frente (proa) dos navios das cidades do End. Quebre com a picareta ou com o que tiver.'
            ''
            'Objetivo: 1 cabeça de dragão.'
        ); item = 'minecraft:dragon_head' }
        @{ t = 'Estrela do Nether'; depois = 'Montinho de diamante'; d = @(
            'O prêmio do &eWither&r: ele solta uma ao morrer. Veja o capítulo &aCaçador de chefes&r.'
            ''
            'Objetivo: 1 estrela do Nether.'
        ); item = 'minecraft:nether_star' }
        @{ t = 'Sinalizador'; depois = 'Estrela do Nether'; marco = $true; sub = 'Efeitos para todos'; d = @(
            'O &esinalizador&r é feito com uma estrela do Nether, vidro e obsidiana (aperte &eR&r no item). Em cima de uma pirâmide de blocos de ferro, ouro, esmeralda ou diamante, ele dá efeitos bons para quem está perto.'
            ''
            'Objetivo: 1 sinalizador.'
        ); item = 'minecraft:beacon' }
        @{ t = 'Catálogo de itens'; mod = @('completionists-index'); depois = 'Montinho de diamante'; sub = 'Completionist''s Index'; d = @(
            'O &ecatálogo&r mostra todos os itens do jogo e dos mods, separados por mod, com uma barra de quanto você já pegou.'
            ''
            'Abra pelo &ebotão no inventário&r ou no &emenu de pausa&r. Tem busca.'
            ''
            'Quando abrir o catálogo, clique em &aConcluir&r.'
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
