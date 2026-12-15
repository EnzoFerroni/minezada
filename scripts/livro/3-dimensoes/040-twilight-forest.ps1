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
        'Faça uma poça de &eágua&r em um buraco no chão, com &eterra&r em volta, e coloque &eflores&r, grama ou outras plantas ao redor. Depois jogue um &ediamante&r na água (tecla &eQ&r).'
        ''
        'Se o portal não abrir, confira se a água está cercada de terra e se há plantas em volta.'
        ''
        'Objetivo: entrar na Twilight Forest.'
    ); dim = 'twilightforest:twilight_forest' }
    @{ t = 'Livro da cozinha do crepúsculo'; depois = 'Entrar no crepúsculo'; opcional = $true; sub = 'Tutorial do Twilight Delight'; d = @(
        'O livro do &eTwilight Delight&r ensina as comidas feitas com o que você acha na Twilight Forest.'
        ''
        'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
    ); p = 'patchouli:guide_book'; livro = 'twilightdelight:twilight_guide' }
    @{ t = 'Colinas ocas'; depois = 'Entrar no crepúsculo'; d = @(
        'As &eColinas Ocas&r (pequena, média e grande) são montes de terra com uma entrada, escondidos na floresta. Comece pela &eColina Oca Pequena&r.'
        ''
        'Entre e explore por dentro: há baús e monstros.'
        ''
        'Objetivo: entrar em uma Colina Oca Pequena.'
    ); estrutura = 'twilightforest:small_hollow_hill' }
    @{ t = 'Ironwood'; depois = 'Entrar no crepúsculo'; d = @(
        '{image:twilightforest:textures/item/ironwood_ingot.png width:32 height:32 align:center}'
        'O &eLingote de Madeira de Ferro&r (ironwood) é o primeiro metal da floresta. Você faz ele na fornalha com &eMadeira de Ferro Bruta&r, que aparece em baús de poços da floresta.'
        ''
        'Aperte &eR&r no lingote para ver a receita completa.'
        ''
        'Objetivo: 4 Lingotes de Madeira de Ferro.'
    ); item = 'twilightforest:ironwood_ingot'; q = 4 }
    @{ t = 'Equipamento de viajante'; depois = 'Entrar no crepúsculo'; opcional = $true; d = @(
        'O &eequipamento do viajante&r é feito com &eCouro Curtido&r. Você faz o couro deixando &eCouro Tratado&r secar em um &eVaral de Secagem&r.'
        ''
        'Aperte &eR&r nas &eBotas do Viajante&r para ver a receita.'
        ''
        'Objetivo: fazer uma peça do equipamento do viajante.'
    ); conquista = 'twilightforest:craft_travellers_gear' }
    @{ t = 'Corvo'; depois = 'Entrar no crepúsculo'; d = @(
        'O &eCorvo&r é um pássaro da floresta. Ele solta &ePenas de Corvo&r, usadas no Foco de Mapa Mágico.'
        ''
        'Objetivo: olhar um corvo.'
    ); olhaBicho = 'twilightforest:raven' }
    @{ t = 'Pena de corvo'; depois = 'Corvo'; d = @(
        'Derrote um corvo para pegar uma &ePena de Corvo&r.'
        ''
        'Objetivo: 1 Pena de Corvo.'
    ); item = 'twilightforest:raven_feather' }
    @{ t = 'Torchberries'; depois = 'Pena de corvo'; d = @(
        'As &eBagalumes&r (torchberries) são frutos que crescem em uma planta da floresta. Colha da planta.'
        ''
        'Objetivo: 1 Bagalumes.'
    ); item = 'twilightforest:torchberries' }
    @{ t = 'Foco do mapa'; depois = 'Torchberries'; d = @(
        '{image:twilightforest:textures/item/magic_map_focus.png width:32 height:32 align:center}'
        'O &eFoco de Mapa Mágico&r leva 1 &ePena de Corvo&r, 1 &eBagalumes&r e 1 &epó de glowstone&r. É só juntar os três na bancada de trabalho.'
        ''
        'Objetivo: fazer o Foco de Mapa Mágico.'
    ); conquista = 'twilightforest:magic_map_focus' }
    @{ t = 'Mapa mágico'; depois = 'Foco do mapa'; marco = $true; sub = 'Ache os chefes'; d = @(
        'O &eMapa Mágico&r mostra a região da floresta no mapa. Faça com o foco no meio e 8 papéis em volta (aperte &eR&r no mapa para ver).'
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
        'A &eNaga&r é uma cobra gigante e mora no pátio. Leve armadura boa e comida.'
        ''
        'Ela solta &eEscamas de Naga&r, que deixam você passar pela barreira mágica da torre do Lich.'
        ''
        'Objetivo: derrotar a Naga.'
    ); mata = 'twilightforest:naga' }
    @{ t = 'Armadura de naga'; depois = 'Naga'; opcional = $true; d = @(
        'Com as escamas você faz a &eTúnica de Escamas de Naga&r e as &eCalças de Escamas de Naga&r.'
        ''
        'Aperte &eR&r em cada peça para ver a receita.'
        ''
        'Objetivo: fazer a túnica e as calças de Escamas de Naga.'
    ); conquista = 'twilightforest:naga_armors' }
    @{ t = 'Luvas de naga'; depois = 'Armadura de naga'; opcional = $true; sub = 'Umbral Skies'; d = @(
        'O mod &eUmbral Skies&r liga a Twilight Forest ao Aether: ele cria &eluvas&r para cada armadura da floresta. Elas vão no espaço de luvas do Aether.'
        ''
        'As &eLuvas de Escama de Naga&r levam 2 &eEscamas de Naga&r. Aperte &eR&r nelas para ver o desenho.'
        ''
        'Objetivo: fazer as Luvas de Escama de Naga.'
    ); item = 'umbral_skies:naga_gloves' }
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
        'Ele solta &ecetros&r. Segundo o jogo, eles ajudam contra os mosquitos venenosos do Pântano, a escuridão da Floresta Escura e o frio da Floresta Nevada.'
        ''
        'Objetivo: derrotar o Lich.'
    ); mata = 'twilightforest:lich' }
    @{ t = 'Quatro cetros'; depois = 'Lich'; opcional = $true; d = @(
        'Junte os &equatro cetros&r: o Cetro do Crepúsculo, o Cetro Vampírico, o Cetro Zumbi e o Cetro da Fortificação.'
        ''
        'Eles saem do Lich. Aperte &eU&r em cada cetro para ver o que ele faz.'
        ''
        'Objetivo: ter os quatro cetros.'
    ); conquista = 'twilightforest:lich_scepters' }
    @{ t = 'Labirinto do minotauro'; depois = 'Lich'; sub = 'No pântano'; d = @(
        'O &eLabirinto&r fica no &ePântano&r e é feito de pedra de labirinto. Leve tochas para não se perder.'
        ''
        'Objetivo: entrar no Labirinto.'
    ); estrutura = 'twilightforest:labyrinth' }
    @{ t = 'Minoshroom'; depois = 'Labirinto do minotauro'; marco = $true; forma = 'diamond'; sub = 'Chefe 3'; d = @(
        'No fundo do labirinto vive o &eMinogumelo&r (Minoshroom), um minotauro de cogumelo.'
        ''
        'Ele solta o &eEstrogonofe de Minotauro&r e o &eMachado de Minotauro de Diamante&r.'
        ''
        'Objetivo: derrotar o Minogumelo.'
    ); mata = 'twilightforest:minoshroom' }
    @{ t = 'Mesa de desmontar'; depois = 'Minoshroom'; opcional = $true; d = @(
        'A &eBancada de Trabalho de Desfabricação&r (Uncrafting Table) desfaz itens fabricados e devolve os materiais.'
        ''
        'A receita pede um &eFoco de Mapa de Labirinto&r, que aparece em baús do Labirinto e da Fortaleza do Cavaleiro e com os minotauros.'
        ''
        'Objetivo: fazer a Bancada de Trabalho de Desfabricação.'
    ); item = 'twilightforest:uncrafting_table' }
    @{ t = 'Estrogonofe de Meef'; depois = 'Minoshroom'; forma = 'heart'; d = @(
        'O &eEstrogonofe de Minotauro&r (Meef Stroganoff) é solto pelo Minogumelo.'
        ''
        'Comer ele prepara o corpo para o calor do &ePântano de Fogo&r. A conquista se chama &aO Poderoso Estrogonofe&r.'
        ''
        'Objetivo: ter um Estrogonofe de Minotauro.'
    ); item = 'twilightforest:meef_stroganoff' }
    @{ t = 'Covil da Hidra'; depois = 'Estrogonofe de Meef'; sub = 'Pântano de fogo'; d = @(
        'O &eCovil da Hidra&r fica no &ePântano de Fogo&r, que queima. Coma o estrogonofe antes de entrar.'
        ''
        'Objetivo: chegar ao Covil da Hidra.'
    ); estrutura = 'twilightforest:hydra_lair' }
    @{ t = 'Hidra'; depois = 'Covil da Hidra'; marco = $true; forma = 'diamond'; sub = 'Chefe 4'; d = @(
        'A &eHidra&r é um chefe grande com várias cabeças.'
        ''
        '&cPerigo:&r o Pântano de Fogo queima. Leve comida.'
        ''
        'Ela solta &eSangue Ardente&r e &eCostela de Hidra&r.'
        ''
        'Objetivo: derrotar a Hidra.'
    ); mata = 'twilightforest:hydra' }
    @{ t = 'Ferramentas de fogo'; depois = 'Hidra'; opcional = $true; d = @(
        'Com &eSangue Ardente&r e ferro você faz o &eLingote Ardente&r (aperte &eR&r para ver). Ele vira ferramentas e armadura ardentes.'
        ''
        'A conquista &aGalões de Sangue e Lágrimas&r pede a armadura completa e também a picareta ou a espada ardente.'
        ''
        'Objetivo: fazer o conjunto ardente.'
    ); conquista = 'twilightforest:fiery_set' }
) }
