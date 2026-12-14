@{ t = 'Create: decoração'; g = 'Tecnologia'; icone = 'copycats:copycat_slope'; sub = 'Copycats+, Create Deco e Interiors'; m = @(
    @{ t = 'Blocos que copiam'; marco = $true; sub = 'Copycats+'; d = @(
        'Os blocos &ecopycat&r copiam a textura de qualquer bloco. Segure o bloco que você quer copiar e clique com o botão direito no copycat.'
        ''
        'Dá para ter degraus, rampas, portas e cercas de qualquer material.'
        ''
        'Objetivo: 4 rampas copycat.'
    ); item = 'copycats:copycat_slope'; q = 4 }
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
    ); item = 'createdeco:andesite_catwalk'; q = 8 }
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
        'O Interiors traz cadeiras e sofás no estilo do Create. Funcionam também dentro de trens.'
        ''
        'Objetivo: fazer uma cadeira de alga.'
    ); item = 'interiors:kelp_chair' }
    @{ t = 'Mesa de parede'; depois = 'Cadeiras'; opcional = $true; d = @(
        'A &emesa de parede&r ocupa pouco espaço e serve de apoio na cozinha ou na sala.'
        ''
        'Objetivo: fazer uma mesa de parede.'
    ); item = 'interiors:wall_mounted_table' }
) }
