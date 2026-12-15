@{ t = 'Cozinha e fazenda 3: vinho, sushi e pesca'; g = 'Começo'; icone = 'vinery:red_grape_seeds'; sub = 'Vinho, sushi e peixes'; m = @(
    @{ t = 'Uva de vinhedo'; marco = $true; sub = 'Let''s Do Vinery'; d = @(
        'O &eVinery&r traz uvas, maçãs e vinhos.'
        ''
        'Colha uma &eUva Vermelha&r de uma videira e coloque na mesa de trabalho para fazer a muda. Aperte &eR&r na muda para ver a receita.'
        ''
        'Objetivo: 1 Sementes de Uva Vermelha.'
    ); item = 'vinery:red_grape_seeds'; p = 'minecraft:bone_meal'; n = 8 }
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
        'A &ePrensa de Maçã&r amassa maçãs em purê e também fermenta o purê em suco dentro dela mesma. Aperte &eR&r no item para ver a receita.'
        ''
        'Coloque a prensa no chão e abra para usar, sem precisar levar o purê ao Barril de Fermentação.'
        ''
        'Objetivo: fazer 1 Prensa de Maçã.'
    ); item = 'vinery:apple_press' }
    @{ t = 'Suco de maçã'; depois = 'Prensa de frutas'; d = @(
        'Na própria &ePrensa de Maçã&r, a maçã vira purê e depois fermenta em suco usando uma &eGarrafa de Vinho&r do Vinery.'
        ''
        'Aperte &eR&r no &eSuco de Maçã&r e na &eGarrafa de Vinho&r para ver as receitas.'
        ''
        'Objetivo: fazer 1 Suco de Maçã.'
    ); item = 'vinery:apple_juice' }
    @{ t = 'Barril de fermentação'; depois = 'Prensa de frutas'; d = @(
        'O &eBarril de Fermentação&r transforma suco em vinho. Receita: 1 barril entre 2 gravetos (aperte &eR&r para ver).'
        ''
        'Objetivo: fazer 1 Barril de Fermentação.'
    ); item = 'vinery:fermentation_barrel' }
    @{ t = 'Vinho tinto'; marco = $true; depois = 'Barril de fermentação'; sub = 'Let''s Do Vinery'; d = @(
        'Para fazer o suco de uva, use o &ePote de Videira&r (aperte &eR&r para ver): coloque 6 uvas com o botão direito, pule dentro até virar suco e recolha com uma &eGarrafa de Vinho&r.'
        ''
        'No &eBarril de Fermentação&r, coloque o suco de uva vermelha, açúcar e uma &eGarrafa de Vinho&r (aperte &eR&r nela para ver a receita).'
        ''
        'Espere a fermentação e retire o &eVinho Tinto&r. Aperte &eR&r no vinho para ver os detalhes.'
        ''
        'Objetivo: fazer 1 Vinho Tinto.'
    ); item = 'vinery:red_wine'; p = 'minecraft:glass_bottle'; n = 4 }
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
        'O &eSushi Go Crafting&r monta sushi peça por peça. Quebre grama para conseguir sementes e plante o arroz na terra debaixo da água.'
        ''
        'Depois de colher &eRice&r, cozinhe na &eRice Cooker&r com água e combustível para fazer &eCooked Rice&r (aperte &eR&r nela para ver a receita).'
        ''
        'Objetivo: 1 Rice.'
    ); item = 'sushigocrafting:rice' }
    @{ t = 'Tábua de sushi'; depois = 'Arroz para sushi'; d = @(
        'A &eCutting Board&r do Sushi Go Crafting fatia peixe e legumes. Aperte &eR&r no item para ver a receita.'
        ''
        'Coloque o ingrediente com o botão direito, corte usando uma &eCleaver Knife&r e use &eShift&r com clique direito para tirar.'
        ''
        'Objetivo: fazer 1 Cutting Board.'
    ); item = 'sushigocrafting:cutting_board' }
    @{ t = 'Esteira de sushi'; depois = 'Tábua de sushi'; d = @(
        'O &eRoller&r enrola os ingredientes no formato do sushi. Aperte &eR&r no item para ver a receita.'
        ''
        'Abra, escolha o tipo de sushi, ponha os ingredientes, ajuste o peso (clique esquerdo aumenta e direito diminui) e clique para rolar.'
        ''
        'Objetivo: fazer 1 Roller.'
    ); item = 'sushigocrafting:roller' }
    @{ t = 'Oniguiri'; depois = 'Esteira de sushi'; d = @(
        'Um &eOnigiri&r usa arroz cozido na &eRice Cooker&r e &eNori Sheets&r, montados no &eRoller&r.'
        ''
        'Para fazer &eNori Sheets&r, jogue um bloco de alga seca sobre um bloco de ferro e esmague com um pistão. Aperte &eR&r no &eOnigiri&r para conferir.'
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
