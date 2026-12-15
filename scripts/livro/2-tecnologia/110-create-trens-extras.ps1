@{ t = 'Create: trens extras'; g = 'Tecnologia'; icone = 'createrailwaysnavigator:navigator'; sub = 'Navegador, painéis e terminal'; m = @(
    @{ t = 'Navegador'; marco = $true; sub = 'Create Railways Navigator'; d = @(
        'O &enavegador&r acha a rota de trem entre duas estações, com horários.'
        ''
        'Ele precisa de uma rede de trilhos pronta: veja o capítulo de trens.'
        ''
        'Objetivo: fazer o navegador.'
    ); item = 'createrailwaysnavigator:navigator'; p = 'create:brass_ingot'; n = 4 }
    @{ t = '> Create 5'; link = 'Create 5: trens > Trilhos'; depois = 'Navegador' }
    @{ t = 'Relógio de estação'; depois = 'Navegador'; d = @(
        'O &erelógio de estação&r mostra a hora atual na sua estação.'
        ''
        'Clique nele com o botão direito para ver a hora acima da barra de itens.'
        ''
        'Objetivo: fazer o relógio de estação.'
    ); item = 'createrailwaysnavigator:train_station_clock' }
    @{ t = 'Painel avançado'; depois = 'Relógio de estação'; opcional = $true; d = @(
        'Monte um painel de partidas melhor que o comum para mostrar informações dos trens e das estações.'
        ''
        'Ligue o painel a uma &eestação&r usando um &elink de display&r e clique nele com a &echave inglesa&r para configurar.'
        ''
        'Objetivo: fazer o painel avançado.'
    ); item = 'createrailwaysnavigator:advanced_display' }
    @{ t = 'Terminal no trem'; depois = 'Navegador'; opcional = $true; mod = @('create-contraption-terminals'); sub = 'Contraption Terminals'; d = @(
        'O terminal do &eTom''s Storage&r funciona dentro de trens e máquinas que andam.'
        ''
        'Objetivo: usar um terminal dentro de um trem e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Plataforma de metrô'; depois = 'Navegador'; marco = $true; sub = 'Bells e Whistles'; d = @(
        'Peças para deixar trens e estações mais bonitos. Comece pela &eplataforma de estação&r.'
        ''
        'Objetivo: fazer 1 plataforma de estação.'
    ); item = 'bellsandwhistles:station_platform'; p = 'create:andesite_alloy'; n = 4 }
    @{ t = 'Farol'; depois = 'Plataforma de metrô'; d = @(
        'O &efarol&r vai na frente do trem.'
        ''
        'Objetivo: fazer 1 farol.'
    ); item = 'bellsandwhistles:headlight' }
    @{ t = 'Degrau de porta'; depois = 'Plataforma de metrô'; d = @(
        'O &edegrau&r ajuda a subir no vagão.'
        ''
        'Objetivo: fazer 1 degrau de porta de andesito.'
    ); item = 'bellsandwhistles:andesite_door_step' }
    @{ t = 'Barra de apoio'; depois = 'Plataforma de metrô'; d = @(
        'As &ebarras de apoio&r vão nas paredes do vagão.'
        ''
        'Objetivo: fazer 1 barra de apoio de andesito.'
    ); item = 'bellsandwhistles:andesite_grab_rails' }
    @{ t = 'Limpa-trilhos'; depois = 'Plataforma de metrô'; d = @(
        'O &elimpa-trilhos&r é a peça da frente da locomotiva.'
        ''
        'Objetivo: fazer 1 limpa-trilhos de metal.'
    ); item = 'bellsandwhistles:metal_pilot' }
) }
