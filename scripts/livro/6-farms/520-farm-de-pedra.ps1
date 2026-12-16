@{ t = 'Farm de pedra'; id = 'Pedra sem fim'; g = 'Farms'; era = 2; icone = 'create:mechanical_drill'; sub = 'Pedregulho, cascalho e ferro infinito em uma linha só'; m = @(
    @{ t = 'O projeto'; id = 'Pedra sem fim > O projeto'; marco = $true; sub = 'Leia antes'; mod = 'create'; d = @(
        'Aqui você monta uma fábrica que transforma &bágua&r e &clava&r em &epedregulho&r, mói em &ecascalho&r e lava para tirar &epepitas de ferro&r sem minerar.'
        ''
        'O gerador do esquema ocupa &e8 por 6 blocos&r e 4 de altura; deixe espaço livre na frente para a moagem e a lavagem.'
        ''
        'As peças básicas estão em &aCreate 1: giro&r e &aCreate 2: fábrica&r. Clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 8 }
    @{ t = 'Lista de material'; id = 'Pedra sem fim > Lista de material'; depois = 'O projeto'; mod = 'create'; d = @(
        'Para o gerador: &e1 roda d''água&r, &e1 broca&r, &e2 engrenagens grandes&r, &e2 pequenas&r, &e1 funil&r, &e1 baú&r, &e2 vidros&r, &e75 tijolos de pedra&r, &e2 baldes de água&r e &e1 de lava&r.'
        ''
        'Para estender até o ferro: &e1 moedor&r, &e1 ventilador&r, &eesteiras&r, &efunis de andesito&r e mais força no giro.'
        ''
        'Separe tudo (ou use o esquema pronto ao lado) e clique em &aConcluir&r.'
    ) }
    @{ t = 'Esquema pronto'; id = 'Pedra sem fim > Esquema pronto'; depois = 'O projeto'; opcional = $true; item = 'create:empty_schematic'; d = @(
        'O pack já traz o gerador pronto no arquivo &eminezada-pedra-sem-fim.nbt&r, com todas as peças no lugar certo.'
        ''
        'Grave ele em um &eesquema vazio&r usando a &emesa de esquemas&r (&aCreate 2: fábrica&r) para seguir o holograma no chão ou montar com o canhão.'
        ''
        'Objetivo: fazer um esquema vazio.'
    ) }
    @{ t = 'Água e lava'; id = 'Pedra sem fim > Água e lava'; depois = 'Lista de material'; item = 'minecraft:lava_bucket'; d = @(
        'Monte uma caixa de pedra com &bágua&r de um lado e &clava&r caindo por cima, sem deixar a água tocar a fonte de lava (&csenão vira obsidiana&r).'
        ''
        'Deixe o ponto onde o &epedregulho&r nasce virado para a broca, com vidro na frente para acompanhar a produção.'
        ''
        'Objetivo: ter um balde de lava.'
    ) }
    @{ t = 'Acelerar a broca'; id = 'Pedra sem fim > Acelerar a broca'; depois = 'Água e lava'; marco = $true; sub = 'Giro mais rápido'; item = 'create:large_cogwheel'; q = 2; d = @(
        'Ligue a &eroda d''água&r (&aCreate 1: giro&r) em uma &eengrenagem grande&r encostada em uma &epequena&r na diagonal. Repita o par antes da &ebroca&r (&aCreate 2: fábrica&r).'
        ''
        'Assim o giro chega bem mais rápido na broca usando a mesma roda, igual ao esquema pronto.'
        ''
        'Objetivo: 2 engrenagens grandes.'
    ); p = 'create:cogwheel'; n = 2 }
    @{ t = 'Coleta sem perda'; id = 'Pedra sem fim > Coleta sem perda'; depois = 'Acelerar a broca'; item = 'minecraft:hopper'; d = @(
        'Coloque um &efunil&r direto embaixo do bloco onde o &epedregulho&r nasce, apontando para um &ebaú&r na base.'
        ''
        'Quando a &ebroca&r quebra o bloco, o pedregulho cai direto no funil antes de encostar na &clava&r acima.'
        ''
        'Objetivo: fazer um funil.'
    ) }
    @{ t = 'Teste do gerador'; id = 'Pedra sem fim > Teste do gerador'; depois = 'Coleta sem perda'; item = 'minecraft:cobblestone'; q = 16; d = @(
        'Solte a &bágua&r na roda e confira o baú. O pedregulho precisa nascer, quebrar e entrar no funil sem travar.'
        ''
        'Se a broca parar, veja o esforço com os &eóculos&r (&aCreate 1: giro&r). Espere a máquina produzir 16 pedregulhos.'
        ''
        'Objetivo: 16 pedregulhos.'
    ); p = 'create:belt_connector'; n = 4 }
    @{ t = 'Moer em cascalho'; id = 'Pedra sem fim > Moer em cascalho'; depois = 'Teste do gerador'; marco = $true; sub = 'Etapa de moagem'; item = 'minecraft:gravel'; q = 16; d = @(
        'Puxe o pedregulho do baú com um &efunil de andesito&r sobre uma &eesteira&r ou &ecalha&r até um &emoedor&r (&aCreate 2: fábrica&r).'
        ''
        'Cada &epedregulho&r moído vira &e1 cascalho&r. Tire o cascalho do moedor com uma calha ou funil para a próxima esteira.'
        ''
        'Objetivo: 16 cascalhos.'
    ); p = 'create:andesite_funnel'; n = 2 }
    @{ t = 'Lavar o cascalho'; id = 'Pedra sem fim > Lavar o cascalho'; depois = 'Moer em cascalho'; marco = $true; sub = 'Ferro sem minerar'; item = 'minecraft:iron_nugget'; q = 9; d = @(
        'Ponha um &eventilador&r (&aCreate 2: fábrica&r) soprando através de &bágua&r sobre um &edepósito&r ou esteira devagar com cascalho.'
        ''
        'Cada cascalho lavado tem &e12,5%&r de chance de dar &epepita de ferro&r e &e25%&r de dar &esílex&r. Espere sair o suficiente para 1 lingote.'
        ''
        'Objetivo: 9 pepitas de ferro.'
    ); p = 'create:basin'; n = 1 }
    @{ t = 'Separar o sílex'; id = 'Pedra sem fim > Separar o sílex'; depois = 'Lavar o cascalho'; item = 'minecraft:flint'; q = 8; d = @(
        'O &esílex&r sai com o dobro da chance das pepitas e pode encher o baú rápido se ficar misturado.'
        ''
        'No começo, use um baú grande ou módulo de descarte (&aMochila e baús&r). Com latão, filtre direto no &efunil de latão&r (&aCreate 3: latão&r).'
        ''
        'Objetivo: 8 sílex.'
    ) }
    @{ t = 'Pedra na linha'; id = 'Pedra sem fim > Pedra na linha'; depois = 'Teste do gerador'; opcional = $true; item = 'minecraft:stone'; q = 16; d = @(
        'Quer &epedra&r para construir sem gastar carvão? Desvie parte do pedregulho para um &eventilador&r soprando através de &clava&r (&aCreate 2: fábrica&r).'
        ''
        'O vento quente transforma pedregulho em &epedra&r de graça, em grandes quantidades. Passando de novo, vira pedra lisa.'
        ''
        'Objetivo: 16 pedras.'
    ) }
    @{ t = 'Rodas moedoras'; id = 'Pedra sem fim > Rodas moedoras'; depois = 'Moer em cascalho'; opcional = $true; item = 'minecraft:sand'; q = 16; d = @(
        'Com latão (&aCreate 3: latão&r), troque o moedor por duas &erodas moedoras&r girando uma contra a outra para moer pedregulho muito mais rápido.'
        ''
        'Se passar o &ecascalho&r por elas de novo, cada um vira &e1 areia&r, com &e10%&r de chance de sílex e &e5%&r de argila.'
        ''
        'Objetivo: 16 areias.'
    ) }
    @{ t = 'Bloco de ferro'; id = 'Pedra sem fim > Bloco de ferro'; depois = 'Separar o sílex'; marco = $true; sacola = 'epica'; sub = 'Meta medida'; item = 'minecraft:iron_block'; q = 1; d = @(
        'Hora de provar a farm pronta. Cada &e9 pepitas&r viram 1 lingote, e &e9 lingotes&r fecham &e1 bloco de ferro&r (81 pepitas).'
        ''
        'Jogue as pepitas em uma &ebacia&r sob uma &eprensa&r (&aCreate 2: fábrica&r e &aCreate 3: latão&r) para compactar tudo sozinho.'
        ''
        'Objetivo: 1 bloco de ferro.'
    ); p = 'create:large_water_wheel'; n = 2 }
    @{ t = '> Britadores'; link = 'Create 3: latão > Britadores'; depois = 'Rodas moedoras' }
    @{ t = '> Mais força no giro'; link = 'Farm de comida > Força da farm'; depois = 'Teste do gerador' }
) }
