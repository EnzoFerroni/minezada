@{ t = 'Mekanism 3: elite'; g = 'Era do Nether'; era = 4; icone = 'mekanism:digital_miner'; sub = 'Circuitos, ligas e máquinas de elite'; m = @(
    @{ t = 'Circuito avançado'; id = 'Mekanism 3: avançado > Circuito avançado'; marco = $true; item = 'mekanism:advanced_control_circuit'; q = 2; depois = ''; sub = 'Comece por aqui'; d = @(
        '{image:mekanism:textures/item/advanced_control_circuit.png width:32 height:32 align:center}'
        ''
        'Os &ecircuitos de controle&r têm quatro níveis: básico, &eavançado&r, &eelite&r e &esupremo&r. Cada um pede uma liga melhor e abre máquinas mais fortes.'
        ''
        'O avançado é o primeiro deste capítulo.'
        ''
        'Objetivo: 2 circuitos avançados.'
    ); p = 'mekanism:alloy_infused'; n = 2 }
    @{ t = 'Liga reforçada'; id = 'Mekanism 3: avançado > Liga reforçada'; item = 'mekanism:alloy_reinforced'; q = 4; depois = 'Circuito avançado'; d = @(
        'Diamante comum não entra direto no infusor metalúrgico: triture o &ediamante&r em pó ou faça &ediamante enriquecido&r na câmara de enriquecimento para render 8x mais.'
        ''
        'Coloque no espaço de material do infusor com a &eliga infundida&r para fazer &eliga reforçada&r.'
        ''
        'Objetivo: 4 ligas reforçadas.'
    ) }
    @{ t = 'Classificador logístico'; id = 'Mekanism 3: avançado > Classificador logístico'; item = 'mekanism:logistical_sorter'; depois = 'Circuito avançado'; d = @(
        'O &eclassificador logístico&r tira de um baú só os itens que você filtrar e coloca nos transportadores.'
        ''
        'Ele fecha a automação da mineradora: tudo cai no baú e só o que você quer segue adiante.'
        ''
        'Objetivo: fazer um classificador logístico.'
    ) }
    @{ t = 'Circuito de elite'; id = 'Mekanism 3: avançado > Circuito de elite'; item = 'mekanism:elite_control_circuit'; q = 2; depois = 'Liga reforçada'; d = @(
        'O &ecircuito de elite&r é o terceiro nível dos circuitos de controle. Ele usa a &eliga reforçada&r e entra nas máquinas de nível mais alto.'
        ''
        'Objetivo: 2 circuitos de elite.'
    ) }
    @{ t = 'Matriz de indução'; id = 'Mekanism 3: avançado > Matriz de indução'; marco = $true; item = 'mekanism:induction_casing'; depois = 'Circuito de elite'; sub = 'Bateria gigante'; d = @(
        'A &ematriz de indução&r é uma bateria enorme feita de blocos: carcaça, portas, células e provedores. Guarda muita &benergia&r para a base inteira.'
        ''
        'Monte com o JEI aberto: aperte &eR&r na carcaça.'
        ''
        'Objetivo: fazer a carcaça da matriz de indução.'
    ); p = 'mekanism:ingot_steel'; n = 4 }
    @{ t = 'Célula de indução'; id = 'Mekanism 3: avançado > Célula de indução'; item = 'mekanism:basic_induction_cell'; depois = 'Matriz de indução'; d = @(
        'A &ecélula de indução&r guarda a &benergia&r da matriz (quanto mais células, mais ela guarda). Ela pede &epó de lítio&r, feito na &eplanta de evaporação térmica&r e no &ecristalizador químico&r; aperte &eR&r nele para ver.'
        ''
        'O &eprovedor de indução&r controla quanta &benergia&r sai da matriz por segundo: quanto mais provedores, mais rápido ela entrega.'
        ''
        'Objetivo: fazer a célula de indução básica.'
    ) }
    @{ t = 'Liga atômica'; id = 'Mekanism 3: avançado > Liga atômica'; item = 'mekanism:alloy_atomic'; q = 4; depois = 'Circuito de elite'; d = @(
        'No infusor metalúrgico, a &eliga reforçada&r com &epó de obsidiana refinada&r (ou &eobsidiana enriquecida&r, que rende 8x mais) vira &eliga atômica&r, para as coisas mais fortes.'
        ''
        'O lingote de obsidiana refinada não entra no infusor. Aperte &eR&r no pó de obsidiana refinada para ver como fazer.'
        ''
        'Objetivo: 4 ligas atômicas.'
    ) }
    @{ t = 'Desintegrador atômico'; id = 'Mekanism 3: avançado > Desintegrador atômico'; opcional = $true; item = 'mekanism:atomic_disassembler'; depois = 'Liga atômica'; d = @(
        'O &edesintegrador atômico&r junta picareta, pá, machado e espada em uma ferramenta só, movida a &benergia&r. Carregue no cubo de energia.'
        ''
        'Objetivo: fazer o desintegrador atômico.'
    ) }
    @{ t = 'Jetpack de hidrogênio'; id = 'Mekanism 3: avançado > Jetpack de hidrogênio'; opcional = $true; item = 'mekanism:jetpack'; depois = 'Desintegrador atômico'; d = @(
        'O &ejetpack&r voa com &bhidrogênio&r. Encha perto do separador eletrolítico e segure a tecla &eEspaço&r no ar para subir.'
        ''
        'Objetivo: fazer o jetpack.'
    ) }
    @{ t = 'Mineradora digital'; id = 'Mekanism 3: avançado > Mineradora digital'; marco = $true; item = 'mekanism:digital_miner'; depois = 'Liga atômica'; sub = 'Minera sozinha'; d = @(
        'A &emineradora digital&r quebra sozinha uma área grande e gasta muita &benergia&r.'
        ''
        'Abra &eConfigurar&r, crie um &eNovo Filtro&r de &eMarcação&r (como &ec:ores&r), ative &eEjetar&r com um baú atrás dela e clique em &eIniciar&r.'
        ''
        'Objetivo: fazer a mineradora digital.'
    ); p = 'mekanism:basic_universal_cable'; n = 8 }
    @{ t = 'Teletransporte'; id = 'Mekanism 3: avançado > Teletransporte'; item = 'mekanism:teleporter'; depois = 'Liga atômica'; d = @(
        'O &eteletransportador&r leva você de uma base para outra. Ligue o bloco com &benergia&r e monte em volta uma moldura com 9 blocos de &eEstrutura do Teletransportador&r (aperte &eR&r nela para ver a receita).'
        ''
        'Dê a mesma &efrequência&r aos dois lados.'
        ''
        'Objetivo: fazer o teletransportador.'
    ); p = 'minecraft:ender_pearl'; n = 2 }
    @{ t = 'Teletransportador portátil'; id = 'Mekanism 3: avançado > Teletransportador portátil'; opcional = $true; item = 'mekanism:portable_teleporter'; depois = 'Teletransporte'; d = @(
        'O &eteletransportador portátil&r cabe no bolso e trabalha junto com o &eteletransportador&r fixo. Ele leva você para um bloco com a mesma &efrequência&r.'
        ''
        'Objetivo: fazer o teletransportador portátil.'
    ) }
    @{ t = 'Circuito supremo'; id = 'Mekanism 3: avançado > Circuito supremo'; item = 'mekanism:ultimate_control_circuit'; q = 2; depois = 'Liga atômica'; d = @(
        'O &ecircuito supremo&r é o quarto e último nível dos circuitos de controle. Ele usa a &eliga atômica&r e abre máquinas mais fortes.'
        ''
        'Objetivo: 2 circuitos supremos.'
    ) }
    @{ t = 'Armazenamento QIO'; id = 'Mekanism 3: avançado > Armazenamento QIO'; marco = $true; item = 'mekanism:qio_drive_array'; depois = 'Circuito supremo'; sub = 'Armazém gigante'; d = @(
        '{image:mekanism:textures/block/qio_drive_array/front.png width:48 height:48 align:center}'
        ''
        'O &eQIO&r guarda itens em discos e mostra tudo em um painel, até de longe. Tudo começa pela &ematriz de discos&r.'
        ''
        'Objetivo: fazer a matriz de discos QIO.'
    ); p = 'minecraft:glass_pane'; n = 4 }
    @{ t = 'Painel QIO'; id = 'Mekanism 3: avançado > Painel QIO'; item = 'mekanism:qio_dashboard'; depois = 'Armazenamento QIO'; d = @(
        'O &epainel QIO&r mostra tudo que está nos discos, como um baú gigante com busca. Dê a ele a mesma &efrequência&r da matriz.'
        ''
        'Objetivo: fazer o painel QIO.'
    ) }
    @{ t = 'MekaSuit'; id = 'Mekanism 3: avançado > MekaSuit'; marco = $true; opcional = $true; item = 'mekanism:mekasuit_helmet'; sacola = 'epica'; depois = 'Circuito supremo'; sub = 'O fim do Mekanism'; d = @(
        '{image:mekanism:textures/item/mekasuit_helmet.png width:32 height:32 align:center}'
        ''
        'A &eMekaSuit&r é a armadura mais forte do Mekanism, com módulos como voar e visão noturna. Gasta muita &benergia&r.'
        ''
        'É projeto para o fim do jogo. Aperte &eR&r no capacete para ver o que ele pede.'
        ''
        'Objetivo: fazer o capacete da MekaSuit.'
    ); p = 'mekanism:alloy_atomic'; n = 1 }
) }
