@{ t = 'Create: Connected'; g = 'Tecnologia'; icone = 'create_connected:kinetic_battery'; sub = 'Create Connected: as peças que faltam'; m = @(
    @{ t = 'Bateria cinética'; marco = $true; sub = 'Guardar giro'; d = @(
        'O &eCreate Connected&r traz peças que faltam no Create. A &ebateria cinética&r guarda giro e solta quando você precisa.'
        ''
        'Objetivo: fazer a bateria cinética.'
    ); item = 'create_connected:kinetic_battery' }
    @{ t = 'Freio'; depois = 'Bateria cinética'; d = @(
        'O &efreio&r segura o giro de uma máquina quando recebe redstone.'
        ''
        'Objetivo: fazer o freio.'
    ); item = 'create_connected:brake' }
    @{ t = 'Embreagem de sobrecarga'; depois = 'Bateria cinética'; d = @(
        'A &eembreagem de sobrecarga&r protege a rede: ela desliga quando a força passa do limite.'
        ''
        'Objetivo: fazer a embreagem de sobrecarga.'
    ); item = 'create_connected:overstress_clutch' }
    @{ t = 'Caixa de 6 lados'; depois = 'Bateria cinética'; d = @(
        'A &ecaixa de engrenagens de 6 lados&r leva o giro para todas as direções ao mesmo tempo.'
        ''
        'Objetivo: fazer a caixa de 6 lados.'
    ); item = 'create_connected:six_way_gearbox' }
    @{ t = 'Guardar muito'; depois = 'Bateria cinética'; marco = $true; sub = 'Silo e vaso'; d = @(
        'O &esilo&r guarda muito item, empilhando em altura. O &evaso de fluido&r faz o mesmo com líquidos.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o silo de itens.'
    ); item = 'create_connected:item_silo' }
    @{ t = 'Vaso de fluido'; depois = 'Guardar muito'; opcional = $true; d = @(
        'O &evaso de fluido&r guarda líquidos em grande quantidade.'
        ''
        'Objetivo: fazer o vaso de fluido.'
    ); item = 'create_connected:fluid_vessel' }
    @{ t = 'Controle sem fio'; depois = 'Guardar muito'; marco = $true; sub = 'Alavanca ligada'; d = @(
        'A &ealavanca ligada&r funciona sem fio, como a ligação de redstone do Create: ela liga e desliga o que estiver na mesma frequência.'
        ''
        'Aperte &eR&r no item para ver como fazer. Clique em &aConcluir&r.'
    ) }
    @{ t = '> Create 6'; link = 'Create 6: logística > Ligação de redstone'; depois = 'Controle sem fio' }
) }
