@{ t = 'Create: Connected'; g = 'Tecnologia'; icone = 'create_connected:kinetic_battery'; sub = 'Create Connected: as peças que faltam'; m = @(
    @{ t = 'Bateria cinética'; marco = $true; sub = 'Guardar giro'; d = @(
        'O &eCreate Connected&r traz peças que faltam no Create. A &ebateria cinética&r carrega quando recebe giro sem redstone e solta esse giro quando recebe sinal de redstone.'
        ''
        'Aperte &eW&r no item para ver no Ponder e &eR&r para ver a receita.'
        ''
        'Objetivo: fazer a bateria cinética.'
    ); item = 'create_connected:kinetic_battery'; p = 'create:andesite_alloy'; n = 4 }
    @{ t = 'Freio'; depois = 'Bateria cinética'; d = @(
        'O &efreio&r gera uma carga imensa quando recebe redstone e trava toda a rede ligada a ele por sobrecarga.'
        ''
        'Se quiser parar só uma máquina, use a embreagem comum.'
        ''
        'Objetivo: fazer o freio.'
    ); item = 'create_connected:brake' }
    @{ t = 'Embreagem de sobrecarga'; depois = 'Bateria cinética'; d = @(
        'A &eembreagem de sobrecarga&r protege a rede: ela desliga quando a força passa do limite.'
        ''
        'Depois de aliviar a rede, clique nela com a &echave inglesa&r ou mande um pulso de redstone para religar.'
        ''
        'Objetivo: fazer a embreagem de sobrecarga.'
    ); item = 'create_connected:overstress_clutch' }
    @{ t = 'Caixa de 6 lados'; depois = 'Bateria cinética'; d = @(
        'A &ecaixa de engrenagens de 6 lados&r leva o giro para todas as direções ao mesmo tempo.'
        ''
        'Objetivo: fazer a caixa de 6 lados.'
    ); item = 'create_connected:six_way_gearbox' }
    @{ t = 'Guardar muito'; depois = 'Bateria cinética'; marco = $true; sub = 'Silo e vaso'; d = @(
        'O &esilo&r guarda muitos itens empilhando na vertical. Já o &evaso de fluido&r guarda líquidos na horizontal.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o silo de itens.'
    ); item = 'create_connected:item_silo'; p = 'create:copper_sheet'; n = 4 }
    @{ t = 'Vaso de fluido'; depois = 'Guardar muito'; opcional = $true; d = @(
        'O &evaso de fluido&r guarda líquidos em grande quantidade.'
        ''
        'Objetivo: fazer o vaso de fluido.'
    ); item = 'create_connected:fluid_vessel' }
    @{ t = 'Controle sem fio'; depois = 'Guardar muito'; marco = $true; sub = 'Alavanca ligada'; d = @(
        'Para ter uma &ealavanca ligada&r sem fio, faça o &etransmissor ligado&r (aperte &eR&r nele no JEI) e clique com o botão direito em uma alavanca ou botão colocado no mundo.'
        ''
        'Coloque dois itens nos encaixes para combinar a frequência com a &eligação de redstone&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:transmitter'; n = 1 }
    @{ t = '> Create 6'; link = 'Create 6: logística > Ligação de redstone'; depois = 'Controle sem fio' }
) }
