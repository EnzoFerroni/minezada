@{ t = 'Farm de comida'; g = 'Era do Ferro'; era = 2; icone = 'farmersdelight:vegetable_soup'; sub = 'Lavoura, madeira e cozinha automática no Create'; m = @(
    @{ t = 'O projeto'; marco = $true; sub = 'Leia antes'; mod = @('create', 'farmers-delight'); d = @(
        'Aqui você monta duas farms giratórias no &eCreate&r (lavoura e madeira), uma padaria automática e a cozinha do &eFarmer''s Delight&r abastecida por elas.'
        ''
        'Separe uma área plana de uns 20 por 15 blocos perto de &bágua&r. O básico de cada peça está em &aCreate 1: giro&r, &aCreate 2: fábrica&r e &aCozinha básica&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 8 }
    @{ t = 'Lista de material'; depois = 'O projeto'; mod = 'create'; d = @(
        'Para a lavoura: 1 &erolamento mecânico&r, 4 &echassis lineares&r, 4 &ecolheitadeiras&r, 1 &ebarril&r e 2 &einterfaces portáteis&r. Para a madeira: o mesmo conjunto, trocando as colheitadeiras por 4 &eserras mecânicas&r.'
        ''
        'Para a linha e a cozinha: 1 &eroda d''água grande&r, 1 &emoedor&r, 2 &eventiladores revestidos&r, esteiras, funis de andesito, &efogão&r e &epanela&r.'
        ''
        'Separe o que puder e clique em &aConcluir&r.'
    ) }
    @{ t = 'Força da farm'; depois = 'O projeto'; marco = $true; sub = 'Giro para tudo'; d = @(
        'A &eroda d''água grande&r funciona com &bágua&r corrente como a comum (&aCreate 1: giro&r), mas gira na metade da velocidade e aguenta muito mais esforço.'
        ''
        'Esconda a roda ao lado da área e leve um &eeixo&r por baixo até o centro da lavoura. Ali, uma &ecaixa de engrenagens&r vira o giro para cima.'
        ''
        'Aperte &eW&r no item para ver no Ponder. Objetivo: fazer uma roda d''água grande.'
    ); item = 'create:large_water_wheel'; p = 'create:shaft'; n = 8 }
    @{ t = 'Braço giratório'; depois = 'Força da farm'; d = @(
        'Prepare uma área arável de 9 por 9 blocos hidratada com &bágua&r e ponha o &erolamento mecânico&r (&aCreate 2: fábrica&r) no centro.'
        ''
        'Apoie um bloco no rolamento, estenda 4 &echassis lineares&r para fora e cole 4 &ecolheitadeiras&r e 1 &ebarril&r com &esuper cola&r (&aCreate 2: fábrica&r).'
        ''
        'Objetivo: 4 chassis lineares.'
    ); item = 'create:linear_chassis'; q = 4 }
    @{ t = 'Descarregar girando'; depois = 'Braço giratório'; d = @(
        'Sem parar o braço, a &einterface de armazenamento portátil&r esvazia o &ebarril&r que gira com a farm.'
        ''
        'Cole uma interface na ponta do braço e ponha a segunda parada de frente, com 1 ou 2 blocos de espaço. Puxe os itens dela com &efunil de andesito&r sobre uma &eesteira&r (&aCreate 2: fábrica&r) que termina em um baú.'
        ''
        'Objetivo: 2 interfaces de armazenamento portáteis.'
    ); item = 'create:portable_storage_interface'; q = 2; p = 'minecraft:barrel'; n = 2 }
    @{ t = 'Teste da colheita'; depois = 'Descarregar girando'; marco = $true; sub = 'Colheita medida'; d = @(
        'Plante trigo na área de 9 por 9 e ligue o giro no &erolamento mecânico&r: ele monta o braço sozinho. As colheitadeiras colhem o trigo maduro e replantam.'
        ''
        'Quando as interfaces se alinharem, o braço pausa e descarrega no baú. Não descarregou? Confira a &esuper cola&r e o espaço de 1 ou 2 blocos.'
        ''
        'Objetivo: 16 trigos colhidos pela farm.'
    ); item = 'minecraft:wheat'; q = 16; p = 'create:belt_connector'; n = 4 }
    @{ t = 'Moer o trigo'; depois = 'Teste da colheita'; d = @(
        'Leve o trigo da interface por &eesteira&r até um &emoedor&r (&aCreate 2: fábrica&r).'
        ''
        'Na bancada, 3 trigos viram 1 pão. No moedor, cada trigo vira 1 &efarinha de trigo&r e ainda tem 25% de chance de render mais 2 farinhas e 25% de soltar 1 semente.'
        ''
        'Objetivo: 16 farinhas de trigo.'
    ); item = 'create:wheat_flour'; q = 16 }
    @{ t = 'Lavar em massa'; depois = 'Moer o trigo'; d = @(
        'Passe a &efarinha de trigo&r na &eesteira&r na frente de um &eventilador revestido&r (&aCreate 2: fábrica&r) soprando através de &bágua&r.'
        ''
        'Cada farinha vira 1 &emassa de pão&r na hora, sem gastar baldes nem bancada. Segure &eW&r no ventilador para ver o alcance.'
        ''
        'Objetivo: 16 massas de pão.'
    ); item = 'create:dough'; q = 16 }
    @{ t = 'Padaria pronta'; depois = 'Lavar em massa'; marco = $true; sub = 'Pão sem carvão'; d = @(
        'Coloque um segundo &eventilador revestido&r soprando através de fogo ou &efogueira&r sobre a esteira. &cNão use lava&r, porque ela queima comida.'
        ''
        'Cada &emassa de pão&r assa em 1 &epão&r sem gastar carvão. Teste com 16 farinhas na entrada: devem sair 16 pães no baú do fim.'
        ''
        'Objetivo: 16 pães feitos na linha.'
    ); item = 'minecraft:bread'; q = 16; p = 'farmersdelight:organic_compost'; n = 4 }
    @{ t = 'Solo rico'; depois = 'Padaria pronta'; d = @(
        'Coloque o &ecomposto orgânico&r (&aCozinha básica&r) no chão perto de &bágua&r, sol ou cogumelos até virar &esolo rico&r.'
        ''
        'Troque parte da terra da farm por solo rico e are: as plantas crescem mais rápido e a terra não desmancha se você pisar. Plante cenoura, batata, beterraba e repolho.'
        ''
        'Objetivo: 8 blocos de solo rico.'
    ); item = 'farmersdelight:rich_soil'; q = 8 }
    @{ t = 'Cozinha abastecida'; depois = 'Solo rico'; marco = $true; sacola = 'epica'; sub = 'O fim do projeto'; d = @(
        'Com &efogão&r e &epanela&r (&aCozinha básica&r) ao lado do baú da farm, cozinhe &esopa de legumes&r com cenoura, batata, beterraba e repolho colhidos sozinhos.'
        ''
        'Aperte &eR&r no prato para conferir a tigela e os ingredientes. Na Era do Diamante, o capítulo &aCreate: cozinha&r automatiza também o preparo.'
        ''
        'Objetivo: 8 sopas de legumes.'
    ); item = 'farmersdelight:vegetable_soup'; q = 8; p = 'minecraft:golden_carrot'; n = 8 }
    @{ t = 'Farm de madeira'; depois = 'Descarregar girando'; marco = $true; sub = 'Serra no rolamento'; d = @(
        'Monte um segundo braço giratório igual ao da lavoura, trocando as colheitadeiras por &eserras mecânicas&r (&aCreate 2: fábrica&r), com &ebarril&r e 2 &einterfaces portáteis&r.'
        ''
        'Plante mudas de carvalho em volta: a serra derruba a árvore inteira e guarda troncos e mudas. Nesta era você replanta à mão; o replantio automático chega em &aCreate 3: latão&r.'
        ''
        'Objetivo: 16 troncos de carvalho da farm.'
    ); item = 'minecraft:oak_log'; q = 16; p = 'minecraft:oak_sapling'; n = 8 }
    @{ t = 'Carvão vegetal'; depois = 'Farm de madeira'; opcional = $true; d = @(
        'Mande parte dos &etroncos de carvalho&r para uma fornalha (&aFornalhas&r) ou para a frente de um &eventilador revestido&r soprando através de &clava&r (&aCreate 2: fábrica&r).'
        ''
        'Os troncos viram &ecarvão vegetal&r sem precisar minerar, garantindo combustível para fornalhas e tochas.'
        ''
        'Objetivo: 16 carvões vegetais.'
    ); item = 'minecraft:charcoal'; q = 16 }
    @{ t = 'Estufa de inverno'; depois = 'Teste da colheita'; opcional = $true; d = @(
        'Como visto em &aCozinha básica&r, o &eSerene Seasons&r faz cada planta crescer melhor em sua estação e parar fora de época.'
        ''
        'Cubra a lavoura giratória com um teto de &evidro&r acima do braço: ela funciona como estufa e continua produzindo o ano inteiro, até no inverno.'
        ''
        'Objetivo: 16 blocos de vidro.'
    ); item = 'minecraft:glass'; q = 16 }
    @{ t = 'Frigideira no fogão'; depois = 'Padaria pronta'; opcional = $true; d = @(
        'Use &eShift&r + botão direito para apoiar a &efrigideira&r em cima do &efogão&r (&aCozinha básica&r).'
        ''
        'Ela assa batatas da farm e carnes sem gastar carvão, servindo de estação rápida ao lado da &epanela&r. Aperte &eR&r para ver a receita.'
        ''
        'Objetivo: fazer uma frigideira.'
    ); item = 'farmersdelight:skillet' }
    @{ t = '> Replantar mudas'; link = 'Create 3: latão > Deployer'; depois = 'Farm de madeira' }
) }
