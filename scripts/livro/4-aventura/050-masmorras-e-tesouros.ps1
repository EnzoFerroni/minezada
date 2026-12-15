@{ t = 'Masmorras e tesouros'; g = 'Aventura'; icone = 'artifacts:cloud_in_a_bottle'; sub = 'Masmorras, templos e minas reformulados'; m = @(
    @{ t = 'Baú só seu'; marco = $true; sub = 'Tesouro para cada jogador'; d = @(
        'Os baús de masmorras, templos e minas são &eBaús de Saque&r, do mod &eLootr&r. Cada jogador ganha o &apróprio tesouro&r em cada baú, então ninguém leva a sua parte.'
        ''
        'Não quebre o baú: clique com o botão direito e pegue o que aparecer.'
        ''
        'Objetivo: abrir um baú de saque.'
    ); conquista = 'lootr:1chest' }
    @{ t = 'Barril do tesouro'; depois = 'Baú só seu'; d = @(
        'O Lootr também vale para &eBarris de Saque&r. Procure barris em estruturas e abra um com o botão direito.'
        ''
        'Objetivo: abrir um barril de saque.'
    ); conquista = 'lootr:1barrel' }
    @{ t = 'Caçador de baús'; depois = 'Barril do tesouro'; opcional = $true; d = @(
        'Abra &e25 contêineres do Lootr&r (baús, barris e outros). Vá explorando: o livro conta sozinho.'
        ''
        'Objetivo: abrir 25 contêineres do Lootr.'
    ); conquista = 'lootr:25loot' }
    @{ t = 'Masmorra'; depois = 'Baú só seu'; marco = $true; sub = 'YUNG''s Better Dungeons'; d = @(
        'As salas de monstro pequenas ficaram maiores e mudam conforme o bicho: zumbi, esqueleto ou aranha. Ache uma andando por cavernas e minas.'
        ''
        'Cuidado com o &egerador de monstros&r no meio: quebre com a picareta ou ilumine tudo com tochas. Depois abra os baús.'
        ''
        'Objetivo: achar uma sala de monstros reformada.'
    ); conquista = 'betterdungeons:small_dungeon' }
    @{ t = 'Catacumbas'; depois = 'Masmorra'; d = @(
        'As &eCatacumbas&r são a masmorra grande dos zumbis. Leve tochas e uma boa espada.'
        ''
        'Objetivo: entrar em uma catacumba.'
    ); conquista = 'betterdungeons:zombie_dungeon' }
    @{ t = 'Fortaleza dos mortos'; depois = 'Masmorra'; d = @(
        'A &eFortaleza dos Mortos&r é a masmorra grande dos esqueletos. Cuidado com as flechas: use escudo.'
        ''
        'Objetivo: entrar em uma fortaleza dos mortos.'
    ); conquista = 'betterdungeons:skeleton_dungeon' }
    @{ t = 'Caverna de aranhas'; depois = 'Masmorra'; d = @(
        'A &eCaverna de Aranhas&r é a masmorra grande das aranhas, cheia de teias. Leve uma espada para cortar as teias mais rápido.'
        ''
        'Objetivo: achar uma caverna de aranhas.'
    ); conquista = 'betterdungeons:spider_dungeon' }
    @{ t = 'Todas as masmorras'; depois = @('Catacumbas', 'Fortaleza dos mortos', 'Caverna de aranhas'); opcional = $true; d = @(
        'Explore todos os tipos de masmorra do YUNG''s Better Dungeons. Pode demorar: faça no seu ritmo.'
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
    @{ t = 'Tumba antiga'; depois = 'Mina abandonada'; d = @(
        'O templo do deserto foi reformado pelo &eYUNG''s Better Desert Temples&r e fica no meio do deserto. Leve tochas, comida e muitas flechas.'
        ''
        'Objetivo: entrar em um templo do deserto.'
    ); conquista = 'betterdeserttemples:temple_entry' }
    @{ t = 'Templo do deserto'; depois = 'Tumba antiga'; d = @(
        'No fim do templo mora o &aFaraó&r, o chefe do lugar. Matar o Faraó liberta o templo da maldição.'
        ''
        '&cOlhe onde pisa.&r'
        ''
        'Objetivo: matar o Faraó do templo.'
    ); conquista = 'betterdeserttemples:temple_clear' }
    @{ t = 'Templo da selva'; depois = 'Templo do deserto'; d = @(
        'O &eYUNG''s Better Jungle Temples&r refez o templo da selva. Ele fica nas selvas.'
        ''
        'Leve tochas, ande devagar e abra todos os baús que achar.'
        ''
        'Objetivo: achar um templo da selva.'
    ); estrutura = 'betterjungletemples:jungle_temple' }
    @{ t = 'Cabana da bruxa'; depois = 'Templo da selva'; d = @(
        'As cabanas de bruxa ficam em pântanos. Ande pelo pântano com cuidado: a bruxa joga poções.'
        ''
        'Objetivo: achar uma cabana de bruxa.'
    ); estrutura = 'betterwitchhuts:witch_hut' }
    @{ t = 'Taverna'; depois = 'Masmorra'; d = @(
        'O &eDungeons and Taverns&r espalha &etavernas&r pelo mundo, de vários tipos de madeira. Entre, converse e veja o que tem lá dentro.'
        ''
        'Objetivo: achar uma taverna.'
    ); conquista = 'nova_structures:adventure/find_tavern' }
    @{ t = 'Artefato'; depois = 'Baú só seu'; marco = $true; sub = 'Artifacts'; d = @(
        'Os &eArtifacts&r são itens mágicos achados em acampamentos e em baús: &eNuvem na Garrafa&r (pulo duplo), &eTênis de Corrida&r, &ePingente de Chamas&r e muito mais.'
        ''
        'Para usar, coloque o artefato no &eespaço de acessório&r certo do inventário. Aperte &eR&r no item no JEI para ver a receita, se tiver.'
        ''
        'Objetivo: 1 Nuvem na Garrafa.'
    ); item = 'artifacts:cloud_in_a_bottle' }
    @{ t = 'Tênis de corrida'; depois = 'Artefato'; opcional = $true; d = @(
        'O &eTênis de Corrida&r aumenta a sua velocidade ao correr.'
        ''
        'Ele vai no espaço de acessório dos pés.'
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
        'Às vezes o baú de um acampamento é um &emímico&r. Ele ataca quando você abre. Mate um para ganhar a conquista &aMatador de baús&r.'
        ''
        'Objetivo: matar um mímico.'
    ); conquista = 'artifacts:chest_slayer' }
) }
