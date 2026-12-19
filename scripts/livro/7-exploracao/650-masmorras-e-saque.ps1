@{ t = 'Masmorras e saque'; g = 'Exploração'; era = 2; icone = 'minecraft:chest'; sub = 'Estruturas, tesouros individuais e artefatos'; m = @(
    @{ t = 'Baú só seu'; id = 'Masmorras e tesouros > Baú só seu'; marco = $true; conquista = 'lootr:1chest'; depois = ''; sub = 'Tesouro para cada jogador'; d = @(
        'Os baús e barris de masmorras, templos e minas são &eBaús de Saque&r e &eBarris de Saque&r do mod &eLootr&r. Cada jogador recebe o &apróprio tesouro&r, então ninguém pega a sua parte.'
        ''
        '&cNão quebre&r o baú ou barril: clique com o botão direito e pegue o que aparecer.'
        ''
        'Objetivo: abrir um baú de saque.'
    ) }
    @{ t = 'Taverna'; id = 'Masmorras e tesouros > Taverna'; conquista = 'nova_structures:adventure/find_tavern'; depois = 'Baú só seu'; d = @(
        'O &eDungeons and Taverns&r espalha &etavernas&r pelo mundo inteiro, com construções de vários tipos de madeira.'
        ''
        'Ao encontrar uma pelo caminho, entre, converse e veja o que há lá dentro.'
        ''
        'Objetivo: achar uma taverna.'
    ) }
    @{ t = 'Masmorra'; id = 'Masmorras e tesouros > Masmorra'; marco = $true; conquista = 'betterdungeons:small_dungeon'; depois = 'Baú só seu'; sub = 'YUNG''s Better Dungeons'; d = @(
        'As pequenas salas de monstro ficaram maiores e mudam conforme o monstro: zumbi, esqueleto ou aranha. Você pode achar uma andando por cavernas e minas.'
        ''
        'Cuidado com o &egerador de monstros&r no centro: quebre com uma picareta ou ilumine tudo com tochas antes de abrir os baús.'
        ''
        'Objetivo: achar uma sala de monstros reformada.'
    ) }
    @{ t = 'Mina abandonada'; id = 'Masmorras e tesouros > Mina abandonada'; estrutura = 'bettermineshafts:mineshaft_oak'; depois = 'Masmorra'; d = @(
        'As minas abandonadas mudam conforme o bioma: de gelo, deserto, selva, cogumelo, mesa e outros. Para entrar, ache a boca na superfície ou cave até cruzar com uma.'
        ''
        'Leve tochas e uma picareta para iluminar o caminho e não se perder no escuro.'
        ''
        'Objetivo: achar uma mina abandonada.'
    ) }
    @{ t = 'Artefato'; id = 'Masmorras e tesouros > Artefato'; marco = $true; item = 'artifacts:cloud_in_a_bottle'; depois = 'Baú só seu'; sub = 'Artifacts'; d = @(
        'Os &eArtifacts&r são itens mágicos achados em acampamentos e baús, como a &eNuvem na Garrafa&r que dá pulo duplo, o &eTênis de Corrida&r e o &ePingente de Chamas&r.'
        ''
        'Coloque o artefato no &eespaço de acessório&r certo do inventário para usar. Aperte &eR&r no item no JEI para ver a receita, se tiver.'
        ''
        'Objetivo: 1 Nuvem na Garrafa.'
    ) }
    @{ t = 'Tênis de corrida'; id = 'Masmorras e tesouros > Tênis de corrida'; opcional = $true; item = 'artifacts:running_shoes'; depois = 'Artefato'; d = @(
        'O &eTênis de Corrida&r é um artefato mágico que aumenta a sua velocidade enquanto você corre pelo mundo.'
        ''
        'Para ativar o efeito, equipe o item no espaço de acessório dos pés.'
        ''
        'Objetivo: 1 Tênis de Corrida.'
    ) }
    @{ t = 'Pingente de fogo'; id = 'Masmorras e tesouros > Pingente de fogo'; opcional = $true; item = 'artifacts:flame_pendant'; depois = 'Tênis de corrida'; d = @(
        'O &ePingente de Chamas&r é um artefato mágico que tem chance de incendiar os inimigos que atacarem você.'
        ''
        'Para funcionar, basta equipar o pingente em um espaço de acessório do inventário.'
        ''
        'Objetivo: 1 Pingente de Chamas.'
    ) }
    @{ t = 'Baú que morde'; id = 'Masmorras e tesouros > Baú que morde'; opcional = $true; conquista = 'artifacts:chest_slayer'; depois = 'Artefato'; d = @(
        'Às vezes o baú de um acampamento é um &emímico&r disfarçado, e ele &cataca você&r assim que você tenta abrir.'
        ''
        'Derrote um mímico em combate para liberar a conquista &aMatador de baús&r.'
        ''
        'Objetivo: matar um mímico.'
    ) }
    @{ t = 'Catacumbas'; id = 'Masmorras e tesouros > Catacumbas'; conquista = 'betterdungeons:zombie_dungeon'; depois = 'Masmorra'; d = @(
        'As &eCatacumbas&r são a masmorra grande dos zumbis, muito maior que as salas pequenas de monstros.'
        ''
        'Prepare tochas para iluminar os corredores e leve uma boa espada antes de entrar.'
        ''
        'Objetivo: entrar em uma catacumba.'
    ) }
    @{ t = 'Fortaleza dos mortos'; id = 'Masmorras e tesouros > Fortaleza dos mortos'; conquista = 'betterdungeons:skeleton_dungeon'; depois = 'Masmorra'; d = @(
        'A &eFortaleza dos Mortos&r é a masmorra grande dos esqueletos.'
        ''
        'Leve um &eescudo&r para se proteger e tenha &ccuidado com as flechas&r ao explorar o lugar.'
        ''
        'Objetivo: entrar em uma fortaleza dos mortos.'
    ) }
    @{ t = 'Caverna de aranhas'; id = 'Masmorras e tesouros > Caverna de aranhas'; conquista = 'betterdungeons:spider_dungeon'; depois = 'Masmorra'; d = @(
        'A &eCaverna de Aranhas&r é a masmorra grande das aranhas e fica cheia de teias pelo caminho.'
        ''
        'Leve uma &eespada&r para cortar as teias mais rápido e abrir passagem com segurança.'
        ''
        'Objetivo: achar uma caverna de aranhas.'
    ) }
    @{ t = 'Todas as masmorras'; id = 'Masmorras e tesouros > Todas as masmorras'; opcional = $true; conquista = 'betterdungeons:all_dungeons'; depois = 'Caverna de aranhas'; d = @(
        'Explore todos os tipos de masmorra do &eYUNG''s Better Dungeons&r espalhados pelo mundo: pequenas salas, catacumbas, fortalezas e cavernas.'
        ''
        'Essa jornada pode demorar bastante, então faça tudo com calma e no seu próprio ritmo.'
        ''
        'Objetivo: visitar todos os tipos de masmorra.'
    ) }
    @{ t = 'Cabana da bruxa'; id = 'Masmorras e tesouros > Cabana da bruxa'; estrutura = 'betterwitchhuts:witch_hut'; depois = 'Mina abandonada'; d = @(
        'As cabanas de bruxa ficam escondidas em biomas de pântano.'
        ''
        'Ande pelo pântano com atenção e tome &ccuidado com a bruxa&r, porque ela ataca jogando poções.'
        ''
        'Objetivo: achar uma cabana de bruxa.'
    ) }
    @{ t = 'Templo da selva'; id = 'Masmorras e tesouros > Templo da selva'; estrutura = 'betterjungletemples:jungle_temple'; depois = 'Cabana da bruxa'; d = @(
        'O &eYUNG''s Better Jungle Temples&r refez completamente o templo da selva, que aparece dentro de biomas de selva.'
        ''
        'Leve tochas, &cande devagar&r pelos corredores e abra todos os baús que encontrar pelo caminho.'
        ''
        'Objetivo: achar um templo da selva.'
    ) }
    @{ t = 'Templo do deserto'; id = 'Masmorras e tesouros > Templo do deserto'; marco = $true; conquista = 'betterdeserttemples:temple_clear'; depois = 'Templo da selva'; sub = 'YUNG''s Better Desert Temples'; d = @(
        'O templo do deserto foi reformado pelo &eYUNG''s Better Desert Temples&r e fica no meio do deserto. Leve tochas, comida e muitas flechas antes de entrar.'
        ''
        'No fim do templo mora o &aFaraó&r, o chefe que guarda o lugar. Matar o Faraó liberta o templo da maldição, mas &colhe onde pisa&r.'
        ''
        'Objetivo: matar o Faraó do templo.'
    ) }
) }
