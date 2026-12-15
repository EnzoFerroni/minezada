@{ t = 'Create: Aeronautics'; g = 'Tecnologia'; icone = 'create:white_sail'; sub = 'Dirigíveis, aviões, barcos e carros'; m = @(
    @{ t = 'Dirigíveis'; marco = $true; mod = @('create-aeronautics'); sub = 'Create Aeronautics'; d = @(
        'Com o &eAeronautics&r, construções do Create &avoam&r: dirigíveis, aviões, barcos e carros.'
        ''
        'Você monta o veículo com blocos e ele anda sozinho, do jeito do Create.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'create:white_sail'; n = 4 }
    @{ t = '> Create 1'; link = 'Create 1: o básico > O que é o Create'; depois = 'Dirigíveis' }
    @{ t = 'Blocos novos'; depois = 'Dirigíveis'; mod = @('create-aeronautics'); d = @(
        'Procure os blocos do Aeronautics no JEI (&eR&r no item) e veja o Ponder (&eW&r) de cada um.'
        ''
        'Objetivo: abrir o Ponder de um bloco do Aeronautics e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Primeiro veículo'; depois = 'Blocos novos'; mod = @('create-aeronautics'); d = @(
        'Monte um veículo pequeno seguindo o Ponder. Teste em campo aberto, longe de construções.'
        ''
        'Objetivo: montar o primeiro veículo e clicar em &aConcluir&r.'
    ) }
) }
