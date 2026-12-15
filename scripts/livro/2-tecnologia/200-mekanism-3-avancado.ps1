@{ t = 'Mekanism 3: avançado'; g = 'Tecnologia'; icone = 'mekanism:digital_miner'; sub = 'Mineradora, teletransporte e armadura'; m = @(
    @{ t = 'Circuito avançado'; marco = $true; sub = 'Comece por aqui'; d = @(
        '{image:mekanism:textures/item/advanced_control_circuit.png width:32 height:32 align:center}'
        'Os &ecircuitos de controle&r têm quatro níveis: básico, &eavançado&r, &eelite&r e &esupremo&r. Cada um pede uma liga melhor e abre máquinas mais fortes.'
        ''
        'O avançado é o primeiro deste capítulo.'
        ''
        'Objetivo: 2 circuitos avançados.'
    ); item = 'mekanism:advanced_control_circuit'; q = 2; p = 'mekanism:alloy_infused'; n = 2 }
    @{ t = 'Liga reforçada'; depois = 'Circuito avançado'; d = @(
        'Diamante comum não entra direto no infusor metalúrgico: triture o &ediamante&r em pó (ou faça &ediamante enriquecido&r na câmara de enriquecimento para render 8x mais).'
        ''
        'Coloque no espaço de material do infusor com a &eliga infundida&r para fazer &eliga reforçada&r.'
        ''
        'Objetivo: 4 ligas reforçadas.'
    ); item = 'mekanism:alloy_reinforced'; q = 4 }
    @{ t = 'Classificador logístico'; depois = 'Circuito avançado'; d = @(
        'O &eclassificador logístico&r tira de um baú só os itens que você filtrar e coloca nos transportadores.'
        ''
        'Ele fecha a automação da mineradora: tudo cai no baú e só o que você quer segue adiante.'
        ''
        'Objetivo: fazer um classificador logístico.'
    ); item = 'mekanism:logistical_sorter' }
    @{ t = 'Circuito de elite'; depois = 'Liga reforçada'; d = @(
        'O &ecircuito de elite&r usa a liga reforçada e entra nas máquinas de nível mais alto.'
        ''
        'Objetivo: 2 circuitos de elite.'
    ); item = 'mekanism:elite_control_circuit'; q = 2 }
    @{ t = 'Liga atômica'; depois = 'Circuito de elite'; d = @(
        'No infusor metalúrgico, a &eliga reforçada&r com &epó de obsidiana refinada&r (ou &eobsidiana enriquecida&r, que rende 8x mais) vira &eliga atômica&r, para as coisas mais fortes.'
        ''
        'O lingote de obsidiana refinada não entra no infusor. Aperte &eR&r no pó de obsidiana refinada para ver como fazer.'
        ''
        'Objetivo: 4 ligas atômicas.'
    ); item = 'mekanism:alloy_atomic'; q = 4 }
    @{ t = 'Mineradora digital'; depois = @('Liga atômica', 'Classificador logístico'); marco = $true; sub = 'Minera sozinha'; d = @(
        'A &emineradora digital&r quebra sozinha uma área grande e gasta muita &benergia&r.'
        ''
        'Abra &eConfigurar&r, crie um &eNovo Filtro&r de &eMarcação&r (como &ec:ores&r), ative &eEjetar&r com um baú atrás dela e clique em &eIniciar&r.'
        ''
        'Objetivo: fazer a mineradora digital.'
    ); item = 'mekanism:digital_miner'; p = 'mekanism:basic_universal_cable'; n = 8 }
    @{ t = 'Teletransporte'; depois = 'Liga atômica'; marco = $true; sub = 'Entre bases'; d = @(
        'O &eteletransportador&r leva você de uma base para outra. Ligue o bloco com &benergia&r e monte em volta uma moldura com 9 blocos de &eEstrutura do Teletransportador&r (aperte &eR&r nela para ver a receita).'
        ''
        'Dê a mesma &efrequência&r aos dois lados.'
        ''
        'Objetivo: fazer o teletransportador.'
    ); item = 'mekanism:teleporter'; p = 'minecraft:ender_pearl'; n = 2 }
    @{ t = 'Teletransportador portátil'; depois = 'Teletransporte'; d = @(
        'O &eteletransportador portátil&r cabe no bolso e leva você para um teletransportador da mesma frequência.'
        ''
        'Objetivo: fazer o teletransportador portátil.'
    ); item = 'mekanism:portable_teleporter' }
    @{ t = 'Circuito supremo'; depois = 'Liga atômica'; d = @(
        'O &ecircuito supremo&r é o último nível e usa a liga atômica.'
        ''
        'Objetivo: 2 circuitos supremos.'
    ); item = 'mekanism:ultimate_control_circuit'; q = 2 }
    @{ t = 'Armazenamento QIO'; depois = 'Circuito supremo'; marco = $true; sub = 'Armazém gigante'; d = @(
        '{image:mekanism:textures/block/qio_drive_array/front.png width:48 height:48 align:center}'
        'O &eQIO&r guarda itens em discos e mostra tudo em um painel, até de longe. Tudo começa pela &ematriz de discos&r.'
        ''
        'Objetivo: fazer a matriz de discos QIO.'
    ); item = 'mekanism:qio_drive_array'; p = 'minecraft:glass_pane'; n = 4 }
    @{ t = 'Painel QIO'; depois = 'Armazenamento QIO'; d = @(
        'O &epainel QIO&r mostra tudo que está nos discos, como um baú gigante com busca. Dê a ele a mesma frequência da matriz.'
        ''
        'Objetivo: fazer o painel QIO.'
    ); item = 'mekanism:qio_dashboard' }
    @{ t = 'MekaSuit'; sacola = 'epica'; depois = 'Circuito supremo'; marco = $true; opcional = $true; sub = 'O fim do Mekanism'; d = @(
        '{image:mekanism:textures/item/mekasuit_helmet.png width:32 height:32 align:center}'
        'A &eMekaSuit&r é a armadura mais forte do Mekanism, com módulos como voar e visão noturna. Gasta muita &benergia&r.'
        ''
        'É projeto para o fim do jogo. Aperte &eR&r no capacete para ver o que ele pede.'
        ''
        'Objetivo: fazer o capacete da MekaSuit.'
    ); item = 'mekanism:mekasuit_helmet'; p = 'mekanism:alloy_atomic'; n = 1 }
    @{ t = 'Desintegrador atômico'; depois = 'Liga atômica'; d = @(
        'O &edesintegrador atômico&r é picareta, pá, machado e espada em uma ferramenta só, movida a &benergia&r. Carregue no cubo de energia.'
        ''
        'Objetivo: fazer o desintegrador atômico.'
    ); item = 'mekanism:atomic_disassembler' }
    @{ t = 'Jetpack de hidrogênio'; depois = 'Desintegrador atômico'; d = @(
        'O &ejetpack&r voa com &bhidrogênio&r. Encha perto do separador eletrolítico e segure &eEspaço&r no ar para subir.'
        ''
        'Objetivo: fazer o jetpack.'
    ); item = 'mekanism:jetpack' }
    @{ t = 'Botas de corrida'; depois = 'Jetpack de hidrogênio'; opcional = $true; d = @(
        'As &ebotas de corrida&r (Free Runners) diminuem o dano de queda. Usam &benergia&r da própria bota.'
        ''
        'Objetivo: fazer as botas de corrida.'
    ); item = 'mekanism:free_runners' }
    @{ t = 'Matriz de indução'; depois = 'Circuito de elite'; marco = $true; sub = 'Bateria gigante'; d = @(
        'A &ematriz de indução&r é uma bateria enorme feita de blocos: carcaça, portas, células e provedores. Guarda muita &benergia&r para a base inteira.'
        ''
        'Monte com o JEI aberto: aperte &eR&r na carcaça.'
        ''
        'Objetivo: fazer a carcaça da matriz de indução.'
    ); item = 'mekanism:induction_casing'; p = 'mekanism:ingot_steel'; n = 4 }
    @{ t = 'Célula de indução'; depois = 'Matriz de indução'; d = @(
        'A &ecélula de indução&r guarda a &benergia&r da matriz. Quanto mais células, mais ela guarda.'
        ''
        'Ela pede &epó de lítio&r, feito na &eplanta de evaporação térmica&r e no &ecristalizador químico&r (aperte &eR&r no pó de lítio).'
        ''
        'Objetivo: fazer a célula de indução básica.'
    ); item = 'mekanism:basic_induction_cell' }
    @{ t = 'Provedor de indução'; depois = 'Célula de indução'; d = @(
        'O &eprovedor de indução&r controla quanta &benergia&r sai da matriz por segundo. Quanto mais provedores, mais rápido ela entrega.'
        ''
        'Objetivo: fazer o provedor de indução básico.'
    ); item = 'mekanism:basic_induction_provider' }
) }
