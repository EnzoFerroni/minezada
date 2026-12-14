@{ t = 'Nether e End'; g = 'Aventura'; icone = 'minecraft:end_crystal'; sub = 'Fortalezas, castelos e a luta com o dragão'; m = @(
    @{ t = 'Fortaleza do Nether'; marco = $true; sub = 'Casa dos blazes'; d = @(
        'A fortaleza do Nether ficou maior e mais bonita (YUNG''s). Procure no Nether, andando com cuidado. Lá nascem os &eblazes&r e os &eesqueletos wither&r.'
        ''
        'Leve armadura boa, blocos para ponte e comida. Cair na lava é o perigo número um.'
        ''
        'Objetivo: achar a fortaleza do Nether.'
    ); estrutura = 'betterfortresses:fortress' }
    @{ t = 'Vara de blaze'; depois = 'Fortaleza do Nether'; d = @(
        'Os blazes voam e atiram bolas de fogo. Use um &earco&r ou bolas de neve, e bata de perto só quando eles descerem.'
        ''
        'Eles deixam a &evara de blaze&r. Na mesa de trabalho ela vira pó de blaze, usado nos olhos de ender.'
        ''
        'Objetivo: 6 varas de blaze.'
    ); item = 'minecraft:blaze_rod'; q = 6 }
    @{ t = 'Seguir o olho'; depois = 'Vara de blaze'; d = @(
        'Faça um &eolho de ender&r e jogue (clique direito): ele voa na direção da fortaleza onde fica o portal do End. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: seguir um olho de ender.'
    ); conquista = 'minecraft:story/follow_ender_eye' }
    @{ t = 'Fortaleza do End'; depois = 'Seguir o olho'; marco = $true; sub = 'Caminho do dragão'; d = @(
        'Esta é a fortaleza do mundo normal, em versão &emaior&r do YUNG''s Better Strongholds. O portal para o End fica no fundo. Use os olhos de ender para achar o caminho.'
        ''
        'Objetivo: achar a fortaleza do End.'
    ); estrutura = 'betterstrongholds:stronghold' }
    @{ t = 'Dragão do Ender'; depois = 'Fortaleza do End'; marco = $true; forma = 'diamond'; sub = 'Ilha do dragão reformulada'; d = @(
        'Entre no portal e enfrente o dragão. Destrua os &ecristais&r nas torres antes de bater nele.'
        ''
        'Leve arco, muitos blocos e um &ebalde de água&r.'
        ''
        'Objetivo: matar o dragão do Ender.'
    ); mata = 'minecraft:ender_dragon'; p = 'minecraft:diamond'; n = 8 }
    @{ t = 'Cidade do End'; depois = 'Dragão do Ender'; marco = $true; sub = 'Ilhas de fora'; d = @(
        'Depois do dragão, jogue uma pérola de ender no portal pequeno que aparece. Ele leva às &eilhas de fora&r, onde ficam as &ecidades do End&r, com baús e navios.'
        ''
        'Objetivo: achar uma cidade do End.'
    ); estrutura = 'minecraft:end_city' }
    @{ t = 'Castelo proibido'; depois = 'Fortaleza do Nether'; d = @(
        'O &eIncendium&r tem estruturas novas no Nether. O &ecastelo proibido&r é uma delas, grande e com muitos inimigos.'
        ''
        'Objetivo: achar o castelo proibido.'
    ); estrutura = 'incendium:forbidden_castle' }
    @{ t = 'Vila piglin'; depois = 'Castelo proibido'; opcional = $true; d = @(
        'Uma &evila de piglins&r do Incendium. Vista uma peça de armadura de &eouro&r para os piglins não atacarem.'
        ''
        'Objetivo: achar a vila piglin.'
    ); estrutura = 'incendium:piglin_village' }
    @{ t = 'Fortaleza dos piglins'; depois = 'Castelo proibido'; opcional = $true; d = @(
        'O &eDungeons and Taverns&r tem um &edonjon&r dos piglins no Nether.'
        ''
        'Objetivo: achar o donjon dos piglins.'
    ); conquista = 'nova_structures:nether/find_donjon' }
    @{ t = 'Elytra'; depois = 'Cidade do End'; marco = $true; d = @(
        'Ache o &enavio&r de uma cidade do End: no fim dele, em uma moldura, fica a &eelytra&r. Vestida no peito, ela deixa você planar. Com foguetes, você voa.'
        ''
        'Objetivo: 1 elytra.'
    ); item = 'minecraft:elytra' }
    @{ t = 'Castelo do End'; depois = 'Dragão do Ender'; opcional = $true; d = @(
        'O &eDungeons and Taverns&r tem um &ecastelo&r nas ilhas de fora do End.'
        ''
        'Objetivo: achar um castelo do End.'
    ); conquista = 'nova_structures:end/find_end_castle' }
    @{ t = 'Navio gigante do End'; depois = 'Dragão do Ender'; opcional = $true; d = @(
        'O mod &eMoogs End Structures&r espalha estruturas pelas ilhas de fora do End. Ache um &enavio gigante&r.'
        ''
        'Objetivo: achar um navio gigante do End.'
    ); estrutura = 'mes:mega_ship' }
    @{ t = 'Esqueleto de dragão'; depois = 'Dragão do Ender'; opcional = $true; d = @(
        'O &eNullscape&r muda o End. Ache um &eesqueleto de dragão&r gigante nas ilhas.'
        ''
        'Objetivo: achar um esqueleto de dragão.'
    ); estrutura = 'nullscape:dragon_skeleton' }
    @{ t = 'Ilha do dragão nova'; depois = 'Fortaleza do End'; mod = @('yungs-better-end-island'); opcional = $true; sub = 'YUNG''s Better End Island'; d = @(
        'O mod &eYUNG''s Better End Island&r reformula a ilha do dragão. Olhe em volta quando chegar ao End.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Castelo de pedra-negra'; depois = 'Fortaleza do Nether'; sub = 'Formations Nether'; mod = @('formations-nether'); d = @(
        'O mod &eFormations Nether&r traz construções pequenas e médias para o Nether, como castelos, templos e acampamentos.'
        ''
        'Objetivo: achar um &ecastelo de pedra-negra&r.'
    ); estrutura = 'formationsnether:blackstone_castle' }
    @{ t = 'Nether mais cheio'; depois = 'Fortaleza do Nether'; mod = @('mns-moogs-nether-structures', 'repurposed-structures-forge'); d = @(
        'Os mods de estruturas do Moogs e o Repurposed Structures colocam &econstruções&r novas no Nether.'
        ''
        'Explore e ache pelo menos uma construção que você nunca viu.'
        ''
        'Clique em &aConcluir&r quando achar.'
    ) }
) }
