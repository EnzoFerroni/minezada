@{ t = 'Fornalhas'; g = 'Tecnologia'; icone = 'ironfurnaces:iron_furnace'; sub = 'Iron Furnaces: cozinhar mais rápido'; m = @(
    @{ t = 'Fornalha de ferro'; marco = $true; sub = 'Iron Furnaces'; d = @(
        'As fornalhas do &eIron Furnaces&r cozinham e derretem mais rápido que a comum e sobem de nível: ferro, ouro, diamante e mais.'
        ''
        'A primeira é feita na bancada a partir de uma &efornalha comum&r. Aperte &eR&r no item para ver como fazer.'
        ''
        'Objetivo: fazer a fornalha de ferro.'
    ); item = 'ironfurnaces:iron_furnace'; p = 'minecraft:gold_ingot'; n = 8 }
    @{ t = 'Melhorar sem quebrar'; depois = 'Fornalha de ferro'; d = @(
        'Agache (&eShift&r + botão direito) com a &emelhoria&r na fornalha já colocada: ela sobe de nível sem perder o que está dentro.'
        ''
        'Objetivo: fazer a melhoria de ferro para ouro.'
    ); item = 'ironfurnaces:upgrade_gold' }
    @{ t = 'Fornalha de ouro'; depois = 'Melhorar sem quebrar'; d = @(
        'A &efornalha dourada&r é mais rápida que a de ferro e cozinha mais com o mesmo combustível.'
        ''
        'Objetivo: fazer a fornalha dourada.'
    ); item = 'ironfurnaces:gold_furnace' }
    @{ t = 'Fornalha de diamante'; depois = 'Fornalha de ouro'; marco = $true; sub = 'Alta velocidade'; d = @(
        'A &efornalha de diamante&r é mais rápida ainda. Vale para quem cozinha muito.'
        ''
        'Objetivo: fazer a fornalha de diamante.'
    ); item = 'ironfurnaces:diamond_furnace'; p = 'minecraft:emerald'; n = 8 }
    @{ t = 'Fornalha de esmeralda'; depois = 'Fornalha de diamante'; d = @(
        'A &efornalha de esmeralda&r é o próximo degrau depois do diamante.'
        ''
        'Objetivo: fazer a fornalha de esmeralda.'
    ); item = 'ironfurnaces:emerald_furnace' }
    @{ t = 'Fornalha de obsidiana'; depois = 'Fornalha de esmeralda'; opcional = $true; d = @(
        'A &efornalha de obsidiana&r é muito resistente e rápida.'
        ''
        'Objetivo: fazer a fornalha de obsidiana.'
    ); item = 'ironfurnaces:obsidian_furnace' }
    @{ t = 'Fornalha de netherita'; sacola = 'epica'; depois = 'Fornalha de obsidiana'; marco = $true; opcional = $true; sub = 'A mais rápida'; d = @(
        'A &efornalha de netherita&r é a mais rápida de todas. Projeto para quem já tem netherita sobrando.'
        ''
        'Objetivo: fazer a fornalha de netherita.'
    ); item = 'ironfurnaces:netherite_furnace'; p = 'minecraft:blaze_rod'; n = 4 }
    @{ t = 'Aumentos'; depois = 'Fornalha de ferro'; marco = $true; sub = 'Poderes extras'; d = @(
        'Os &eaumentos&r dão poderes à fornalha: velocidade, economia de combustível, alto-forno, defumador e mais.'
        ''
        'Coloque o aumento no espaço dele na tela da fornalha. Comece pelo de velocidade.'
        ''
        'Objetivo: fazer o aumento de velocidade.'
    ); item = 'ironfurnaces:augment_speed'; p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Economia de combustível'; depois = 'Aumentos'; d = @(
        'O aumento de &eeconomia&r faz a fornalha gastar menos combustível para cozinhar a mesma coisa.'
        ''
        'Objetivo: fazer o aumento de economia de combustível.'
    ); item = 'ironfurnaces:augment_fuel' }
    @{ t = 'Alto-forno'; depois = 'Economia de combustível'; d = @(
        'O aumento de &ealto-forno&r derrete minérios mais rápido, como o alto-forno do jogo.'
        ''
        'Objetivo: fazer o aumento de alto-forno.'
    ); item = 'ironfurnaces:augment_blasting' }
    @{ t = 'Defumador'; depois = 'Alto-forno'; d = @(
        'O aumento de &edefumador&r cozinha comida mais rápido, como o defumador do jogo.'
        ''
        'Objetivo: fazer o aumento de defumador.'
    ); item = 'ironfurnaces:augment_smoking' }
    @{ t = 'Fábrica de fornalha'; depois = 'Defumador'; d = @(
        'O aumento de &efábrica&r transforma a fornalha para trabalhar com vários itens de uma vez.'
        ''
        'Com ele, a fornalha para de usar combustível e passa a precisar de &benergia&r. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o aumento de fábrica.'
    ); item = 'ironfurnaces:augment_factory' }
    @{ t = 'Fornalha geradora'; depois = 'Fábrica de fornalha'; opcional = $true; d = @(
        'O &eaumento gerador&r faz a fornalha queimar combustível para gerar &benergia&r, mas ela para de assar itens enquanto usar ele.'
        ''
        'Configure um lado como saída na tela da fornalha para puxar a &benergia&r. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o aumento gerador.'
    ); item = 'ironfurnaces:augment_generator' }
    @{ t = 'Copiador de ajustes'; depois = 'Aumentos'; opcional = $true; d = @(
        'O &ecopiador de ajustes&r copia os lados e os ajustes de uma fornalha para outra, sem refazer tudo.'
        ''
        'Objetivo: fazer o copiador de ajustes.'
    ); item = 'ironfurnaces:item_copy' }
) }
