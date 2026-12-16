@{ t = 'Utilidades 1: mineração e ajudas'; g = 'Começo'; icone = 'ironfurnaces:iron_furnace'; sub = 'Ferramentas e truques que facilitam a vida'; m = @(
    @{ t = 'Netherite melhor'; marco = $true; p = 'minecraft:netherite_ingot'; depois = 'Minerar e magia > Minerar em bloco'; sub = 'Advanced Netherite'; d = @(
        'O &eAdvanced Netherite&r tem lingotes de netherita melhorados, cada um com ferramentas e armaduras próprias.'
        ''
        'Os degraus seguem uma ordem: netherita, ferro, ouro, esmeralda e diamante. Aperte &eR&r no lingote para ver a receita e &eU&r para ver o uso.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Lingote de netherita com ferro'; depois = 'Netherite melhor'; d = @(
        'Este é o primeiro degrau. A receita é sem forma na bancada de trabalho: um lingote de netherita e 4 lingotes de ferro.'
        ''
        'Aperte &eR&r no lingote para ver a receita.'
        ''
        'Objetivo: fazer o Lingote de Netherita-Ferro.'
    ); item = 'advancednetherite:netherite_iron_ingot'; p = 'minecraft:diamond'; n = 4 }
    @{ t = 'Lingote de netherita com diamante'; depois = 'Lingote de netherita com ferro'; opcional = $true; d = @(
        'O último degrau usa o lingote do degrau anterior (esmeralda) e 4 diamantes, sem forma na bancada de trabalho. Os degraus do meio (ouro e esmeralda) seguem a mesma ideia, com 4 itens do material.'
        ''
        'Objetivo: fazer o Lingote de Netherita-Diamante.'
    ); item = 'advancednetherite:netherite_diamond_ingot' }
    @{ t = 'Picareta de netherita com diamante'; depois = 'Lingote de netherita com diamante'; opcional = $true; sacola = 'epica'; d = @(
        'Uma das picaretas mais fortes do jogo. Faça na &eBancada de Ferraria&r: o molde de netherita, a picareta do degrau anterior (esmeralda) e o Lingote de Netherita-Diamante.'
        ''
        'Projeto para o fim. Aperte &eR&r na picareta para ver.'
        ''
        'Objetivo: fazer a Picareta de Netherita-Diamante.'
    ); item = 'advancednetherite:netherite_diamond_pickaxe' }
) }
