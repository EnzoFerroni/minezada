@{ t = 'Create: decoração'; g = 'Tecnologia'; icone = 'copycats:copycat_slope'; sub = 'Copycats+, Create Deco e Interiors'; m = @(
    @{ t = 'Blocos que copiam'; marco = $true; sub = 'Copycats+'; d = @(
        'Os blocos &ecopycat&r copiam a textura de qualquer bloco. Segure o bloco que você quer copiar e clique com o botão direito no copycat.'
        ''
        'Dá para ter degraus, rampas, portas e cercas de qualquer material.'
        ''
        'Objetivo: 4 rampas copycat.'
    ); item = 'copycats:copycat_slope'; q = 4; p = 'create:zinc_ingot'; n = 4 }
    @{ t = 'Porta que copia'; depois = 'Blocos que copiam'; d = @(
        'Portas e alçapões copycat ficam com a textura do bloco que você escolher.'
        ''
        'Objetivo: fazer uma porta copycat.'
    ); item = 'copycats:copycat_door' }
    @{ t = 'Cerca que copia'; depois = 'Porta que copia'; opcional = $true; d = @(
        'A &ecerca copycat&r combina com a parede ou a fachada da sua casa.'
        ''
        'Objetivo: fazer uma cerca copycat.'
    ); item = 'copycats:copycat_fence' }
    @{ t = 'Decoração industrial'; depois = 'Blocos que copiam'; marco = $true; sub = 'Create Deco'; d = @(
        'O Create Deco traz passarelas, grades, janelas e chapas no estilo do Create. Veja tudo no JEI.'
        ''
        'Objetivo: 8 passarelas de andesito.'
    ); item = 'createdeco:andesite_catwalk'; q = 8; p = 'create:brass_ingot'; n = 4 }
    @{ t = 'Grades e janelas'; depois = 'Decoração industrial'; d = @(
        'Grades de andesito e janelas de latão deixam a fábrica mais bonita.'
        ''
        'Objetivo: 4 janelas de latão.'
    ); item = 'createdeco:brass_window'; q = 4 }
    @{ t = 'Barras'; depois = 'Grades e janelas'; opcional = $true; d = @(
        'Barras de metal em vários materiais, para jaulas e cercas.'
        ''
        'Objetivo: 8 barras de andesito.'
    ); item = 'createdeco:andesite_bars'; q = 8 }
    @{ t = 'Cadeiras'; depois = 'Blocos que copiam'; marco = $true; sub = 'Interiors'; d = @(
        'O Interiors traz cadeiras, cadeiras de chão e almofadas no estilo do Create, sem sofás. Elas também prendem você dentro de trens.'
        ''
        'Aperte &eR&r em uma cadeira colorida para ver a receita.'
        ''
        'Objetivo: fazer uma cadeira de alga.'
    ); item = 'interiors:kelp_chair'; p = 'minecraft:white_wool'; n = 4 }
    @{ t = 'Cadeira de chão'; depois = 'Cadeiras'; opcional = $true; d = @(
        'A &ecadeira de chão&r é a versão baixa da cadeira, sem pés. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer 1 cadeira de chão branca.'
    ); item = 'interiors:white_floor_chair' }
) }
