@{ t = 'Grandes estruturas'; g = 'Aventura'; icone = 'minecraft:netherite_sword'; sub = 'When Dungeons Arise: castelos, navios e torres gigantes'; m = @(
    @{ t = 'Estruturas gigantes'; marco = $true; sub = 'When Dungeons Arise'; d = @(
        'O &eWhen Dungeons Arise&r espalha construções enormes, cheias de inimigos e baús.'
        ''
        'Vá com &earmadura de ferro ou melhor&r, comida e amigos. Cada missão diz em que bioma procurar. Os &eMapas do Explorador&r (baús de acampamentos de mercador) apontam algumas delas.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Moinho dos illagers'; depois = 'Estruturas gigantes'; marco = $true; sub = 'Os illagers'; d = @(
        'Um &emoinho de vento illager&r, construção dos illagers. Procure em &aplanícies&r e &aprados&r.'
        ''
        'Ataque de longe com arco e não entre sozinho. Dica: o arco é feito na mesa de trabalho (aperte &eR&r no item).'
        ''
        'Objetivo: achar um moinho dos illagers.'
    ); estrutura = 'dungeons_arise:illager_windmill' }
    @{ t = 'Forte illager'; depois = 'Moinho dos illagers'; d = @(
        'Um &eforte illager&r, bem maior que uma casa de illager comum. Procure em &abiomas de neve e taiga&r.'
        ''
        'Objetivo: achar um forte illager.'
    ); estrutura = 'dungeons_arise:illager_fort' }
    @{ t = 'Galé illager'; depois = 'Forte illager'; opcional = $true; d = @(
        'Os illagers também navegam: ache uma &egalé&r (navio grande) no &amar&r. Use um barco ou o mapa (&eM&r) para explorar.'
        ''
        'Objetivo: achar uma galé illager.'
    ); estrutura = 'dungeons_arise:illager_galley' }
    @{ t = 'Vila dos bandidos'; depois = 'Estruturas gigantes'; d = @(
        'Uma &evila de bandidos&r em &abiomas de mesa (badlands)&r. Vá com armadura e não entre sozinho.'
        ''
        'Objetivo: achar uma vila de bandidos.'
    ); estrutura = 'dungeons_arise:bandit_village' }
    @{ t = 'Palácio Shiraz'; depois = 'Vila dos bandidos'; d = @(
        'O &ePalácio de Shiraz&r fica no &adeserto&r. Um &eMapa do Explorador&r de acampamento de mercador pode apontar o caminho.'
        ''
        'Objetivo: achar o palácio Shiraz.'
    ); estrutura = 'dungeons_arise:shiraz_palace' }
    @{ t = 'Coliseu'; depois = 'Estruturas gigantes'; marco = $true; sub = 'Arenas e templos'; d = @(
        'Um &ecoliseu&r grande, em &aplanícies&r e &aprados&r.'
        ''
        'Entre com vida cheia e comida boa.'
        ''
        'Objetivo: achar um coliseu.'
    ); estrutura = 'dungeons_arise:coliseum' }
    @{ t = 'Templo infestado'; depois = 'Coliseu'; d = @(
        'Um &etemplo infestado&r, em &ataiga, colinas ou biomas de neve&r.'
        ''
        'Bloco infestado solta traças quando é quebrado. Cuidado.'
        ''
        'Objetivo: achar um templo infestado.'
    ); estrutura = 'dungeons_arise:infested_temple' }
    @{ t = 'Torres espinhosas'; depois = 'Templo infestado'; d = @(
        'As &eTorres de Espinhos&r (Thornborn Towers) ficam em &aflorestas&r.'
        ''
        'Objetivo: achar as torres espinhosas.'
    ); estrutura = 'dungeons_arise:thornborn_towers' }
    @{ t = 'Asilo da praga'; depois = 'Torres espinhosas'; marco = $true; sub = 'Muito perigoso'; d = @(
        'O &eAsilo da Peste&r aparece em florestas, taigas e montanhas. É perigoso: &cvá bem preparado&r, com armadura boa, poções e amigos.'
        ''
        'Objetivo: achar o asilo da praga.'
    ); estrutura = 'dungeons_arise:plague_asylum' }
    @{ t = 'Navio pirata fantasma'; depois = 'Estruturas gigantes'; d = @(
        'Um &enavio pirata morto-vivo&r no &amar&r. Use um barco e leve armadura.'
        ''
        'Objetivo: achar um navio pirata fantasma.'
    ); estrutura = 'dungeons_arise:undead_pirate_ship' }
    @{ t = 'Farol'; depois = 'Navio pirata fantasma'; opcional = $true; d = @(
        'Um &efarol&r em &apraias ou planícies&r.'
        ''
        'Objetivo: achar um farol.'
    ); estrutura = 'dungeons_arise:lighthouse' }
    @{ t = 'Dirigível'; depois = 'Estruturas gigantes'; marco = $true; sub = 'Estruturas no céu'; d = @(
        'Um &epequeno dirigível&r flutuando acima do chão, em vários biomas de terra. Leve blocos para chegar até ele.'
        ''
        'Objetivo: achar um dirigível.'
    ); estrutura = 'dungeons_arise:small_blimp' }
    @{ t = 'Conquistador celeste'; depois = 'Dirigível'; d = @(
        'O &eConquistador Celestial&r fica bem no alto do céu, a uns 200 blocos de altura. Leve blocos para subir.'
        ''
        'Objetivo: achar o conquistador celeste.'
    ); estrutura = 'dungeons_arise:heavenly_conqueror' }
    @{ t = 'Minas profundas'; depois = 'Estruturas gigantes'; d = @(
        'Um &ecomplexo de mineração&r abandonado, no &asubsolo&r. Cave com cuidado e leve tochas.'
        ''
        'Objetivo: achar um complexo de mineração.'
    ); estrutura = 'dungeons_arise:mining_complex' }
    @{ t = 'Vila dos cogumelos'; depois = 'Minas profundas'; opcional = $true; d = @(
        'Uma &evila de cogumelo&r em &aflorestas&r.'
        ''
        'Objetivo: achar uma vila de cogumelos.'
    ); estrutura = 'dungeons_arise:mushroom_village' }
    @{ t = 'Monastério'; depois = 'Vila dos cogumelos'; opcional = $true; d = @(
        'Um &emosteiro&r em &ataigas, colinas e montanhas&r.'
        ''
        'Objetivo: achar um monastério.'
    ); estrutura = 'dungeons_arise:monastery' }
) }
