@{ t = 'Create: addons'; g = 'Tecnologia'; icone = 'create_jetpack:jetpack'; sub = 'Equipamentos de ar e cozinha automática'; m = @(
    @{ t = 'Equipamentos do Create'; marco = $true; mod = @('create-jetpack'); sub = 'Comece por aqui'; d = @(
        'Os &eaddons&r do Create são mods pequenos que acrescentam máquinas e equipamentos. Este capítulo trata do jetpack, dos óculos e da cozinha.'
        ''
        'Os outros addons têm capítulo próprio: &aencantamento&r, &aminério&r, &aConnected&r, &aDreams and Desires&r, &adecoração&r, &atrens extras&r e &aAeronautics&r.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'minecraft:copper_ingot'; n = 8 }
    @{ t = 'Tanque de ar'; depois = 'Equipamentos do Create'; d = @(
        'O &etanque de ar de cobre&r ocupa o espaço do peitoral e serve como ingrediente para o &ejetpack&r e o &etanque de diamante&r, que já têm tanque próprio.'
        ''
        'Para encher de ar, coloque o tanque no chão e ligue a um giro. O capacete com óculos e os itens de cozinha não usam ar.'
        ''
        'Objetivo: fazer o tanque de ar de cobre.'
    ); item = 'create:copper_backtank' }
    @{ t = 'Jetpack'; depois = 'Tanque de ar'; marco = $true; sub = 'Create Jetpack'; d = @(
        'O &ejetpack&r usa o ar do tanque para você &avoar&r. Ele é feito a partir do tanque de ar de cobre.'
        ''
        'Encha o jetpack de ar como o tanque normal. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer o jetpack.'
    ); item = 'create_jetpack:jetpack'; p = 'create:brass_ingot'; n = 4 }
    @{ t = 'Voar com o jetpack'; depois = 'Jetpack'; mod = @('create-jetpack'); d = @(
        'Com o jetpack cheio no peito, segure &eEspaço&r no ar para subir.'
        ''
        'Veja em &eControles&r a tecla do modo pairar.'
        ''
        'Objetivo: voar e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Jetpack de netherita'; depois = 'Jetpack'; opcional = $true; d = @(
        'A versão de netherita aguenta mais ar e protege como o peitoral de netherita.'
        ''
        'Objetivo: fazer o jetpack de netherita.'
    ); item = 'create_jetpack:netherite_jetpack' }
    @{ t = 'Capacete com óculos'; depois = 'Tanque de ar'; marco = $true; sub = 'Create Goggles'; d = @(
        'Os &eóculos de engenheiro&r do Create mostram a velocidade e o esforço das máquinas. Aqui eles vêm embutidos em um capacete.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer o capacete de ferro com óculos.'
    ); item = 'creategoggles:goggle_iron_helmet'; p = 'minecraft:diamond'; n = 2 }
    @{ t = 'Tanque de diamante'; depois = 'Capacete com óculos'; d = @(
        'Os tanques de ar de ferro, ouro e diamante protegem como peitoral. O &etanque de diamante&r é o mais forte e guarda ar.'
        ''
        'Objetivo: fazer o tanque de ar de diamante.'
    ); item = 'creategoggles:diamond_backtank' }
    @{ t = 'Mergulho com óculos'; depois = 'Capacete com óculos'; opcional = $true; d = @(
        'O &ecapacete de mergulho com óculos&r deixa respirar na água e mostra as máquinas.'
        ''
        'Objetivo: fazer o capacete de mergulho com óculos.'
    ); item = 'creategoggles:goggle_diving_helmet' }
    @{ t = 'Cortadora'; depois = 'Equipamentos do Create'; marco = $true; sub = 'Slice and Dice'; d = @(
        'A &ecortadora&r segura uma faca e corta comida no depósito: as receitas da tábua do Farmer''s Delight, sozinhas.'
        ''
        'Veja no Ponder (&eW&r no item) como montar.'
        ''
        'Objetivo: fazer a cortadora.'
    ); item = 'sliceanddice:slicer'; p = 'create:copper_sheet'; n = 2 }
    @{ t = 'Regador'; depois = 'Cortadora'; d = @(
        'O &eregador&r fica embaixo de um cano de fluido com &bágua&r ou &bfertilizante líquido&r para molhar a plantação em volta e fazer as plantas crescerem mais rápido.'
        ''
        'Segure &eW&r no item para ver como montar no Ponder.'
        ''
        'Objetivo: fazer o regador.'
    ); item = 'sliceanddice:sprinkler' }
    @{ t = 'Cozinha automática'; depois = 'Cortadora'; marco = $true; mod = @('create-central-kitchen'); sub = 'Create Central Kitchen'; d = @(
        'Com o Central Kitchen, &ebicos&r, &ebraços&r e &edeployers&r cozinham as receitas da panela e da frigideira dos mods de comida.'
        ''
        'Objetivo: montar uma cozinha que prepare um prato e clicar em &aConcluir&r.'
    ); p = 'minecraft:golden_carrot'; n = 8 }
    @{ t = 'Recursos sem minerar'; depois = 'Equipamentos do Create'; marco = $true; mod = @('create-ultimate-factory'); sub = 'Ultimate Factory'; d = @(
        'O &eUltimate Factory&r não tem bloco novo: ele dá mais receitas às máquinas do Create, para fabricar o que antes só vinha da mineração ou de monstros.'
        ''
        '&eRedstone&r: no &emisturador&r, junte 1 netherrack, 1 sílex e um pouco de lava.'
        ''
        '&ePólvora&r: no &emisturador&r, 2 carvões e 1 pó de blaze viram 3 pólvoras.'
        ''
        '&eDiamante&r: na &eprensa&r sobre uma bacia aquecida, 9 blocos de carvão e um pouco de lava têm 30% de chance de virar 1 diamante.'
        ''
        'Para ver as outras, aperte &eU&r em uma máquina do Create, no JEI.'
        ''
        'Objetivo: fabricar um desses recursos na máquina e clicar em &aConcluir&r.'
    ); p = 'minecraft:netherrack'; n = 16 }
) }
