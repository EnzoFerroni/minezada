@{ t = 'Utilidades 2: trocas, vilas e música'; g = 'Começo'; icone = 'barteringstation:bartering_station'; sub = 'Trocas, vilas, troféus, tabaco e música'; m = @(
    @{ t = 'Posto de troca'; marco = $true; p = 'minecraft:hopper'; n = 2; sub = 'Bartering Station'; d = @(
        'A &eEstação de Trocas&r (Bartering Station) faz a troca de ouro com os &epiglins&r por perto, sem você precisar ficar parado. A tela diz quantos piglins ela achou.'
        ''
        'Receita: 2 lingotes de ouro e 4 tábuas. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer a Estação de Trocas.'
    ); item = 'barteringstation:bartering_station' }
    @{ t = 'Ouro na troca'; depois = 'Posto de troca'; mod = @('bartering-station'); d = @(
        'Ponha &elingotes de ouro&r na estação com um piglin por perto e pegue o que ele dá em troca.'
        ''
        'Objetivo: 16 lingotes de ouro.'
    ); item = 'minecraft:gold_ingot'; q = 16 }
    @{ t = 'Troca automática'; depois = 'Ouro na troca'; opcional = $true; mod = @('bartering-station'); d = @(
        'Ligue funis na estação: um para pôr ouro e outro para tirar os itens que o piglin dá em troca.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Portal gun'; depois = 'Minerar e magia > Minerar em bloco'; opcional = $true; sub = 'Aperture Innovations'; d = @(
        'A &ePortal Gun&r do jogo Portal: atire dois portais e atravesse de um para o outro.'
        ''
        'Ela usa energia: a dica do item mostra &eEnergy&r. Receita: estrela do Nether, lingote de netherita, olho do Ender, fragmentos de ametista e lingotes de ferro. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer a Portal Gun.'
    ); item = 'aperture_innovations:portal_gun' }
    @{ t = 'Botas de queda longa'; depois = 'Portal gun'; d = @(
        'As &eBotas de Queda Longa&r evitam o dano de queda e também usam energia. Combinam com a Portal Gun.'
        ''
        'Receita: botas de netherita, 2 blocos de ferro, 2 lingotes de ferro e 2 lãs pretas. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer as Botas de Queda Longa.'
    ); item = 'aperture_innovations:long_fall_boots' }
) }
