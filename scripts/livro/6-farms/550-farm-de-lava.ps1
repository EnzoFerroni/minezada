@{ t = 'Farm de lava'; id = 'Lava sem fim'; g = 'Farms'; era = 4; icone = 'minecraft:lava_bucket'; sub = 'Pingentes, bomba, tanque e caldeira a vapor sozinha'; m = @(
    @{ t = 'O projeto'; id = 'Lava sem fim > O projeto'; marco = $true; sub = 'Leia antes'; mod = 'create'; d = @(
        'Aqui você monta uma farm de &blava&r com pingentes e caldeirões, bombeia para um tanque de reserva e alimenta uma &ecaldeira de vapor&r sozinha.'
        ''
        'Cada peça já tem guia próprio: giro em &aCreate 1: giro&r, queimadores e braço em &aCreate 3: latão&r, canos, bomba e vapor em &aCreate 4: vapor&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:cauldron'; n = 2 }
    @{ t = 'Lista de material'; id = 'Lava sem fim > Lista de material'; depois = 'O projeto'; mod = 'create'; d = @(
        'Nível 4 (&b65.536 SU&r): 8 pingentes, 8 caldeirões, 16 tanques na caldeira, 4 queimadores de blaze e 4 motores a vapor.'
        ''
        'Nível 9 (&b147.456 SU&r): 18 pingentes, 18 caldeirões, 36 tanques, 9 queimadores e 9 motores.'
        ''
        'Separe ainda tanques de reserva, canos, bombas, 1 bico, 1 depósito e 1 braço mecânico. Clique em &aConcluir&r.'
    ) }
    @{ t = 'Espeleotemas'; id = 'Lava sem fim > Espeleotemas'; depois = 'O projeto'; marco = $true; sub = 'Etapa 1: pingentes'; d = @(
        'A farm começa nas cavernas de espeleotema. Cada &eespeleotema pontiagudo&r sob um bloco com &blava&r parada tem chance de 15 em 256 (cerca de 5,9%) por tick aleatório de encher um caldeirão.'
        ''
        'Em média leva cerca de 19 minutos por caldeirão. Use 2 pingentes por queimador para ter folga.'
        ''
        'Objetivo: 16 espeleotemas pontiagudos.'
    ); item = 'minecraft:pointed_dripstone'; q = 16; p = 'minecraft:dripstone_block'; n = 8 }
    @{ t = 'Caldeirões'; id = 'Lava sem fim > Caldeirões'; depois = 'Espeleotemas'; d = @(
        'Monte de cima para baixo: bloco-fonte de &blava&r (&cnunca lava correndo&r), bloco sólido que não queima, &eespeleotema pontiagudo&r e &ecaldeirão&r abaixo.'
        ''
        'Deixe só ar entre a ponta e o caldeirão (até 10 blocos de distância). Quando pinga, o caldeirão enche inteiro de uma vez.'
        ''
        'Objetivo: 8 caldeirões.'
    ); item = 'minecraft:cauldron'; q = 8 }
    @{ t = 'Teste da farm'; id = 'Lava sem fim > Teste da farm'; depois = 'Caldeirões'; d = @(
        'Hora de medir antes de fechar os canos. Espere os caldeirões encherem e recolha &e8 baldes de lava&r.'
        ''
        'Algum ficou vazio por muito tempo? Confira se a lava de cima é fonte parada e se não há nenhum bloco no caminho do pingo.'
        ''
        'Objetivo: 8 baldes de lava.'
    ); item = 'minecraft:lava_bucket'; q = 8; p = 'create:copper_sheet'; n = 8 }
    @{ t = 'Coleta e reserva'; id = 'Lava sem fim > Coleta e reserva'; depois = 'Teste da farm'; marco = $true; sub = 'Etapa 2: bomba e tanque'; d = @(
        'Passe &ecanos&r por baixo dos caldeirões, ligue uma &ebomba mecânica&r e mande a &blava&r para um &etanque&r de reserva. Cada bloco de tanque guarda &b8.000 mB&r (8 baldes).'
        ''
        'A bomba alcança até &e16 blocos&r de cano de cada lado. Como montar canos e tanques está em &aCreate 4: vapor&r.'
        ''
        'Objetivo: 4 tanques de fluido.'
    ); item = 'create:fluid_tank'; q = 4; p = 'create:fluid_pipe'; n = 8 }
    @{ t = 'Vigiar o tanque'; id = 'Lava sem fim > Vigiar o tanque'; depois = 'Coleta e reserva'; opcional = $true; d = @(
        'Encoste o &einterruptor de limites&r no tanque de reserva de &blava&r para acender um sinal de redstone se o estoque baixar demais.'
        ''
        'Aperte &eW&r no item para ver como ajustar os limites de aviso.'
        ''
        'Objetivo: fazer o interruptor de limites.'
    ); item = 'create:stockpile_switch' }
    @{ t = 'Lago do Nether'; id = 'Lava sem fim > Lago do Nether'; depois = 'Coleta e reserva'; opcional = $true; mod = 'create'; d = @(
        'Quer trocar os pingentes por um lago inteiro? Desça uma &epolia de mangueira&r (&aCreate 4: vapor&r) em um lago de &blava&r no &aNether&r com pelo menos &e10.000 blocos&r ligados.'
        ''
        'Olhe com os &eóculos de engenheiro&r (&aCreate 1: giro&r) para confirmar o aviso de abastecimento sem fundo.'
        ''
        'Objetivo: bombear lava de uma fonte infinita.'
    ); conquista = 'create:hose_pulley_lava' }
    @{ t = 'Base de queimadores'; id = 'Lava sem fim > Base de queimadores'; depois = 'Coleta e reserva'; marco = $true; sub = 'Etapa 3: calor contínuo'; d = @(
        'Capture &e9 blazes&r no &aNether&r (veja &aCreate 3: latão&r) e coloque os queimadores em um quadrado &e3 por 3&r embaixo de onde vai ficar a caldeira.'
        ''
        'Cada queimador aceso dá 1 nível de calor. Se preferir, comece com 4 (2 por 2). Para sustentar os 9, amplie a farm para 18 pingentes e 18 caldeirões.'
        ''
        'Objetivo: 9 queimadores de blaze vazios.'
    ); item = 'create:empty_blaze_burner'; q = 9; p = 'create:fluid_tank'; n = 4 }
    @{ t = 'Ciclo de baldes'; id = 'Lava sem fim > Ciclo de baldes'; depois = 'Base de queimadores'; d = @(
        'Cada balde de &blava&r (&b1.000 mB&r) mantém um queimador aceso por &e1.000 segundos&r (16 minutos e 40 segundos) e devolve o &ebalde vazio&r.'
        ''
        'Ponha um &ebico&r (&aCreate 4: vapor&r) sobre um &edepósito&r (&aCreate 2: fábrica&r) ligado ao tanque de lava para encher os baldes sozinho.'
        ''
        'Objetivo: 4 baldes vazios.'
    ); item = 'minecraft:bucket'; q = 4; p = 'create:depot'; n = 1 }
    @{ t = 'Alimentar sozinho'; id = 'Lava sem fim > Alimentar sozinho'; depois = 'Ciclo de baldes'; mod = 'create'; d = @(
        'Configure o &ebraço mecânico&r (&aCreate 3: latão&r) pegando do depósito e entregando nos &equeimadores de blaze&r e em um &efunil de latão&r filtrado para &ebalde vazio&r de volta ao depósito.'
        ''
        '&7Dica: o canudo do Create 5: energia também queima lava direto por cano por 20.000 ticks a cada 1.000 mB.&r'
        ''
        'Objetivo: abastecer um queimador com o braço mecânico.'
    ); conquista = 'create:arm_blaze_burner' }
    @{ t = 'Água e partida'; id = 'Lava sem fim > Água e partida'; depois = 'Alimentar sozinho'; marco = $true; sub = 'Etapa 4: água constante'; d = @(
        'A caldeira exige &b10 mB/t de água&r por nível (&b90 mB/t&r no nível 9, uma bomba a &e180 RPM&r ligada em água infinita 2 por 2).'
        ''
        'Toque as bombas de água e de lava com &erodas d''água grandes&r separadas (&aCreate 1: giro&r): se a caldeira parar, ela religa sozinha.'
        ''
        'Objetivo: 2 rodas d''água grandes.'
    ); item = 'create:large_water_wheel'; q = 2; p = 'create:mechanical_pump'; n = 2 }
    @{ t = 'Ajustar o RPM'; id = 'Lava sem fim > Ajustar o RPM'; depois = 'Água e partida'; opcional = $true; d = @(
        'Com uma &eengrenagem grande&r em cima, o &econtrolador de velocidade&r fixa o giro exato em RPM. Aperte &eW&r nele para ver o encaixe.'
        ''
        'Cada bomba move &b0,5 mB/t&r por RPM: ajuste &e180 RPM&r na bomba de água do nível 9, ou desacelere o braço para não puxar o balde vazio.'
        ''
        'Objetivo: fazer o controlador de velocidade.'
    ); item = 'create:rotation_speed_controller' }
    @{ t = 'Usina nível 9'; id = 'Lava sem fim > Usina nível 9'; depois = 'Água e partida'; marco = $true; sacola = 'epica'; sub = 'Meta do projeto'; mod = 'create'; d = @(
        'Empilhe &e36 tanques&r (3 por 3 com 4 de altura) sobre os 9 queimadores, ligue a água e encaixe &e9 motores a vapor&r (&aCreate 4: vapor&r).'
        ''
        'Meta nos &eóculos&r: nível 9 em tamanho, calor e água, gerando &b147.456 SU&r (16.384 SU por nível; sem combustível só gera 2.048 SU).'
        ''
        'Objetivo: ligar um motor a vapor na caldeira.'
    ); conquista = 'create:steam_engine'; p = 'create:brass_ingot'; n = 8 }
    @{ t = 'Apito a vapor'; id = 'Lava sem fim > Apito a vapor'; depois = 'Usina nível 9'; opcional = $true; d = @(
        'Encaixe o &eapito a vapor&r na lateral do tanque e ligue com redstone para confirmar a pressão e dar som à usina.'
        ''
        'Aperte &eW&r no item para ver como empilhar extensões e mudar a nota.'
        ''
        'Objetivo: fazer o apito a vapor.'
    ); item = 'create:steam_whistle' }
    @{ t = '> Energia elétrica'; link = 'Create 5: energia > Alternador'; depois = 'Usina nível 9' }
) }
