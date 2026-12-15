@{ t = 'Create 4: fluidos e vapor'; g = 'Tecnologia'; icone = 'create:steam_engine'; sub = 'Canos, tanques e muita força'; m = @(
    @{ t = 'Líquidos e vapor'; marco = $true; sub = 'Comece por aqui'; d = @(
        'O Create também move &bfluidos&r: água, lava, leite, mel e outros. Você vai ligar tanques com canos, encher itens e, no fim, fazer vapor, a fonte de giro mais forte do mod.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'create:copper_sheet'; n = 4 }
    @{ t = 'Canos'; depois = 'Líquidos e vapor'; d = @(
        'Os &ecanos&r levam líquidos de um lugar a outro. Sozinhos não empurram nada: precisam de bomba.'
        ''
        'Objetivo: 8 canos.'
    ); item = 'create:fluid_pipe'; q = 8 }
    @{ t = 'Bomba'; depois = 'Canos'; marco = $true; sub = 'Empurrar o líquido'; d = @(
        'A &ebomba&r gira e empurra o líquido pelo cano, no sentido das setas. Gire a bomba com a chave inglesa para inverter.'
        ''
        'Objetivo: fazer uma bomba.'
    ); item = 'create:mechanical_pump'; p = 'create:copper_sheet'; n = 4 }
    @{ t = 'Tanque'; depois = 'Canos'; d = @(
        'O &etanque&r guarda líquido. Vários tanques juntos viram um tanque grande, com mais espaço.'
        ''
        'Objetivo: 4 tanques.'
    ); item = 'create:fluid_tank'; q = 4 }
    @{ t = 'Bico'; depois = 'Bomba'; d = @(
        'O &ebico&r recebe fluido por cano e enche garrafas, baldes e receitas especiais em cima de um depósito ou esteira.'
        ''
        'Objetivo: fazer um bico.'
    ); item = 'create:spout' }
    @{ t = 'Ralo'; depois = 'Bomba'; d = @(
        'O &eralo&r tira líquidos de baldes, garrafas e poções.'
        ''
        'Clique nele com o item na mão ou passe os itens pela lateral usando esteira ou funil.'
        ''
        'Objetivo: fazer um ralo.'
    ); item = 'create:item_drain' }
    @{ t = 'Mangueira'; sacola = 'epica'; depois = 'Bomba'; marco = $true; sub = 'Água que nunca acaba'; d = @(
        'A &epolia de mangueira&r tira ou põe líquido em uma área. Em um lago bem grande, a água &anunca acaba&r.'
        ''
        'Objetivo: fazer uma polia de mangueira.'
    ); item = 'create:hose_pulley'; p = 'create:fluid_pipe'; n = 4 }
    @{ t = 'Válvula'; depois = 'Canos'; opcional = $true; d = @(
        'A &eválvula&r abre e fecha o cano com giro. O &ecano inteligente&r tem filtro de líquido.'
        ''
        'Objetivo: fazer uma válvula.'
    ); item = 'create:fluid_valve' }
    @{ t = 'Caldeira'; depois = @('Tanque', 'Bomba'); d = @(
        'Uma &ecaldeira&r precisa de pelo menos &e4 tanques&r juntos com &equeimadores de blaze&r embaixo. Bombeie &bágua&r para dentro e ela vira vapor.'
        ''
        'Olhe a caldeira com os óculos: ela mostra se falta água, tamanho ou calor.'
        ''
        'Objetivo: montar uma caldeira com água e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Motor a vapor'; depois = 'Caldeira'; marco = $true; sub = 'A fonte de força mais forte'; d = @(
        'Coloque o &emotor a vapor&r na lateral do tanque e um eixo nele. Mais queimadores e mais tanque, mais motores.'
        ''
        'Veja o Ponder (&eW&r) para o posicionamento certo.'
        ''
        'Objetivo: fazer um motor a vapor.'
    ); item = 'create:steam_engine'; p = 'minecraft:coal_block'; n = 8 }
    @{ t = 'Apito'; depois = 'Motor a vapor'; opcional = $true; d = @(
        'O &eapito&r na caldeira toca com redstone. Empilhe vários para mudar a nota.'
        ''
        'Objetivo: fazer um apito de vapor.'
    ); item = 'create:steam_whistle' }
    @{ t = 'Chocolate e mel'; depois = 'Bico'; opcional = $true; d = @(
        'O Create tem &bchocolate&r e &bmel&r líquidos: o &ebico&r cobre doces com eles, e a barra sai compactando &bchocolate&r na &ebacia&r com a &eprensa&r.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 4 barras de chocolate.'
    ); item = 'create:bar_of_chocolate'; q = 4 }
) }
