@{ t = 'Create 2: fábrica'; g = 'Create'; era = 2; icone = 'create:mechanical_press'; sub = 'Máquinas para processar, mover itens e automatizar'; m = @(
    @{ t = 'Primeiras máquinas'; id = 'Create 2: primeiras máquinas > Primeiras máquinas'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'Com o giro pronto, é hora das &emáquinas&r. Aqui você vai amassar, moer, cortar, mover itens e até fazer uma fazenda que se colhe sozinha.'
        ''
        'Todas precisam de giro. Se uma máquina não funcionar, confira a rede com os óculos (capítulo &aCreate 1: giro&r).'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 8 }
    @{ t = 'Depósito'; id = 'Create 2: primeiras máquinas > Depósito'; item = 'create:depot'; depois = 'Primeiras máquinas'; d = @(
        'O &edepósito&r segura itens embaixo das máquinas, como uma mesa. Clique com um item para pôr e com a mão vazia para tirar.'
        ''
        'Objetivo: fazer um depósito.'
    ) }
    @{ t = 'Prensa'; id = 'Create 2: primeiras máquinas > Prensa'; marco = $true; item = 'create:mechanical_press'; depois = 'Depósito'; sub = 'Lingotes em chapas'; d = @(
        'A &eprensa&r fica em cima de um depósito (ou esteira) e amassa &elingotes em chapas&r. Precisa de giro. Chapas aparecem em muitas receitas.'
        ''
        'Aperte &eW&r na prensa para ver o Ponder.'
        ''
        'Objetivo: fazer uma prensa.'
    ); p = 'minecraft:iron_ingot'; n = 8 }
    @{ t = 'Chapa de ferro'; id = 'Create 2: primeiras máquinas > Chapa de ferro'; item = 'create:iron_sheet'; q = 16; depois = 'Prensa'; d = @(
        'Jogue um &elingote de ferro&r no depósito sob a prensa. Faça bastante: as &echapas de ferro&r são a base do Create.'
        ''
        'Objetivo: 16 chapas de ferro.'
    ) }
    @{ t = 'Esteira'; id = 'Create 2: primeiras máquinas > Esteira'; marco = $true; item = 'create:belt_connector'; q = 4; depois = 'Depósito'; sub = 'Mover itens'; d = @(
        'A &eesteira&r leva itens de uma máquina para outra e também passa o giro. Clique em um eixo e depois em outro, na mesma linha: a esteira liga os dois.'
        ''
        'Ela é feita de &ealga seca&r. Veja a receita no JEI com &eR&r.'
        ''
        'Objetivo: 4 esteiras.'
    ); p = 'minecraft:dried_kelp'; n = 4 }
    @{ t = 'Funil'; id = 'Create 2: primeiras máquinas > Funil'; item = 'create:andesite_funnel'; q = 2; depois = 'Esteira'; d = @(
        'O &efunil&r põe itens em esteiras e baús e tira de volta. Ponha ele ao lado de um baú, olhando para a esteira.'
        ''
        'Objetivo: 2 funis.'
    ) }
    @{ t = 'Calha'; id = 'Create 2: primeiras máquinas > Calha'; opcional = $true; item = 'create:chute'; q = 4; depois = 'Funil'; d = @(
        'A &ecalha&r é um cano de itens: leva para baixo sozinha.'
        ''
        'Para subir itens por ela, coloque um &eventilador&r em cima ou embaixo, soprando para cima.'
        ''
        'Objetivo: 4 calhas.'
    ) }
    @{ t = 'Moedor'; id = 'Create 2: primeiras máquinas > Moedor'; item = 'create:millstone'; depois = 'Prensa'; d = @(
        'O &emoedor&r faz farinha de trigo, cascalho de pedregulho e corante de flores. Ponha itens por cima e pegue o resultado com a mão ou com um funil.'
        ''
        'Objetivo: fazer um moedor.'
    ) }
    @{ t = 'Ventilador'; id = 'Create 2: primeiras máquinas > Ventilador'; marco = $true; item = 'create:encased_fan'; depois = 'Moedor'; sub = 'Cozinhar, assar e lavar em massa'; d = @(
        'O &eventilador&r sopra itens. O que estiver no vento passa por um processo, de acordo com o que está na frente dele:'
        '&eágua&r lava (cascalho dá pepitas), &efogo&r cozinha, &elava&r derrete e &efogo de alma&r assombra.'
        ''
        'Veja cada receita no JEI, aba &eVentilador&r.'
        ''
        'Objetivo: fazer um ventilador.'
    ); p = 'minecraft:wheat'; n = 8 }
    @{ t = 'Serra'; id = 'Create 2: primeiras máquinas > Serra'; opcional = $true; item = 'create:mechanical_saw'; depois = 'Esteira'; d = @(
        'A &eserra&r precisa de giro e corta tronco em tábuas no caminho da &eesteira&r. Em uma estrutura que anda, ela também derruba árvores.'
        ''
        'Objetivo: fazer uma serra.'
    ) }
    @{ t = 'Broca'; id = 'Create 2: primeiras máquinas > Broca'; opcional = $true; item = 'create:mechanical_drill'; depois = 'Prensa'; d = @(
        'A &ebroca&r precisa de giro para quebrar o bloco da frente. Junto de rolamentos e pistões, ela vira uma máquina de minerar.'
        ''
        'Objetivo: fazer uma broca.'
    ) }
    @{ t = 'Moinho de vento'; id = 'Create 2: primeiras máquinas > Moinho de vento'; marco = $true; item = 'create:windmill_bearing'; depois = 'Prensa'; sub = 'Força sem água'; d = @(
        'O &erolamento de moinho&r com &evelas&r (ou lã) coladas nele gira sem água. Mais velas, mais força. Clique no rolamento com a mão vazia para montar.'
        ''
        'Longe de rios, essa é a sua fonte de giro.'
        ''
        'Objetivo: fazer um rolamento de moinho.'
    ); p = 'create:white_sail'; n = 16 }
    @{ t = 'Cola'; id = 'Create 2: primeiras máquinas > Cola'; item = 'create:super_glue'; depois = 'Moinho de vento'; d = @(
        'A &esuper cola&r junta vários blocos para que eles se movam juntos em uma estrutura. Clique em dois cantos para colar a área desejada.'
        ''
        'Objetivo: fazer uma super cola.'
    ) }
    @{ t = 'Pistão mecânico'; id = 'Create 2: primeiras máquinas > Pistão mecânico'; opcional = $true; item = 'create:mechanical_piston'; depois = 'Cola'; d = @(
        'O &epistão mecânico&r empurra uma estrutura inteira para a frente e para trás.'
        ''
        'Coloque &eextensões de pistão&r atrás dele para funcionar: sem elas o pistão não se move, e o tamanho da fila define o alcance.'
        ''
        'Objetivo: fazer um pistão mecânico.'
    ) }
    @{ t = 'Rolamento mecânico'; id = 'Create 2: primeiras máquinas > Rolamento mecânico'; item = 'create:mechanical_bearing'; depois = 'Cola'; d = @(
        'O &erolamento mecânico&r usa giro para girar uma estrutura inteira, como roda-gigante, porta ou ponte levadiça. Use &esuper cola&r para unir os blocos antes.'
        ''
        'Objetivo: fazer um rolamento mecânico.'
    ) }
    @{ t = 'Colheitadeira'; id = 'Create 2: primeiras máquinas > Colheitadeira'; item = 'create:mechanical_harvester'; depois = 'Rolamento mecânico'; d = @(
        'A &ecolheitadeira&r em uma estrutura que anda colhe plantações e replanta. Com um pistão ou rolamento, a fazenda se colhe sozinha.'
        ''
        'Se quiser, combine com o &earado&r, que ara a terra e quebra grama e plantas na frente da estrutura.'
        ''
        'Objetivo: fazer uma colheitadeira.'
    ) }
    @{ t = 'Polia de corda'; id = 'Create 2: primeiras máquinas > Polia de corda'; opcional = $true; item = 'create:rope_pulley'; depois = 'Cola'; d = @(
        'A &epolia de corda&r usa giro para descer e subir uma estrutura pela corda. Ela funciona bem para elevador e para minerar para baixo.'
        ''
        'Objetivo: fazer uma polia de corda.'
    ) }
    @{ t = 'Mesa de esquemas'; id = 'Create: ferramentas > Mesa de esquemas'; item = 'create:schematic_table'; depois = 'Primeiras máquinas'; d = @(
        '{image:create:textures/item/schematic.png width:32 height:32 align:center}'
        ''
        'A &emesa de esquemas&r grava construções prontas (arquivos .nbt da pasta schematics) em um &eesquema vazio&r, com opções no site createmod.com. Clique no chão com o botão direito para posicionar o holograma.'
        ''
        'Para salvar uma construção sua e usar em outro mundo, use o &eesquema e pena&r marcando dois cantos.'
        ''
        'Objetivo: fazer uma mesa de esquemas.'
    ); p = 'minecraft:paper'; n = 4 }
    @{ t = 'Canhão de esquemas'; id = 'Create: ferramentas > Canhão de esquemas'; marco = $true; item = 'create:schematicannon'; depois = 'Mesa de esquemas'; sub = 'Construir sozinho'; d = @(
        'O &ecanhão de esquemas&r constrói o esquema inteiro sozinho, usando os blocos guardados em um baú colocado ao lado dele.'
        ''
        'Coloque o esquema já posicionado dentro do canhão, abasteça com &epólvora&r e inicie a construção.'
        ''
        'Objetivo: fazer um canhão de esquemas.'
    ); p = 'minecraft:gunpowder'; n = 8 }
    @{ t = 'Montar a moagem'; depois = 'Moedor'; d = @(
        'Coloque o &emoedor&r (&eW&r no item) e estenda uma &eesteira&r (&eW&r no item) entre dois &eeixos&r (&eW&r no item) encostada ao lado dele.'
        ''
        'Ponha um &efunil&r (&eW&r no item) na lateral do moedor virado para a esteira para puxar o que for moído.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Ligar a moagem'; depois = 'Montar a moagem'; d = @(
        'Ligue o giro em uma &eengrenagem&r na lateral do &emoedor&r e em um dos &eeixos&r da &eesteira&r.'
        ''
        'Confira se a esteira puxa para fora do funil: ela extrai conforme o sentido em que gira.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Testar a farinha'; depois = 'Ligar a moagem'; marco = $true; sub = 'Projeto de moagem'; item = 'create:wheat_flour'; q = 8; d = @(
        'Jogue &etrigo&r por cima do &emoedor&r ligado e acompanhe o pó saindo pelo &efunil&r até o fim da &eesteira&r.'
        ''
        'Pegue a &efarinha de trigo&r da esteira com a mão vazia para concluir o teste.'
        ''
        'Objetivo: 8 farinhas de trigo.'
    ); p = 'create:andesite_funnel'; n = 2 }
) }
