@{ t = 'Create: cozinha'; g = 'Era do Diamante'; era = 3; icone = 'create:spout'; sub = 'Doces, cortes e cozinha automática no Create'; m = @(
    @{ t = 'Chocolate e mel'; id = 'Create 4: fluidos e vapor > Chocolate e mel'; item = 'create:bar_of_chocolate'; q = 4; depois = ''; d = @(
        'O Create tem &bchocolate&r e &bmel&r líquidos. O &ebico&r cobre doces com eles, e a barra sai compactando &bchocolate&r na &ebacia&r com a &eprensa&r.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 4 barras de chocolate.'
    ) }
    @{ t = 'Cortadora'; id = 'Create: addons > Cortadora'; marco = $true; item = 'sliceanddice:slicer'; depois = ''; sub = 'Slice and Dice'; d = @(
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
    @{ t = 'Milk-shake'; id = 'Create: Dreams and Desires > Milk-shake'; marco = $true; item = 'dndesires:vanilla_milkshake'; depois = ''; sub = 'Comida'; d = @(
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
