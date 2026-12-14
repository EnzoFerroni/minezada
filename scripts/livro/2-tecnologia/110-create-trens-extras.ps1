@{ t = 'Create: trens extras'; g = 'Tecnologia'; icone = 'createrailwaysnavigator:navigator'; sub = 'Navegador, painéis e terminal'; m = @(
    @{ t = 'Navegador'; marco = $true; sub = 'Create Railways Navigator'; d = @(
        'O &enavegador&r acha a rota de trem entre duas estações, com horários.'
        ''
        'Ele precisa de uma rede de trilhos pronta: veja o capítulo de trens.'
        ''
        'Objetivo: fazer o navegador.'
    ); item = 'createrailwaysnavigator:navigator' }
    @{ t = '> Create 5'; link = 'Create 5: trens > Trilhos'; depois = 'Navegador' }
    @{ t = 'Relógio de estação'; depois = 'Navegador'; d = @(
        'O &erelógio de estação&r mostra os horários e destinos dos trens.'
        ''
        'Objetivo: fazer o relógio de estação.'
    ); item = 'createrailwaysnavigator:train_station_clock' }
    @{ t = 'Painel avançado'; depois = 'Relógio de estação'; opcional = $true; d = @(
        'Monte um painel de partidas igual ao de estação de verdade.'
        ''
        'Objetivo: fazer o painel avançado.'
    ); item = 'createrailwaysnavigator:advanced_display' }
    @{ t = 'Terminal no trem'; depois = 'Navegador'; opcional = $true; mod = @('create-contraption-terminals'); sub = 'Contraption Terminals'; d = @(
        'O terminal do &eTom''s Storage&r funciona dentro de trens e máquinas que andam.'
        ''
        'Objetivo: usar um terminal dentro de um trem e clicar em &aConcluir&r.'
    ) }
) }
