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
