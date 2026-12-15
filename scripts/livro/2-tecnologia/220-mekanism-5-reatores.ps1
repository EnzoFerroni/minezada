@{ t = 'Mekanism 5: reatores'; g = 'Tecnologia'; icone = 'mekanismgenerators:fission_reactor_casing'; sub = 'Energia nuclear, com muito cuidado'; m = @(
    @{ t = 'Energia nuclear'; marco = $true; sub = 'Leia antes'; mod = 'mekanism'; d = @(
        'Os reatores fazem muito mais &benergia&r que qualquer outro gerador, mas são perigosos. Um reator de fissão que esquenta demais &cexplode e deixa radiação&r.'
        ''
        'Monte sempre com o JEI aberto, ligue o &eadaptador lógico&r e só então ponha combustível.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'mekanism:ingot_steel'; n = 4 }
    @{ t = 'Reator de fissão'; depois = 'Energia nuclear'; marco = $true; sub = 'Esquenta água em vapor'; d = @(
        '{image:mekanismgenerators:textures/block/fission_reactor_casing.png width:32 height:32 align:center}'
        'O &ereator de fissão&r queima combustível nuclear e esquenta &bágua&r até virar &bvapor&r para a turbina.'
        ''
        'A estrutura começa pela &ecarcaça&r. Aperte &eR&r no bloco para ver o formato.'
        ''
        'Objetivo: fazer a carcaça do reator de fissão.'
    ); item = 'mekanismgenerators:fission_reactor_casing'; p = 'mekanism:alloy_reinforced'; n = 1 }
    @{ t = 'Porta do reator'; depois = 'Reator de fissão'; d = @(
        'A &eporta&r deixa entrar combustível e água e sair vapor e resíduo. Use o configurador para escolher o modo de cada porta.'
        ''
        'Objetivo: fazer a porta do reator de fissão.'
    ); item = 'mekanismgenerators:fission_reactor_port' }
    @{ t = 'Vidro do reator'; depois = 'Porta do reator'; d = @(
        'O &evidro do reator&r deixa você ver por dentro e vale como parede da estrutura.'
        ''
        'Objetivo: fazer o vidro do reator.'
    ); item = 'mekanismgenerators:reactor_glass' }
    @{ t = 'Adaptador lógico'; depois = 'Vidro do reator'; d = @(
        'O &eadaptador lógico&r liga o reator à redstone. Um adaptador sozinho não desliga o reator ao esquentar.'
        ''
        'Use dois adaptadores: um no modo &eAtivação&r e outro em &eTemperatura&r, ligado por uma tocha de redstone para cortar o sinal se esquentar demais.'
        ''
        'Segurança primeiro: faça antes do combustível.'
        ''
        'Objetivo: fazer o adaptador lógico do reator de fissão.'
    ); item = 'mekanismgenerators:fission_reactor_logic_adapter' }
    @{ t = 'Barras de controle'; depois = 'Adaptador lógico'; d = @(
        'O &econjunto de barras de controle&r fica sempre no topo de cada coluna de combustível, nunca entre blocos de combustível.'
        ''
        'Você controla o calor pela &etaxa de queima&r no painel do reator.'
        ''
        'Objetivo: fazer o conjunto de barras de controle.'
    ); item = 'mekanismgenerators:control_rod_assembly' }
    @{ t = 'Combustível nuclear'; depois = 'Barras de controle'; d = @(
        'O &econjunto de combustível&r vai no centro do reator e leva o combustível. Só coloque depois de conferir tudo.'
        ''
        'Objetivo: fazer o conjunto de combustível de fissão.'
    ); item = 'mekanismgenerators:fission_fuel_assembly' }
    @{ t = 'Reator de fusão'; sacola = 'epica'; depois = 'Combustível nuclear'; marco = $true; opcional = $true; sub = 'O fim da energia'; d = @(
        '{image:mekanismgenerators:textures/block/reactor_controller.png width:32 height:32 align:center}'
        'O &ereator de fusão&r usa &bdeutério&r e &btrítio&r e é a maior fonte de &benergia&r do Mekanism. Projeto para o fim do jogo.'
        ''
        'Ele precisa de uma moldura, de uma matriz de foco para o laser e de um laser forte.'
        ''
        'Objetivo: fazer o controlador do reator de fusão.'
    ); item = 'mekanismgenerators:fusion_reactor_controller'; p = 'minecraft:redstone_block'; n = 2 }
    @{ t = 'Laser'; depois = 'Reator de fusão'; opcional = $true; d = @(
        'O &elaser&r aquece o combustível da fusão até começar a reação. Gasta muita &benergia&r de uma vez.'
        ''
        'Objetivo: fazer um laser.'
    ); item = 'mekanism:laser' }
    @{ t = 'Hohlraum'; depois = 'Laser'; opcional = $true; d = @(
        'O &ehohlraum&r é a cápsula que o laser acende para dar a partida no reator de fusão. Vazio ele não liga o reator.'
        ''
        'Misture &bdeutério&r e &btrítio&r no &einfusor químico&r para fazer &bcombustível D-T&r e encha o hohlraum antes de pôr no controlador (aperte &eR&r no combustível D-T).'
        ''
        'Objetivo: fazer o hohlraum.'
    ); item = 'mekanismgenerators:hohlraum' }
) }
