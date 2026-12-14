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
