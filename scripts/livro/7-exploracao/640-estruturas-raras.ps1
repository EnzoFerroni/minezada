@{ t = 'Estruturas raras'; g = 'Exploração'; era = 3; icone = 'minecraft:netherite_sword'; sub = 'Construções gigantes cheias de inimigos e baús para explorar pelo mundo'; m = @(
    @{ t = 'Estruturas gigantes'; id = 'Grandes estruturas > Estruturas gigantes'; marco = $true; depois = ''; sub = 'When Dungeons Arise'; d = @(
        'O mod When Dungeons Arise espalha construções enormes pelo mundo, todas cheias de inimigos e baús.'
        ''
        'Vá com &earmadura de ferro ou melhor&r, comida e amigos. Cada missão mostra o bioma certo, e os &eMapas do Explorador&r de acampamentos de mercador apontam algumas delas.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Moinho dos illagers'; id = 'Grandes estruturas > Moinho dos illagers'; marco = $true; estrutura = 'dungeons_arise:illager_windmill'; depois = 'Estruturas gigantes'; sub = 'Os illagers'; d = @(
        'Este moinho de vento é uma construção dos illagers encontrada em planícies e prados.'
        ''
        'Ataque de longe com um &earco&r e evite entrar sozinho. Você pode fazer o &earco&r na &emesa de trabalho&r apertando &eR&r sobre o item para ver a receita.'
        ''
        'Objetivo: achar um moinho dos illagers.'
    ) }
    @{ t = 'Forte illager'; id = 'Grandes estruturas > Forte illager'; estrutura = 'dungeons_arise:illager_fort'; depois = 'Moinho dos illagers'; d = @(
        'O forte illager é uma construção bem maior que uma casa de illager comum, localizada em biomas de neve e taiga.'
        ''
        'Leve &earmadura de ferro ou melhor&r e comida para enfrentar os inimigos e explorar os baús do forte.'
        ''
        'Objetivo: achar um forte illager.'
    ) }
    @{ t = 'Vila dos bandidos'; id = 'Grandes estruturas > Vila dos bandidos'; estrutura = 'dungeons_arise:bandit_village'; depois = 'Estruturas gigantes'; d = @(
        'A vila de bandidos aparece em biomas de mesa (badlands) e guarda baús protegidos por inimigos.'
        ''
        'Vá equipado com &earmadura&r, leve comida e evite entrar sozinho nessa estrutura perigosa.'
        ''
        'Objetivo: achar uma vila de bandidos.'
    ) }
    @{ t = 'Palácio Shiraz'; id = 'Grandes estruturas > Palácio Shiraz'; opcional = $true; estrutura = 'dungeons_arise:shiraz_palace'; depois = 'Vila dos bandidos'; d = @(
        'O Palácio de Shiraz é uma grande construção localizada no deserto, cheia de inimigos e baús para explorar.'
        ''
        'Um &eMapa do Explorador&r encontrado em baús de acampamentos de mercador pode apontar o caminho até ele.'
        ''
        'Objetivo: achar o palácio Shiraz.'
    ) }
    @{ t = 'Navio pirata fantasma'; id = 'Grandes estruturas > Navio pirata fantasma'; opcional = $true; estrutura = 'dungeons_arise:undead_pirate_ship'; depois = 'Estruturas gigantes'; d = @(
        'Este navio pirata morto-vivo aparece no mar e esconde inimigos e baús para quem quiser explorar.'
        ''
        'Use um &ebarco&r para chegar até ele pela água e leve &earmadura&r e comida antes de embarcar.'
        ''
        'Objetivo: achar um navio pirata fantasma.'
    ) }
    @{ t = 'Monastério'; id = 'Grandes estruturas > Monastério'; opcional = $true; estrutura = 'dungeons_arise:monastery'; depois = 'Estruturas gigantes'; d = @(
        'O mosteiro é uma grande estrutura encontrada em biomas de taigas, colinas e montanhas.'
        ''
        'Explore esses biomas com cuidado e leve &earmadura de ferro ou melhor&r e comida para enfrentar os inimigos lá dentro.'
        ''
        'Objetivo: achar um monastério.'
    ) }
    @{ t = 'Coliseu'; id = 'Grandes estruturas > Coliseu'; marco = $true; estrutura = 'dungeons_arise:coliseum'; depois = 'Estruturas gigantes'; sub = 'Arenas e templos'; d = @(
        'Este coliseu é uma arena grande que surge em biomas de planícies e prados, cheia de inimigos.'
        ''
        'Antes de entrar para explorar os baús, garanta que está com a vida cheia e &ecomida boa&r.'
        ''
        'Objetivo: achar um coliseu.'
    ) }
    @{ t = 'Templo infestado'; id = 'Grandes estruturas > Templo infestado'; estrutura = 'dungeons_arise:infested_temple'; depois = 'Coliseu'; d = @(
        'O templo infestado aparece em biomas de taiga, colinas ou biomas de neve, guardando baús e inimigos.'
        ''
        '&cTome cuidado ao minerar&r: todo bloco infestado solta traças quando é quebrado.'
        ''
        'Objetivo: achar um templo infestado.'
    ) }
    @{ t = 'Torres espinhosas'; id = 'Grandes estruturas > Torres espinhosas'; estrutura = 'dungeons_arise:thornborn_towers'; depois = 'Templo infestado'; d = @(
        'As Torres de Espinhos (Thornborn Towers) são estruturas grandes encontradas nas florestas.'
        ''
        'Como nas outras construções enormes deste mod, vá com &earmadura de ferro ou melhor&r, comida e atenção aos inimigos e baús.'
        ''
        'Objetivo: achar as torres espinhosas.'
    ) }
    @{ t = 'Dirigível'; id = 'Grandes estruturas > Dirigível'; marco = $true; estrutura = 'dungeons_arise:small_blimp'; depois = 'Estruturas gigantes'; sub = 'Estruturas no céu'; d = @(
        'Este pequeno dirigível aparece flutuando acima do chão em vários biomas de terra.'
        ''
        'Como ele fica no alto, leve bastante &eblocos&r para construir uma subida até lá, além de armadura e comida.'
        ''
        'Objetivo: achar um dirigível.'
    ) }
    @{ t = 'Conquistador celeste'; id = 'Grandes estruturas > Conquistador celeste'; opcional = $true; estrutura = 'dungeons_arise:heavenly_conqueror'; depois = 'Dirigível'; d = @(
        'O Conquistador Celestial fica bem no alto do céu, a cerca de 200 blocos de altura.'
        ''
        'Leve muitos &eblocos&r para conseguir subir até ele e vá preparado com armadura e comida para os inimigos.'
        ''
        'Objetivo: achar o conquistador celeste.'
    ) }
    @{ t = 'Asilo da praga'; id = 'Grandes estruturas > Asilo da praga'; marco = $true; estrutura = 'dungeons_arise:plague_asylum'; depois = 'Torres espinhosas'; sub = 'Muito perigoso'; d = @(
        'O Asilo da Peste aparece em florestas, taigas e montanhas e é um lugar muito perigoso.'
        ''
        '&cVá bem preparado&r, levando armadura boa, &epoções&r, comida e amigos para tentar sobreviver lá dentro.'
        ''
        'Objetivo: achar o asilo da praga.'
    ) }
    @{ t = 'Nether mais cheio'; id = 'Nether e End > Nether mais cheio'; mod = @('mns-moogs-nether-structures', 'repurposed-structures-forge'); depois = 'Estruturas gigantes'; d = @(
        'Os mods de estruturas do Moogs e o Repurposed Structures colocam várias &econstruções&r novas pelo Nether.'
        ''
        'Explore a dimensão e encontre pelo menos uma construção diferente que você nunca viu.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Castelo de pedra-negra'; id = 'Nether e End > Castelo de pedra-negra'; estrutura = 'formationsnether:blackstone_castle'; mod = @('formations-nether'); depois = 'Nether mais cheio'; sub = 'Formations Nether'; d = @(
        'O mod &eFormations Nether&r espalha construções pequenas e médias pelo Nether, como castelos, templos e acampamentos.'
        ''
        'Explore o mapa até localizar uma dessas estruturas.'
        ''
        'Objetivo: achar um castelo de pedra-negra.'
    ) }
    @{ t = 'Castelo proibido'; id = 'Nether e End > Castelo proibido'; estrutura = 'incendium:forbidden_castle'; depois = 'Estruturas gigantes'; d = @(
        'O mod &eIncendium&r traz construções novas ao Nether, como o &ecastelo proibido&r, grande e cheio de perigos.'
        ''
        'Essa estrutura aparece no bioma Ash Barrens.'
        ''
        'Objetivo: achar o castelo proibido.'
    ) }
    @{ t = 'Vila piglin'; id = 'Nether e End > Vila piglin'; opcional = $true; estrutura = 'incendium:piglin_village'; depois = 'Castelo proibido'; d = @(
        'Uma &evila de piglins&r do mod &eIncendium&r aparece nas florestas carmesim e distorcida.'
        ''
        'Vista uma peça de armadura de &eouro&r para que os piglins não ataquem.'
        ''
        'Objetivo: achar a vila piglin.'
    ) }
    @{ t = 'Fortaleza dos piglins'; id = 'Nether e End > Fortaleza dos piglins'; opcional = $true; conquista = 'nova_structures:nether/find_donjon'; depois = 'Castelo proibido'; d = @(
        'O mod &eDungeons and Taverns&r adiciona um &edonjon&r dos piglins espalhado pelo Nether.'
        ''
        'Explore a dimensão até encontrar essa estrutura.'
        ''
        'Objetivo: achar o donjon dos piglins.'
    ) }
) }
