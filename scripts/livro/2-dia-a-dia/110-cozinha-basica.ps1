@{ t = 'Cozinha básica'; g = 'Dia a dia'; era = 1; icone = 'farmersdelight:cooking_pot'; sub = 'Da primeira faca à cozinha montada'; m = @(
    @{ t = 'Variedade dá vida'; id = 'Cozinha e fazenda 1: o básico > Variedade dá vida'; marco = $true; mod = @('cf:277616'); depois = ''; sub = 'Spice of Life'; d = @(
        'Cada comida &enova&r que você prova pela primeira vez conta para ganhar &acorações extras&r (&eSpice of Life&r).'
        ''
        'Repetir comida não conta, e uma mensagem avisa quando você ganha vida. Passe o mouse na comida para conferir ou segure para ver a fome (&eAppleSkin&r).'
        ''
        'Duas receitas com os mesmos ingredientes? Um botão escolhe qual fazer (&ePolymorph&r).'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:flint'; n = 2 }
    @{ t = 'Diário de comidas'; id = 'Cozinha e fazenda 1: o básico > Diário de comidas'; item = 'solcarrot:food_book'; depois = 'Variedade dá vida'; sub = 'Spice of Life'; d = @(
        'O &eFood Book&r mostra quantas comidas diferentes você já provou e quantas faltam para ganhar o próximo coração extra.'
        ''
        'Para fazer, junte 1 livro e 1 cenoura na mesa de trabalho.'
        ''
        'Objetivo: fazer 1 Food Book.'
    ) }
    @{ t = 'Faca de sílex'; id = 'Cozinha e fazenda 1: o básico > Faca'; item = 'farmersdelight:flint_knife'; depois = 'Variedade dá vida'; sub = 'Farmer''s Delight'; d = @(
        'O &eFarmer''s Delight&r começa com a &eFaca de sílex&r: na mesa de trabalho, coloque 1 sílex em cima de 1 graveto.'
        ''
        'Quebre &egrama alta&r, trigo maduro ou arroz maduro com a faca para ter chance de ganhar &aPalha&r. Aperte &eR&r para ver no JEI.'
        ''
        'Objetivo: fazer 1 Faca de sílex.'
    ); p = 'farmersdelight:straw'; n = 8 }
    @{ t = 'Tábua de corte'; id = 'Cozinha e fazenda 1: o básico > Tábua de corte'; item = 'farmersdelight:cutting_board'; depois = 'Faca de sílex'; d = @(
        'Faça a &eTábua de corte&r com 2 gravetos na coluna da esquerda e 4 tábuas ao lado, 2 por fileira.'
        ''
        'Coloque no chão, ponha um ingrediente e use a &efaca&r para fatiar carne, peixe e verdura. Com um &emachado&r, troncos viram tábuas e casca de árvore.'
        ''
        'Objetivo: fazer 1 Tábua de corte.'
    ); p = 'farmersdelight:iron_knife' }
    @{ t = 'Fogão e frigideira'; id = 'Cozinha e fazenda 1: o básico > Fogão'; item = 'farmersdelight:stove'; depois = 'Variedade dá vida'; d = @(
        'O &eFogão&r assa comidas sem gastar carvão em cada uma. Receita: 3 barras de ferro em cima, tijolos em volta e 1 fogueira embaixo, no meio.'
        ''
        'Em cima dele você também usa a &ePanela&r e a &eFrigideira&r, que frita uma comida por vez com o botão direito. Aperte &eR&r para ver receitas.'
        ''
        'Objetivo: fazer 1 Fogão.'
    ) }
    @{ t = 'Panela e banquetes'; id = 'Cozinha e fazenda 1: o básico > Cozinha'; marco = $true; item = 'farmersdelight:cooking_pot'; depois = 'Fogão e frigideira'; sub = 'A panela'; d = @(
        'A &ePanela&r cozinha vários ingredientes sobre calor, como o &eFogão&r, magma ou caldeirão de lava. Aperte &eR&r para ver a receita.'
        ''
        'Coloque ingredientes e uma tigela ou garrafa se a receita pedir. Pratos grandes, como o &eFrango recheado&r, viram bloco na mesa e servem porções em uma &etigela&r vazia.'
        ''
        'Objetivo: fazer 1 Panela.'
    ); p = 'minecraft:bowl'; n = 8 }
    @{ t = 'Estações do ano'; id = 'Cozinha e fazenda 1: o básico > Estações do ano'; marco = $true; item = 'sereneseasons:calendar'; depois = 'Variedade dá vida'; sub = 'Serene Seasons'; d = @(
        'As plantas seguem &eprimavera, verão, outono e inverno&r, mas um bloco de &evidro&r acima delas permite crescer o ano todo.'
        ''
        'O &eCalendário&r (1 relógio no meio e 8 papéis em volta) mostra a estação, e o &eSensor de estações&r envia sinal de redstone conforme a época.'
        ''
        'Objetivo: fazer 1 Calendário.'
    ); p = 'minecraft:glass'; n = 16 }
    @{ t = 'Terra rica'; id = 'Cozinha e fazenda 1: o básico > Terra rica'; item = 'farmersdelight:organic_compost'; depois = 'Variedade dá vida'; sub = 'Plantas mais rápidas'; d = @(
        'O &eComposto orgânico&r vira &aSolo rico&r no chão, acelerando o plantio sem secar se alguém pisar. Aperte &eR&r para ver a receita.'
        ''
        'Nele, cogumelos no escuro formam colônias colhidas com &etesoura&r. Plante também &eArroz&r sob 1 bloco de água e &eTomate&r em uma &eCorda&r pendurada.'
        ''
        'Objetivo: fazer 1 Composto orgânico.'
    ); p = 'farmersdelight:rich_soil'; n = 4 }
    @{ t = 'Fazendeiros espertos'; id = 'Cozinha e fazenda 2: receitas e armários > Fazendeiros espertos'; opcional = $true; mod = @('smarter-farmers-farmers-replant'); depois = 'Variedade dá vida'; sub = 'Smarter Farmers'; d = @(
        'O mod &eSmarter Farmers&r deixa os &efazendeiros das vilas&r mais espertos no trabalho com as plantações.'
        ''
        'Quando visitar uma vila pelo mundo, observe um fazendeiro trabalhando nas plantações ao redor.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Frutas do mundo'; id = 'Cozinha e fazenda 2: receitas e armários > Frutas do mundo'; item = 'croptopia:salt'; q = 4; depois = ''; sub = 'Croptopia'; d = @(
        'O &eCroptopia&r espalha frutas, verduras e árvores pelos biomas. Junte uma fruta e uma muda comum para criar uma muda frutífera.'
        ''
        'Para fazer &eSalt&r, derreta uma &eWater Bottle&r do mod no forno ou defumador. O &eguia do Croptopia&r (3 plantações e 1 livro) lista sementes e receitas.'
        ''
        'Objetivo: 4 Salt.'
    ); p = 'croptopia:cooking_pot' }
    @{ t = 'Utensílios do Croptopia'; id = 'Cozinha e fazenda 2: receitas e armários > Utensílios que não quebram'; opcional = $true; item = 'croptopia:mortar_and_pestle'; depois = 'Frutas do mundo'; sub = 'Croptopia'; d = @(
        'O Croptopia prepara receitas na &emesa de trabalho&r usando utensílios como o &eMortar and Pestle&r, feito com 1 tigela e 1 graveto em cima.'
        ''
        'Já a &eAll Purpose Food Press&r faz óleo, suco e massa com 1 funil no meio e 1 pistão em cima e embaixo. Aperte &eR&r para outros itens.'
        ''
        'Objetivo: fazer 1 Mortar and Pestle.'
    ); p = 'croptopia:frying_pan' }
    @{ t = 'Tonel de receitas'; id = 'Cozinha e fazenda 2: receitas e armários > Comida do mundo todo'; opcional = $true; item = 'culturaldelights:vat'; depois = 'Variedade dá vida'; sub = 'Cultural Delights'; d = @(
        'O &eCultural Delights&r adiciona milho, pepino, berinjela e abacate em vários biomas.'
        ''
        'O &eTonel&r funciona em 3 modos conforme o calor embaixo: fermentar, destilar ou esfriar. Faça com ferro, lajes, tábuas e 1 favo de mel, e aperte &eU&r para ver receitas.'
        ''
        'Objetivo: fazer 1 Tonel.'
    ); p = 'culturaldelights:corn_cob'; n = 4 }
    @{ t = 'Comida de viagem'; id = 'Cozinha e fazenda 2: receitas e armários > Comida de viagem'; opcional = $true; item = 'oceansdelight:squid_rings'; depois = 'Panela e banquetes'; sub = 'Novos biomas'; d = @(
        'Explorar libera pratos de &eOceans Delight&r no mar, &eEnds Delight&r no End e &eTwilight Delight&r na Twilight Forest.'
        ''
        'Aperte &eR&r em qualquer prato no JEI para conferir os ingredientes e onde preparar, como na Panela ou no Fogão.'
        ''
        'Objetivo: ter 1 Squid Rings.'
    ) }
    @{ t = 'Armários de cozinha'; id = 'Cozinha e fazenda 2: receitas e armários > Armários de cozinha'; opcional = $true; item = 'storagedelight:oak_drawer'; depois = 'Panela e banquetes'; sub = 'Storage Delight'; d = @(
        'O &eStorage Delight&r traz &eGavetas&r, armários e estantes em todas as madeiras para guardar itens e enfeitar a cozinha.'
        ''
        'Há versões como gaveta com porta (5 lajes e 4 alçapões) e estante com porta. Aperte &eR&r na &eGaveta de Carvalho&r para ver a receita.'
        ''
        'Objetivo: fazer 1 Gaveta de Carvalho.'
    ); p = 'storagedelight:oak_cabinet_with_glass_doors'; n = 2 }
    @{ t = 'Cozinha montada'; id = 'Cozinha e fazenda 1: o básico > Cozinha montada'; marco = $true; item = 'cookingforblockheads:cooking_table'; depois = 'Panela e banquetes'; sub = 'Cooking for Blockheads'; d = @(
        'A &eMesa de Culinária&r lista e prepara receitas usando os blocos encostados nela, como &eGeladeira&r, &eBancada de Cozinha&r, &ePorta-temperos&r e &eTorradeira&r.'
        ''
        'Receita: 3 pedras, terracotta e &eCulinária para Quadradões II&r. Use &eConector de Cozinha&r, &ePiso de Cozinha&r e a &eUnidade de Gelo&r na Geladeira.'
        ''
        'Objetivo: fazer 1 Mesa de Culinária.'
    ); p = 'cookingforblockheads:white_fridge' }
    @{ t = 'Água e leite'; id = 'Cozinha e fazenda 1: o básico > Água e leite sem fim'; item = 'cookingforblockheads:sink'; depois = 'Cozinha montada'; d = @(
        'A &ePia&r ligada à cozinha fornece água para as receitas. Faça com balde de água, terracotta e barras de ferro, apertando &eR&r para conferir.'
        ''
        'Para leite, crie a &eJarra de Leite&r com vidro, tábua e 1 balde de leite. Derrubar uma bigorna em uma vaca sobre a jarra cria uma &eVaca em um pote&r.'
        ''
        'Objetivo: fazer 1 Pia.'
    ); p = 'cookingforblockheads:milk_jar' }
    @{ t = 'Vaso de botânica'; id = 'Cozinha e fazenda 2: receitas e armários > Vaso de planta'; item = 'botanypots:terracotta_botany_pot'; depois = 'Terra rica'; sub = 'Botany Pots'; d = @(
        'O &eVaso de Botânica&r cultiva lavouras e até árvores em &aum bloco só&r, sem precisar de água ao lado.'
        ''
        'Coloque terra ou areia para cacto, depois a semente, e clique para colher. Receita: 5 terracotta em volta de 1 vaso de flor.'
        ''
        'Objetivo: fazer 1 Vaso de Botânica.'
    ); p = 'farmersdelight:rich_soil'; n = 2 }
    @{ t = 'Colheita automática'; id = 'Cozinha e fazenda 2: receitas e armários > Vaso que colhe sozinho'; marco = $true; item = 'botanypots:terracotta_hopper_botany_pot'; depois = 'Vaso de botânica'; sub = 'Botany Pots'; d = @(
        'O &eVaso de Botânica com Funil&r envia a colheita direto para um baú colocado embaixo ou ao lado.'
        ''
        'Junte 1 Vaso de Botânica e 1 funil na mesa de trabalho. Dez vasos em cima de baús já formam uma fazenda automática.'
        ''
        'Objetivo: fazer 1 Vaso de Botânica com Funil.'
    ); p = 'minecraft:hopper'; n = 2 }
    @{ t = 'Rumo ao Gourmet'; opcional = $true; forma = 'heart'; depois = 'Diário de comidas'; sub = 'Spice of Life'; d = @(
        'Cada comida nova que você prova conta para ganhar &acorações extras&r, e o &eFood Book&r mostra quantas ainda faltam para o próximo.'
        ''
        'Quando sua cozinha estiver pronta, abra o capítulo &aGourmet&r do &aMuseu&r para ver os pratos separados por mod e descobrir novas receitas.'
        ''
        'Clique em &aConcluir&r.'
    ) }
) }
