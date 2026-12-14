@{ t = 'Mekanism 3: avançado'; g = 'Tecnologia'; icone = 'mekanism:digital_miner'; sub = 'Mineradora, teletransporte e armadura'; m = @(
    @{ t = 'Circuito avançado'; marco = $true; sub = 'Comece por aqui'; d = @(
        '{image:mekanism:textures/item/advanced_control_circuit.png width:32 height:32 align:center}'
        'Os &ecircuitos de controle&r têm quatro níveis: básico, &eavançado&r, &eelite&r e &esupremo&r. Cada um pede uma liga melhor e abre máquinas mais fortes.'
        ''
        'O avançado é o primeiro deste capítulo.'
        ''
        'Objetivo: 2 circuitos avançados.'
    ); item = 'mekanism:advanced_control_circuit'; q = 2 }
    @{ t = 'Liga reforçada'; depois = 'Circuito avançado'; d = @(
        'No infusor metalúrgico, a &eliga infundida&r com &ediamante&r no espaço de material vira &eliga reforçada&r.'
        ''
        'Objetivo: 4 ligas reforçadas.'
    ); item = 'mekanism:alloy_reinforced'; q = 4 }
    @{ t = 'Mineradora digital'; depois = 'Liga reforçada'; marco = $true; sub = 'Minera sozinha'; d = @(
        'A &emineradora digital&r quebra sozinha uma área grande. Você escolhe o que ela pega com filtros, por exemplo só minérios.'
        ''
        'Gasta muita &benergia&r. Ponha um baú atrás dela para receber os itens.'
        ''
        'Objetivo: fazer a mineradora digital.'
    ); item = 'mekanism:digital_miner' }
    @{ t = 'Classificador logístico'; depois = 'Mineradora digital'; d = @(
        'O &eclassificador logístico&r tira de um baú só os itens que você filtrar e coloca nos transportadores.'
        ''
        'Ele fecha a automação da mineradora: tudo cai no baú e só o que você quer segue adiante.'
        ''
        'Objetivo: fazer um classificador logístico.'
    ); item = 'mekanism:logistical_sorter' }
    @{ t = 'Teletransporte'; depois = 'Liga reforçada'; marco = $true; sub = 'Entre bases'; d = @(
        'O &eteletransportador&r leva você de uma base para outra. Monte a moldura de blocos (aperte &eR&r no item) e dê a mesma &efrequência&r aos dois lados.'
        ''
        'Objetivo: fazer o teletransportador.'
    ); item = 'mekanism:teleporter' }
    @{ t = 'Teletransportador portátil'; depois = 'Teletransporte'; d = @(
        'O &eteletransportador portátil&r cabe no bolso e leva você para um teletransportador da mesma frequência.'
        ''
        'Objetivo: fazer o teletransportador portátil.'
    ); item = 'mekanism:portable_teleporter' }
    @{ t = 'Armazenamento QIO'; depois = 'Liga reforçada'; marco = $true; sub = 'Armazém gigante'; d = @(
        '{image:mekanism:textures/block/qio_drive_array/front.png width:48 height:48 align:center}'
        'O &eQIO&r guarda itens em discos e mostra tudo em um painel, até de longe. Tudo começa pela &ematriz de discos&r.'
        ''
        'Objetivo: fazer a matriz de discos QIO.'
    ); item = 'mekanism:qio_drive_array' }
    @{ t = 'Painel QIO'; depois = 'Armazenamento QIO'; d = @(
        'O &epainel QIO&r mostra tudo que está nos discos, como um baú gigante com busca. Dê a ele a mesma frequência da matriz.'
        ''
        'Objetivo: fazer o painel QIO.'
    ); item = 'mekanism:qio_dashboard' }
    @{ t = 'Circuito de elite'; depois = 'Liga reforçada'; d = @(
        'O &ecircuito de elite&r usa a liga reforçada e entra nas máquinas de nível mais alto.'
        ''
        'Objetivo: 2 circuitos de elite.'
    ); item = 'mekanism:elite_control_circuit'; q = 2 }
    @{ t = 'Liga atômica'; depois = 'Circuito de elite'; d = @(
        'No infusor metalúrgico, a liga reforçada com &eobsidiana refinada&r vira &eliga atômica&r, para as coisas mais fortes.'
        ''
        'Objetivo: 4 ligas atômicas.'
    ); item = 'mekanism:alloy_atomic'; q = 4 }
    @{ t = 'Circuito supremo'; depois = 'Liga atômica'; d = @(
        'O &ecircuito supremo&r é o último nível e usa a liga atômica.'
        ''
        'Objetivo: 2 circuitos supremos.'
    ); item = 'mekanism:ultimate_control_circuit'; q = 2 }
    @{ t = 'MekaSuit'; depois = 'Circuito supremo'; marco = $true; opcional = $true; sub = 'O fim do Mekanism'; d = @(
        '{image:mekanism:textures/item/mekasuit_helmet.png width:32 height:32 align:center}'
        'A &eMekaSuit&r é a armadura mais forte do Mekanism, com módulos como voar e visão noturna. Gasta muita &benergia&r.'
        ''
        'É projeto para o fim do jogo. Aperte &eR&r no capacete para ver o que ele pede.'
        ''
        'Objetivo: fazer o capacete da MekaSuit.'
    ); item = 'mekanism:mekasuit_helmet' }
    @{ t = 'Desintegrador atômico'; depois = 'Circuito avançado'; d = @(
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
    @{ t = 'Matriz de indução'; depois = 'Circuito avançado'; marco = $true; sub = 'Bateria gigante'; d = @(
        'A &ematriz de indução&r é uma bateria enorme feita de blocos: carcaça, células e provedores. Guarda muita &benergia&r para a base inteira.'
        ''
        'Monte com o JEI aberto: aperte &eR&r na carcaça.'
        ''
        'Objetivo: fazer a carcaça da matriz de indução.'
    ); item = 'mekanism:induction_casing' }
    @{ t = 'Célula de indução'; depois = 'Matriz de indução'; d = @(
        'A &ecélula de indução&r guarda a &benergia&r. Quanto mais células, mais a matriz guarda.'
        ''
        'Objetivo: fazer a célula de indução básica.'
    ); item = 'mekanism:basic_induction_cell' }
    @{ t = 'Provedor de indução'; depois = 'Célula de indução'; d = @(
        'O &eprovedor de indução&r controla quanta &benergia&r sai da matriz por segundo. Quanto mais provedores, mais rápido ela entrega.'
        ''
        'Objetivo: fazer o provedor de indução básico.'
    ); item = 'mekanism:basic_induction_provider' }
) }
