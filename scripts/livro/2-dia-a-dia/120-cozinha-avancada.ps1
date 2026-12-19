@{ t = 'Cozinha avançada'; id = 'Sabores e bebidas'; g = 'Dia a dia'; era = 2; icone = 'minecraft:honey_bottle'; sub = 'Novos sabores, bebidas e a cozinha do Create'; m = @(
    @{ t = 'Uva de vinhedo'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Uva de vinhedo'; marco = $true; item = 'vinery:red_grape_seeds'; depois = ''; sub = 'Let''s Do Vinery'; d = @(
        'O &eVinery&r traz uvas, maçãs e vinhos. Colha uma &eUva Vermelha&r de uma videira e coloque na mesa de trabalho para fazer a muda.'
        ''
        'Aperte &eR&r na muda para ver a receita. Depois, plante as mudas e colha 8 &eUvas Vermelhas&r quando crescerem.'
        ''
        'Objetivo: 1 Sementes de Uva Vermelha.'
    ); p = 'minecraft:bone_meal'; n = 8 }
    @{ t = 'Parreira'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Parreira'; opcional = $true; item = 'vinery:grapevine_stem'; depois = 'Uva de vinhedo'; d = @(
        'O &eCaule de Videira&r permite que a uva cresça em altura, como em um vinhedo.'
        ''
        'Para montar a receita, coloque 2 troncos de qualquer madeira, um em cima do outro, para fazer 4 caules.'
        ''
        'Objetivo: fazer 1 Caule de Videira.'
    ) }
    @{ t = 'Chapéu de palha'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Chapéu de palha'; opcional = $true; item = 'vinery:straw_hat'; depois = 'Uva de vinhedo'; d = @(
        'Vista o conjunto de vinicultor começando pelo &eChapéu de Palha&r, feito com trigo e 1 lã vermelha.'
        ''
        'Você também pode completar o visual com o &eAvental de Vinicultor&r usando 7 lãs vermelhas. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: fazer 1 Chapéu de Palha.'
    ) }
    @{ t = 'Prensa de frutas'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Prensa de frutas'; item = 'vinery:apple_press'; depois = 'Uva de vinhedo'; d = @(
        'A &ePrensa de Maçã&r amassa maçãs em purê e fermenta esse purê em suco dentro dela mesma. Coloque a prensa no chão e abra para usar.'
        ''
        'Para fazer o &eSuco de Maçã&r, use uma &eGarrafa de Vinho&r do &eVinery&r. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: fazer 1 Prensa de Maçã.'
    ) }
    @{ t = 'Barril de vinho'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Barril de fermentação'; item = 'vinery:fermentation_barrel'; depois = 'Prensa de frutas'; d = @(
        'O &eBarril de Fermentação&r do &eVinery&r transforma suco em vinho.'
        ''
        'A receita usa 1 barril entre 2 gravetos. Aperte &eR&r no item para ver como montar.'
        ''
        'Objetivo: fazer 1 Barril de Fermentação.'
    ) }
    @{ t = 'Vinho tinto'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Vinho tinto'; marco = $true; item = 'vinery:red_wine'; depois = 'Barril de vinho'; sub = 'Let''s Do Vinery'; d = @(
        'No &ePote de Videira&r, coloque 6 uvas com o botão direito, pule dentro até virar suco e recolha com uma &eGarrafa de Vinho&r.'
        ''
        'Depois, coloque o suco de uva vermelha, açúcar e uma &eGarrafa de Vinho&r no &eBarril de Fermentação&r e aguarde o &eVinho Tinto&r. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: fazer 1 Vinho Tinto.'
    ); p = 'minecraft:glass_bottle'; n = 4 }
    @{ t = 'Arroz para sushi'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Arroz para sushi'; item = 'sushigocrafting:rice'; depois = ''; sub = 'Sushi Go Crafting'; d = @(
        'O &eSushi Go Crafting&r monta sushi peça por peça. Quebre grama para achar sementes e plante o arroz na terra debaixo da água.'
        ''
        'Depois de colher &eRice&r, cozinhe na &eRice Cooker&r com água e combustível para obter &eCooked Rice&r. Aperte &eR&r nela para ver a receita.'
        ''
        'Objetivo: 1 Rice.'
    ) }
    @{ t = 'Esteira de sushi'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Esteira de sushi'; item = 'sushigocrafting:roller'; depois = 'Arroz para sushi'; d = @(
        'Na &eCutting Board&r, coloque peixe ou legumes com o botão direito, corte com uma &eCleaver Knife&r e use &eShift&r com clique direito para tirar.'
        ''
        'Depois, abra o &eRoller&r, escolha o tipo de sushi, ponha os ingredientes, ajuste o peso (clique esquerdo aumenta e direito diminui) e clique para rolar. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: fazer 1 Roller.'
    ) }
    @{ t = 'Oniguiri'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Oniguiri'; marco = $true; item = 'sushigocrafting:onigiri'; depois = 'Esteira de sushi'; d = @(
        'O &eOnigiri&r usa arroz da &eRice Cooker&r e &eNori Sheets&r montados no &eRoller&r. Para fazer &eNori Sheets&r, jogue um bloco de alga seca sobre um bloco de ferro e esmague com um pistão.'
        ''
        'Você também pode montar um &eSalmon Nigiri&r. Aperte &eR&r no &eOnigiri&r e no &eSalmon Nigiri&r para ver como preparar.'
        ''
        'Objetivo: fazer 1 Onigiri.'
    ) }
    @{ t = 'Cozinha avançada'; id = 'Cozinha e fazenda 4: queijo, Nether e bebidas > Cozinha avançada'; marco = $true; mod = @('cf:1132546'); depois = ''; sub = 'Comece por aqui'; d = @(
        'Faça antes o capítulo &aCozinha básica&r. Esta etapa traz bebidas, queijos e pratos do Nether para a sua cozinha.'
        ''
        'As receitas dos mods &eCroptopia&r e &eFarmer''s Delight&r funcionam nas panelas um do outro.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:milk_bucket'; n = 1 }
    @{ t = 'Forma de queijo'; id = 'Cozinha e fazenda 4: queijo, Nether e bebidas > Forma de queijo'; item = 'meadow:cheese_form'; depois = 'Cozinha avançada'; sub = 'Let''s Do Meadow'; d = @(
        'Com o mod &eMeadow&r, a &eforma de queijo&r transforma leite em rodas de queijo de vários tipos.'
        ''
        'Aperte &eR&r sobre o item no JEI para ver a receita.'
        ''
        'Objetivo: fazer 1 forma de queijo.'
    ); p = 'minecraft:milk_bucket'; n = 1 }
    @{ t = 'Fondue'; id = 'Cozinha e fazenda 4: queijo, Nether e bebidas > Fondue'; opcional = $true; item = 'meadow:fondue_pot'; depois = 'Forma de queijo'; d = @(
        'Depois de preparar os queijos do &eMeadow&r, você pode usar a &epanela de fondue&r para servir o queijo derretido.'
        ''
        'Objetivo: fazer 1 panela de fondue.'
    ) }
    @{ t = 'Pratos de animais'; id = 'Cozinha e fazenda 4: queijo, Nether e bebidas > Pratos de bichos'; opcional = $true; mod = @('alexs-mobs-continued-delight'); depois = 'Cozinha avançada'; sub = 'Alex''s Mobs'; d = @(
        'Os animais do &eAlex''s Mobs&r agora entram em pratos do &eFarmer''s Delight&r.'
        ''
        'Procure por &e@amcdelight&r na busca do JEI para ver as receitas disponíveis e cozinhe um desses pratos antes de encerrar.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Barril de fermentação'; id = 'Cozinha e fazenda 4: queijo, Nether e bebidas > Barril de fermentação'; marco = $true; item = 'brewinandchewin:keg'; depois = 'Cozinha avançada'; sub = 'Brewin'' And Chewin'''; d = @(
        'O &ebarril&r do &eBrewin'' And Chewin''&r fermenta ingredientes para criar bebidas, queijos e conservas. Algumas receitas pedem frio ou calor.'
        ''
        'Faça também uma &ecaneca&r para receber a bebida pronta do barril. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 barril.'
    ); p = 'minecraft:milk_bucket'; n = 1 }
    @{ t = 'Queijo curado'; id = 'Cozinha e fazenda 4: queijo, Nether e bebidas > Queijo'; item = 'brewinandchewin:flaxen_cheese_wheel'; depois = 'Barril de fermentação'; d = @(
        'O &ebarril&r faz uma &eroda de queijo&r ainda verde. Depois de pronta, coloque a roda no chão e espere curar.'
        ''
        'Objetivo: ter 1 roda de queijo Flaxen curada.'
    ) }
    @{ t = 'Pizza'; id = 'Cozinha e fazenda 4: queijo, Nether e bebidas > Pizza'; item = 'brewinandchewin:pizza'; depois = 'Queijo curado'; d = @(
        'Depois de ter queijo curado, você já pode preparar uma &epizza&r. Ela é colocada no chão para que cada amigo pegue uma fatia.'
        ''
        'Objetivo: fazer 1 pizza.'
    ) }
    @{ t = 'Chocolate e mel'; id = 'Create 4: fluidos e vapor > Chocolate e mel'; item = 'create:bar_of_chocolate'; q = 4; depois = 'Uva de vinhedo'; d = @(
        'O Create tem &bchocolate&r e &bmel&r líquidos. O &ebico&r cobre doces com eles, e a barra sai compactando &bchocolate&r na &ebacia&r com a &eprensa&r.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 4 barras de chocolate.'
    ) }
    @{ t = 'Cortadora'; id = 'Create: addons > Cortadora'; marco = $true; item = 'sliceanddice:slicer'; depois = 'Uva de vinhedo'; sub = 'Slice and Dice'; d = @(
        'A &ecortadora&r segura uma faca e corta comida no depósito: as receitas da tábua do Farmer''s Delight, sozinhas.'
        ''
        'Veja no Ponder (&eW&r no item) como montar.'
        ''
        'Objetivo: fazer a cortadora.'
    ); p = 'create:copper_sheet'; n = 2 }
    @{ t = 'Regador'; id = 'Create: addons > Regador'; opcional = $true; item = 'sliceanddice:sprinkler'; depois = 'Cortadora'; d = @(
        'O &eregador&r fica embaixo de um cano de fluido com &bágua&r ou &bfertilizante líquido&r para molhar a plantação em volta e fazer as plantas crescerem mais rápido.'
        ''
        'Segure &eW&r no item para ver como montar no Ponder.'
        ''
        'Objetivo: fazer o regador.'
    ) }
    @{ t = 'Cacau em pó'; id = 'Create: viagem e motores > Cacau em pó'; marco = $true; item = 'create_confectionery:cocoa_powder'; depois = 'Chocolate e mel'; sub = 'Create Confectionery'; d = @(
        'Aqui começa a &efábrica de chocolate&r. As máquinas do Create transformam cacau em &epó&r e &emanteiga&r.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: ter 1 cacau em pó.'
    ); p = 'minecraft:cocoa_beans'; n = 8 }
    @{ t = 'Manteiga de cacau'; id = 'Create: viagem e motores > Manteiga de cacau'; item = 'create_confectionery:cocoa_butter'; depois = 'Cacau em pó'; d = @(
        'A &emanteiga de cacau&r entra nos chocolates do addon.'
        ''
        'Aperte &eU&r nela, no JEI, para ver tudo o que dá para fazer.'
        ''
        'Objetivo: ter 1 manteiga de cacau.'
    ) }
    @{ t = 'Barra de chocolate'; id = 'Create: viagem e motores > Barra de chocolate'; item = 'create_confectionery:full_chocolate_bar'; depois = 'Cacau em pó'; d = @(
        'A &ebarra de chocolate inteira&r é montada na mesa de trabalho a partir de barras comuns de chocolate do Create, sem usar manteiga de cacau.'
        ''
        'A manteiga de cacau entra nos chocolates branco e amargo do addon. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 barra de chocolate inteira.'
    ) }
    @{ t = 'Marshmallow'; id = 'Create: viagem e motores > Marshmallow'; opcional = $true; item = 'create_confectionery:marshmallow'; depois = 'Cacau em pó'; d = @(
        'O &emarshmallow&r pode ganhar cobertura de chocolate. Para conferir como preparar, aperte &eR&r no item, no JEI, e veja a receita.'
        ''
        'Objetivo: fazer 1 marshmallow.'
    ) }
    @{ t = 'Biscoito de gengibre'; id = 'Create: viagem e motores > Biscoito de gengibre'; opcional = $true; item = 'create_confectionery:gingerbread'; depois = 'Cacau em pó'; d = @(
        'A massa de gengibre vira &ebiscoito&r e também blocos para construir uma casa de doce.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer 1 biscoito de gengibre.'
    ) }
    @{ t = 'Milk-shake'; id = 'Create: Dreams and Desires > Milk-shake'; marco = $true; item = 'dndesires:vanilla_milkshake'; depois = 'Uva de vinhedo'; sub = 'Comida'; d = @(
        'O Dreams and Desires tem &emilk-shakes&r. Misture no misturador e encha com o &ebico&r.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer um milk-shake de baunilha.'
    ); p = 'minecraft:milk_bucket'; n = 1 }
    @{ t = 'Cozinha automática'; id = 'Create: addons > Cozinha automática'; marco = $true; mod = @('create-central-kitchen'); depois = 'Cortadora'; sub = 'Create Central Kitchen'; d = @(
        'Com o Central Kitchen, &ebicos&r, &ebraços&r e &edeployers&r cozinham as receitas da panela e da frigideira dos mods de comida.'
        ''
        'Monte uma cozinha que prepare um prato.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:golden_carrot'; n = 8 }
) }
