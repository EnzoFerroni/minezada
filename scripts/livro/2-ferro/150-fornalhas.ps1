@{ t = 'Fornalhas'; g = 'Era do Ferro'; era = 2; icone = 'minecraft:furnace'; sub = 'Fornalhas rápidas, melhorias e aumentos'; m = @(
    @{ t = 'Fornalha de ferro'; marco = $true; item = 'ironfurnaces:iron_furnace'; depois = ''; sub = 'Iron Furnaces'; d = @(
        'As fornalhas do &eIron Furnaces&r cozinham e derretem mais rápido que a comum e sobem de nível: ferro, ouro, diamante e mais.'
        ''
        'A primeira é feita na bancada a partir de uma &efornalha comum&r. Aperte &eR&r no item para ver como fazer.'
        ''
        'Objetivo: fazer a fornalha de ferro.'
    ); p = 'minecraft:gold_ingot'; n = 8 }
    @{ t = 'Melhorar sem quebrar'; item = 'ironfurnaces:upgrade_gold'; depois = 'Fornalha de ferro'; d = @(
        'Em vez de fazer uma fornalha nova do zero, você pode melhorar a que já está no chão.'
        ''
        'Agache (segure &eShift&r e clique com o botão direito) com a &emelhoria&r na &efornalha de ferro&r colocada: ela sobe de nível sem perder o que está dentro.'
        ''
        'Objetivo: fazer a melhoria de ferro para ouro.'
    ) }
    @{ t = 'Fornalha de diamante'; marco = $true; opcional = $true; item = 'ironfurnaces:diamond_furnace'; depois = 'Melhorar sem quebrar'; sub = 'Alta velocidade'; d = @(
        'A &efornalha de diamante&r cozinha e derrete ainda mais rápido do que os níveis anteriores de ferro e ouro.'
        ''
        'Vale a pena quando você já tem muito material para cozinhar. Aperte &eR&r no item para ver como fazer.'
        ''
        'Objetivo: fazer a fornalha de diamante.'
    ); p = 'minecraft:emerald'; n = 8 }
    @{ t = 'Aumentos'; marco = $true; item = 'ironfurnaces:augment_speed'; depois = 'Fornalha de ferro'; sub = 'Poderes extras'; d = @(
        'Os &eaumentos&r são peças extras que dão funções especiais à fornalha, como mais velocidade, economia de combustível, alto-forno e defumador.'
        ''
        'Abra a fornalha e coloque o &eaumento de velocidade&r no espaço próprio dele na tela. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o aumento de velocidade.'
    ); p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Economia de combustível'; item = 'ironfurnaces:augment_fuel'; depois = 'Aumentos'; d = @(
        'O &eaumento de economia de combustível&r faz a fornalha gastar menos combustível para cozinhar e derreter a mesma quantidade de itens.'
        ''
        'Coloque esse aumento no espaço de aumentos na tela da fornalha quando quiser fazer seu combustível render mais.'
        ''
        'Objetivo: fazer o aumento de economia de combustível.'
    ) }
    @{ t = 'Alto-forno'; item = 'ironfurnaces:augment_blasting'; depois = 'Economia de combustível'; d = @(
        'O &eaumento de alto-forno&r transforma a fornalha para derreter minérios mais rápido, funcionando como o alto-forno comum do jogo.'
        ''
        'Basta encaixar o aumento no espaço próprio dele na tela da fornalha quando quiser focar em minérios.'
        ''
        'Objetivo: fazer o aumento de alto-forno.'
    ) }
    @{ t = 'Defumador'; opcional = $true; item = 'ironfurnaces:augment_smoking'; depois = 'Economia de combustível'; d = @(
        'O &eaumento de defumador&r faz a fornalha cozinhar alimentos mais rápido, funcionando como o defumador comum do jogo.'
        ''
        'Coloque o item no espaço de aumentos da fornalha quando você quiser preparar comida com mais rapidez.'
        ''
        'Objetivo: fazer o aumento de defumador.'
    ) }
    @{ t = 'Fábrica de fornalha'; item = 'ironfurnaces:augment_factory'; depois = 'Alto-forno'; d = @(
        'O &eaumento de fábrica&r muda a fornalha para cozinhar e derreter vários itens ao mesmo tempo.'
        ''
        'Com esse aumento instalado, a fornalha deixa de usar combustível e passa a precisar de &benergia&r para funcionar. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o aumento de fábrica.'
    ) }
    @{ t = 'Fornalha geradora'; opcional = $true; item = 'ironfurnaces:augment_generator'; depois = 'Fábrica de fornalha'; d = @(
        'O &eaumento gerador&r faz a fornalha queimar combustível para gerar &benergia&r, mas ela para de cozinhar itens enquanto estiver usando ele.'
        ''
        'Na tela da fornalha, configure um dos lados como saída para puxar a &benergia&r gerada. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o aumento gerador.'
    ) }
    @{ t = 'Fornalha de netherita'; marco = $true; opcional = $true; item = 'ironfurnaces:netherite_furnace'; sacola = 'epica'; depois = 'Fornalha de diamante'; sub = 'A mais rápida'; d = @(
        'A &efornalha de netherita&r é a mais rápida de todas e fecha a evolução das fornalhas.'
        ''
        'É um projeto opcional para quando você já tiver &enetherita&r sobrando. Aperte &eR&r no item para ver como fazer.'
        ''
        'Objetivo: fazer a fornalha de netherita.'
    ); p = 'minecraft:coal_block'; n = 4 }
) }
