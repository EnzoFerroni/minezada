@{ t = 'Create: blocos'; g = 'Era do Ferro'; era = 2; icone = 'create:andesite_casing'; sub = 'Blocos que copiam texturas, móveis e decoração industrial para suas construções.'; m = @(
    @{ t = 'Blocos que copiam'; id = 'Create: decoração > Blocos que copiam'; marco = $true; item = 'copycats:copycat_slope'; q = 4; depois = ''; sub = 'Copycats+'; d = @(
        'Os blocos &ecopycat&r copiam a textura de qualquer bloco. Segure o bloco desejado na mão e clique com o botão direito sobre o copycat para aplicar o visual.'
        ''
        'Assim você cria degraus, rampas, portas e cercas combinando com qualquer material da sua construção.'
        ''
        'Objetivo: 4 rampas copycat.'
    ); p = 'create:zinc_ingot'; n = 4 }
    @{ t = 'Porta que copia'; id = 'Create: decoração > Porta que copia'; item = 'copycats:copycat_door'; depois = 'Blocos que copiam'; d = @(
        'Portas e alçapões &ecopycat&r ficam com a textura do bloco que você escolher, mantendo o mesmo visual da sua construção.'
        ''
        'Para aplicar a textura, segure o bloco desejado e clique com o botão direito na porta.'
        ''
        'Objetivo: fazer uma porta copycat.'
    ) }
    @{ t = 'Cerca que copia'; id = 'Create: decoração > Cerca que copia'; opcional = $true; item = 'copycats:copycat_fence'; depois = 'Porta que copia'; d = @(
        'A &ecerca copycat&r copia a textura de outros blocos e ajuda a combinar com a parede ou a fachada da sua casa.'
        ''
        'Basta segurar o material que você quer usar e clicar com o botão direito sobre a cerca.'
        ''
        'Objetivo: fazer uma cerca copycat.'
    ) }
    @{ t = 'Cadeiras'; id = 'Create: decoração > Cadeiras'; marco = $true; item = 'interiors:kelp_chair'; depois = 'Blocos que copiam'; sub = 'Interiors'; d = @(
        'O Interiors traz &ecadeiras&r, &ecadeiras de chão&r e &ealmofadas&r no estilo do Create, sem sofás. Elas também prendem você dentro de trens.'
        ''
        'Aperte &eR&r em uma cadeira colorida para ver a receita.'
        ''
        'Objetivo: fazer uma cadeira de alga.'
    ); p = 'minecraft:white_wool'; n = 4 }
    @{ t = 'Cadeira de chão'; id = 'Create: decoração > Cadeira de chão'; opcional = $true; item = 'interiors:white_floor_chair'; depois = 'Cadeiras'; d = @(
        'A &ecadeira de chão&r é a versão baixa da cadeira do Interiors, sem pés, seguindo o estilo do Create.'
        ''
        'Aperte &eR&r no item para ver a receita antes de fazer a sua.'
        ''
        'Objetivo: fazer 1 cadeira de chão branca.'
    ) }
    @{ t = 'Decoração industrial'; id = 'Create: decoração > Decoração industrial'; marco = $true; item = 'createdeco:andesite_catwalk'; q = 8; depois = 'Blocos que copiam'; sub = 'Create Deco'; d = @(
        'O Create Deco adiciona &epassarelas&r, &egrades&r, &ejanelas&r e &echapas&r no estilo do Create para montar estruturas e áreas de fábrica.'
        ''
        'Você pode conferir todos os blocos e receitas do mod diretamente pelo &eJEI&r.'
        ''
        'Objetivo: 8 passarelas de andesito.'
    ); p = 'create:andesite_alloy'; n = 8 }
    @{ t = 'Grades e janelas'; id = 'Create: decoração > Grades e janelas'; opcional = $true; item = 'createdeco:brass_window'; q = 4; depois = 'Decoração industrial'; d = @(
        'As &egrades de andesito&r e as &ejanelas de latão&r do Create Deco deixam a sua fábrica mais bonita e bem acabada.'
        ''
        'Você pode conferir todas as variações e receitas disponíveis no &eJEI&r.'
        ''
        'O latão só vem depois do Nether. Objetivo: 4 janelas de latão.'
    ) }
    @{ t = 'Barras'; id = 'Create: decoração > Barras'; opcional = $true; item = 'createdeco:andesite_bars'; q = 8; depois = 'Decoração industrial'; d = @(
        'O Create Deco traz &ebarras de metal&r em vários materiais no estilo industrial, úteis para montar jaulas e cercas.'
        ''
        'Veja as opções disponíveis no &eJEI&r e faça a versão de andesito para este desafio.'
        ''
        'Objetivo: 8 barras de andesito.'
    ) }
    @{ t = 'Cinzel mecânico'; id = 'Create: viagem e motores > Cinzel mecânico'; marco = $true; item = 'rechiseledcreate:mechanical_chisel'; depois = 'Decoração industrial'; sub = 'Rechiseled: Create'; d = @(
        'O &ecinzel mecânico&r troca o desenho dos blocos sozinho, sem trabalho manual, funcionando direto em uma linha de produção.'
        ''
        'Ele automatiza o acabamento de blocos decorativos dentro do estilo do Create.'
        ''
        'Objetivo: fazer 1 cinzel mecânico.'
    ) }
) }
