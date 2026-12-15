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
    ); p = 'minecraft:flint'; n = 2 }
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
    ); p = 'minecraft:golden_carrot'; n = 4 }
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
        'Aperte &eR&r no &eSensor de estações&r para ver a receita.'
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
    ); item = 'farmersdelight:stove' }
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
        'A &eFrigideira&r frita uma comida por vez. Aperte &eR&r no item para ver a receita.'
        ''
        'Ela precisa de calor embaixo, como o &eFogão&r. Coloque ela em cima e clique com o botão direito segurando a comida.'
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
        'Ache &eArroz&r selvagem em poças de pântanos e selvas, ou em baús.'
        ''
        'O &eArroz&r se planta na terra &edebaixo de água rasa&r: ponha a semente no fundo de um espaço com 1 bloco de água.'
        ''
        'Colha quando estiver crescido e ganhe também palha com a faca.'
        ''
        'Objetivo: 4 Arroz.'
    ); item = 'farmersdelight:rice'; q = 4; p = 'farmersdelight:rope'; n = 8 }
    @{ t = 'Tomate na corda'; depois = 'Arroz e tomate'; d = @(
        'Ache tomates selvagens em savanas e desertos, ou em baús, e transforme em sementes na mesa de trabalho.'
        ''
        'O &eTomate&r cresce em &eCorda&r: aperte &eR&r na corda para ver a receita e pendure em cima do pé.'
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
