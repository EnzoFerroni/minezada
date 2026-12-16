@{ t = 'Mekanism 4: fusão'; g = 'Era do Nether'; era = 4; icone = 'mekanismgenerators:fission_reactor_casing'; sub = 'Geração avançada com gás, turbinas a vapor e reatores nucleares'; m = @(
    @{ t = 'Gerador a gás'; id = 'Mekanism 4: geradores > Gerador a gás'; marco = $true; item = 'mekanismgenerators:gas_burning_generator'; depois = ''; sub = 'Hidrogênio ou etileno'; d = @(
        'O &egerador a gás&r queima hidrogênio, vindo do separador eletrolítico, ou etileno, que rende muito mais energia.'
        ''
        '&cCuidado: separar água gasta mais energia do que o hidrogênio devolve.&r Para fazer etileno, use a &ecâmara de reação pressurizada&r (aperte &eR&r no etileno).'
        ''
        'Objetivo: fazer o gerador a gás.'
    ); p = 'mekanism:ingot_steel'; n = 4 }
    @{ t = 'Caldeira'; id = 'Mekanism 4: geradores > Caldeira'; item = 'mekanism:boiler_casing'; depois = 'Gerador a gás'; d = @(
        'A &ecaldeira&r esquenta água para gerar vapor para a turbina. Ela usa carcaça, válvula, elementos de superaquecimento e uma camada fechada de &edispersor de pressão&r (aperte &eR&r nos blocos).'
        ''
        'Para aquecer a água, ligue um &eaquecedor resistivo&r com &econdutor termodinâmico&r em uma válvula da caldeira junto com a água.'
        ''
        'Objetivo: fazer a carcaça da caldeira.'
    ) }
    @{ t = 'Turbina industrial'; id = 'Mekanism 4: geradores > Turbina industrial'; marco = $true; item = 'mekanismgenerators:turbine_casing'; depois = 'Caldeira'; sub = 'Vapor vira energia'; d = @(
        '{image:mekanismgenerators:textures/block/turbine_casing.png width:32 height:32 align:center}'
        ''
        'A &eturbina industrial&r é uma estrutura grande de blocos que gira com vapor e produz muita energia. Aperte &eR&r no bloco para abrir a receita.'
        ''
        'Use também a &eválvula da turbina&r, para o vapor entrar e a energia sair pelo cabo, e o &erespiro da turbina&r, que solta o vapor usado.'
        ''
        'Objetivo: fazer a carcaça da turbina.'
    ); p = 'mekanism:ingot_steel'; n = 4 }
    @{ t = 'Pás da turbina'; id = 'Mekanism 4: geradores > Pás da turbina'; item = 'mekanismgenerators:turbine_blade'; q = 4; depois = 'Turbina industrial'; d = @(
        'No centro da turbina sobe o &erotor&r, o eixo que sustenta tudo. O &ecomplexo rotacional&r prende as &epás&r nesse rotor, no meio da estrutura.'
        ''
        'É nas &epás&r que o vapor empurra para girar a turbina. Quanto mais pás você colocar, mais energia ela gera.'
        ''
        'Objetivo: 4 pás da turbina.'
    ) }
    @{ t = 'Bobina eletromagnética'; id = 'Mekanism 4: geradores > Bobina eletromagnética'; item = 'mekanismgenerators:electromagnetic_coil'; q = 4; depois = 'Pás da turbina'; d = @(
        'Depois de montar o rotor e as pás, você precisa converter o movimento em energia dentro da turbina.'
        ''
        'A &ebobina eletromagnética&r fica ao redor do rotor e transforma todo esse giro em energia.'
        ''
        'Objetivo: 4 bobinas eletromagnéticas.'
    ) }
    @{ t = 'Condensador saturante'; id = 'Mekanism 4: geradores > Condensador saturante'; item = 'mekanismgenerators:saturating_condenser'; depois = 'Bobina eletromagnética'; d = @(
        'Em vez de perder todo o vapor que sai da turbina, você pode reaproveitar o líquido no circuito.'
        ''
        'O &econdensador saturante&r transforma o vapor já usado de volta em água, pronta para retornar à caldeira.'
        ''
        'Objetivo: fazer o condensador saturante.'
    ) }
    @{ t = 'Energia nuclear'; id = 'Mekanism 5: reatores > Energia nuclear'; marco = $true; mod = 'mekanism'; depois = ''; sub = 'Leia antes'; d = @(
        'Os reatores geram muito mais energia do que qualquer outro gerador, mas exigem cuidado. Um reator de fissão que esquenta demais &cexplode e deixa radiação&r.'
        ''
        'Monte a estrutura sempre com o JEI aberto, ligue o &eadaptador lógico&r para proteção e só depois coloque combustível.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'mekanism:ingot_steel'; n = 4 }
    @{ t = 'Reator de fissão'; id = 'Mekanism 5: reatores > Reator de fissão'; marco = $true; item = 'mekanismgenerators:fission_reactor_casing'; depois = 'Energia nuclear'; sub = 'Esquenta água em vapor'; d = @(
        '{image:mekanismgenerators:textures/block/fission_reactor_casing.png width:32 height:32 align:center}'
        ''
        'O &ereator de fissão&r queima combustível nuclear e esquenta água até virar vapor para a turbina. Comece pela &ecarcaça&r e aperte &eR&r nela para ver o formato.'
        ''
        'Coloque a &eporta&r com o modo escolhido no &econfigurador&r (água, combustível, vapor e resíduo) e use &evidro do reator&r nas paredes para enxergar por dentro.'
        ''
        'Objetivo: fazer a carcaça do reator de fissão.'
    ); p = 'mekanism:alloy_reinforced'; n = 1 }
    @{ t = 'Adaptador lógico'; id = 'Mekanism 5: reatores > Adaptador lógico'; item = 'mekanismgenerators:fission_reactor_logic_adapter'; depois = 'Reator de fissão'; d = @(
        'O &eadaptador lógico&r liga o reator à redstone. Um adaptador sozinho não desliga o reator quando ele esquenta.'
        ''
        '&cSegurança primeiro: faça antes do combustível.&r Use dois adaptadores, um em &eAtivação&r e outro em &eTemperatura&r, ligados por uma &etocha de redstone&r para cortar o sinal no calor.'
        ''
        'Objetivo: fazer o adaptador lógico do reator de fissão.'
    ) }
    @{ t = 'Combustível nuclear'; id = 'Mekanism 5: reatores > Combustível nuclear'; item = 'mekanismgenerators:fission_fuel_assembly'; depois = 'Adaptador lógico'; d = @(
        'O &econjunto de combustível&r vai no centro do reator e leva o combustível, mas só coloque depois de conferir tudo.'
        ''
        'Em cima de cada coluna vai o &econjunto de barras de controle&r, nunca entre blocos de combustível. Controle o calor pela &etaxa de queima&r no painel do reator.'
        ''
        'Objetivo: fazer o conjunto de combustível de fissão.'
    ) }
    @{ t = 'Reator de fusão'; id = 'Mekanism 5: reatores > Reator de fusão'; marco = $true; opcional = $true; item = 'mekanismgenerators:fusion_reactor_controller'; sacola = 'epica'; depois = 'Combustível nuclear'; sub = 'O fim da energia'; d = @(
        '{image:mekanismgenerators:textures/block/reactor_controller.png width:32 height:32 align:center}'
        ''
        'O &ereator de fusão&r usa deutério e trítio para gerar a maior quantidade de energia do Mekanism. É um projeto avançado para o fim do jogo.'
        ''
        'Para funcionar, a estrutura precisa de uma moldura própria, de uma matriz de foco para o laser e de um laser forte.'
        ''
        'Objetivo: fazer o controlador do reator de fusão.'
    ); p = 'minecraft:redstone_block'; n = 2 }
    @{ t = 'Laser'; id = 'Mekanism 5: reatores > Laser'; opcional = $true; item = 'mekanism:laser'; depois = 'Reator de fusão'; d = @(
        'O reator de fusão não começa a reação sozinho e precisa de muito calor inicial para acender o combustível.'
        ''
        'O &elaser&r aquece o combustível da fusão até iniciar a reação, mas consome muita energia de uma vez.'
        ''
        'Objetivo: fazer um laser.'
    ) }
    @{ t = 'Hohlraum'; id = 'Mekanism 5: reatores > Hohlraum'; opcional = $true; item = 'mekanismgenerators:hohlraum'; depois = 'Laser'; d = @(
        'O &ehohlraum&r é a cápsula que o laser acende para dar a partida no reator de fusão. Se estiver vazio, o reator não liga.'
        ''
        'Misture deutério e trítio no &einfusor químico&r para fazer combustível D-T e encha o hohlraum antes de pôr no controlador (aperte &eR&r no combustível D-T).'
        ''
        'Objetivo: fazer o hohlraum.'
    ) }
) }
