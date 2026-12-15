@{ t = 'Create 2: primeiras máquinas'; g = 'Tecnologia'; icone = 'create:mechanical_press'; sub = 'Esteiras, prensa, moedor e ventilador'; m = @(
    @{ t = 'Primeiras máquinas'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Com o giro pronto, é hora das &emáquinas&r. Aqui você vai amassar, moer, cortar, mover itens e até fazer uma fazenda que se colhe sozinha.'
        ''
        'Todas precisam de giro. Se uma máquina não funcionar, confira a rede com os óculos (capítulo &aCreate 1&r).'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 8 }
    @{ t = 'Depósito'; depois = 'Primeiras máquinas'; d = @(
        'O &edepósito&r segura itens embaixo das máquinas, como uma mesa. Clique com um item para pôr e com a mão vazia para tirar.'
        ''
        'Objetivo: fazer um depósito.'
    ); item = 'create:depot' }
    @{ t = 'Prensa'; depois = 'Depósito'; marco = $true; sub = 'Lingotes em chapas'; d = @(
        'A &eprensa&r fica em cima de um depósito (ou esteira) e amassa &elingotes em chapas&r. Precisa de giro. Chapas aparecem em muitas receitas.'
        ''
        'Aperte &eW&r na prensa para ver o Ponder.'
        ''
        'Objetivo: fazer uma prensa.'
    ); item = 'create:mechanical_press'; p = 'minecraft:iron_ingot'; n = 8 }
    @{ t = 'Chapa de ferro'; depois = 'Prensa'; d = @(
        'Jogue um lingote de ferro no depósito sob a prensa. Faça bastante: as chapas são a base do Create.'
        ''
        'Objetivo: 16 chapas de ferro.'
    ); item = 'create:iron_sheet'; q = 16 }
    @{ t = 'Chapa de ouro'; depois = 'Chapa de ferro'; opcional = $true; d = @(
        'A chapa de ouro serve no &emecanismo de precisão&r, lá na era do latão.'
        ''
        'Objetivo: 4 chapas de ouro.'
    ); item = 'create:golden_sheet'; q = 4 }
    @{ t = 'Esteira'; depois = 'Depósito'; marco = $true; sub = 'Mover itens'; d = @(
        'A &eesteira&r leva itens de uma máquina para outra e também passa o giro. Clique em um eixo e depois em outro, na mesma linha: a esteira liga os dois.'
        ''
        'Ela é feita de &ealga seca&r. Veja a receita no JEI com &eR&r.'
        ''
        'Objetivo: 4 esteiras.'
    ); item = 'create:belt_connector'; q = 4; p = 'minecraft:dried_kelp'; n = 4 }
    @{ t = 'Funil'; depois = 'Esteira'; d = @(
        'O &efunil&r põe itens em esteiras e baús e tira de volta. Ponha ele ao lado de um baú, olhando para a esteira.'
        ''
        'Objetivo: 2 funis.'
    ); item = 'create:andesite_funnel'; q = 2 }
    @{ t = 'Calha'; depois = 'Funil'; d = @(
        'A &ecalha&r é um cano de itens: leva para baixo sozinha.'
        ''
        'Para subir itens por ela, coloque um &eventilador&r em cima ou embaixo, soprando para cima.'
        ''
        'Objetivo: 4 calhas.'
    ); item = 'create:chute'; q = 4 }
    @{ t = 'Serra'; depois = 'Esteira'; d = @(
        'A &eserra&r corta tronco em tábuas no caminho da esteira. Em uma estrutura que anda, ela derruba árvores.'
        ''
        'Objetivo: fazer uma serra.'
    ); item = 'create:mechanical_saw' }
    @{ t = 'Moedor'; depois = 'Prensa'; d = @(
        'O &emoedor&r faz farinha de trigo, cascalho de pedregulho e corante de flores. Ponha itens por cima e pegue o resultado com a mão ou com um funil.'
        ''
        'Objetivo: fazer um moedor.'
    ); item = 'create:millstone' }
    @{ t = 'Ventilador'; depois = 'Moedor'; marco = $true; sub = 'Cozinhar, assar e lavar em massa'; d = @(
        'O &eventilador&r sopra itens. O que estiver no vento passa por um processo, de acordo com o que está na frente dele:'
        '&eágua&r lava (cascalho dá pepitas), &efogo&r cozinha, &elava&r derrete e &efogo de alma&r assombra.'
        ''
        'Veja cada receita no JEI, aba &eVentilador&r.'
        ''
        'Objetivo: fazer um ventilador.'
    ); item = 'create:encased_fan'; p = 'minecraft:wheat'; n = 8 }
    @{ t = 'Massa e pão'; depois = 'Ventilador'; opcional = $true; d = @(
        'Farinha do moedor com água dá &emassa&r. O ventilador com fogo assa a massa e vira pão: uma fazenda de pão sem tocar em nada.'
        ''
        'Objetivo: 8 massas.'
    ); item = 'create:dough'; q = 8 }
    @{ t = 'Broca'; depois = 'Prensa'; d = @(
        'A &ebroca&r quebra o bloco da frente. Junto de rolamentos e pistões vira uma máquina de minerar.'
        ''
        'Objetivo: fazer uma broca.'
    ); item = 'create:mechanical_drill' }
    @{ t = 'Moinho de vento'; depois = 'Prensa'; marco = $true; sub = 'Força sem água'; d = @(
        'O &erolamento de moinho&r com &evelas&r (ou lã) coladas nele gira sem água. Mais velas, mais força. Clique no rolamento com a mão vazia para montar.'
        ''
        'Longe de rios, essa é a sua fonte de giro.'
        ''
        'Objetivo: fazer um rolamento de moinho.'
    ); item = 'create:windmill_bearing'; p = 'create:white_sail'; n = 16 }
    @{ t = 'Cola'; depois = 'Moinho de vento'; d = @(
        'A &esuper cola&r junta blocos para eles se moverem juntos. Clique em dois cantos para colar a área.'
        ''
        'Objetivo: fazer uma super cola.'
    ); item = 'create:super_glue' }
    @{ t = 'Pistão mecânico'; depois = 'Cola'; d = @(
        'O &epistão mecânico&r empurra uma estrutura inteira para a frente e para trás.'
        ''
        'Coloque &eextensões de pistão&r atrás dele para funcionar: sem elas o pistão não se move, e o tamanho da fila define o alcance.'
        ''
        'Objetivo: fazer um pistão mecânico.'
    ); item = 'create:mechanical_piston' }
    @{ t = 'Rolamento mecânico'; depois = 'Cola'; d = @(
        'O &erolamento mecânico&r gira uma estrutura inteira: roda-gigante, porta, ponte levadiça.'
        ''
        'Objetivo: fazer um rolamento mecânico.'
    ); item = 'create:mechanical_bearing' }
    @{ t = 'Colheitadeira'; depois = 'Rolamento mecânico'; d = @(
        'A &ecolheitadeira&r em uma estrutura que anda colhe plantações e replanta. Com um pistão ou rolamento, a fazenda se colhe sozinha.'
        ''
        'Objetivo: fazer uma colheitadeira.'
    ); item = 'create:mechanical_harvester' }
    @{ t = 'Arado'; depois = 'Colheitadeira'; opcional = $true; d = @(
        'O &earado&r ara a terra e quebra grama e plantas na frente da estrutura. Combina com a colheitadeira.'
        ''
        'Objetivo: fazer um arado.'
    ); item = 'create:mechanical_plough' }
    @{ t = 'Polia de corda'; depois = 'Cola'; opcional = $true; d = @(
        'A &epolia de corda&r desce e sobe uma estrutura pela corda. Boa para elevador e para minerar para baixo.'
        ''
        'Objetivo: fazer uma polia de corda.'
    ); item = 'create:rope_pulley' }
) }
