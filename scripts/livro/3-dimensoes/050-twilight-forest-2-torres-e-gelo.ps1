@{ t = 'Twilight Forest 2: torres e gelo'; g = 'Dimensões'; icone = 'twilightforest:knightmetal_ingot'; sub = 'Floresta escura, neve e planaltos'; m = @(
    @{ t = 'Três caminhos'; depois = 'Twilight Forest > Lich'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Depois do Lich a floresta abre dois caminhos novos: a &eFloresta Sombria&r (cavaleiros e torre negra) e a &eFloresta Nevada&r (Iéti e palácio). Você pode fazer em qualquer ordem.'
        ''
        'Vencer o Ur-Ghast, a Rainha da Neve e a Hidra abre os &ePlanaltos&r.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Floresta escura'; depois = 'Três caminhos'; d = @(
        'A &eFloresta Sombria&r tem árvores escuras que bloqueiam a luz. Monstros aparecem mesmo de dia.'
        ''
        '&cLeve tochas e uma arma boa.&r'
        ''
        'Objetivo: visitar a Floresta Sombria.'
    ); bioma = 'twilightforest:dark_forest' }
    @{ t = 'Fortaleza dos cavaleiros'; depois = 'Floresta escura'; d = @(
        'A &eFortaleza do Cavaleiro&r fica dentro da Floresta Sombria. Explore a floresta a pé até o jogo avisar a estrutura.'
        ''
        'Objetivo: entrar na Fortaleza do Cavaleiro.'
    ); estrutura = 'twilightforest:knight_stronghold' }
    @{ t = 'Cavaleiros fantasmas'; depois = 'Fortaleza dos cavaleiros'; forma = 'diamond'; d = @(
        'Na fortaleza vivem os &eCavaleiros Espectrais&r, chefes que deixam um troféu. Derrote todos eles.'
        ''
        'Isso libera os aparelhos da &etorre de carminite&r (a Torre Negra).'
        ''
        'Objetivo: derrotar todos os cavaleiros espectrais.'
    ); conquista = 'twilightforest:progress_knights' }
    @{ t = 'Knightmetal'; depois = 'Cavaleiros fantasmas'; d = @(
        'Os monstros da fortaleza deixam &eFragmentos de Armadura&r. Junte 9 deles na bancada para fazer um &eConjunto de Fragmentos de Armadura&r e leve ele ao forno.'
        ''
        'O resultado é a &eBarra de Metal de Cavaleiro&r, usada em ferramentas e armadura fortes. Aperte &eR&r na barra para ver as receitas.'
        ''
        'Objetivo: 1 barra de metal de cavaleiro.'
    ); item = 'twilightforest:knightmetal_ingot' }
    @{ t = 'Torre escura'; depois = 'Cavaleiros fantasmas'; d = @(
        'A &eTorre Negra&r fica no centro da Floresta Sombria e tem armadilhas dentro. Leve armadura e poções.'
        ''
        'Objetivo: chegar à Torre Negra.'
    ); estrutura = 'twilightforest:dark_tower' }
    @{ t = 'Ur-Ghast'; depois = 'Torre escura'; marco = $true; forma = 'diamond'; sub = 'Chefe da torre escura'; d = @(
        'No topo da torre, mate os ghasts que rodeiam a &eArmadilha de Ghast&r e ative ela. Isso puxa o &eUr-Ghast&r do céu.'
        ''
        'Depois de derrotar o chefe, toque nas lágrimas vermelhas dele para registrar o progresso.'
        ''
        'Objetivo: derrotar o Ur-Ghast.'
    ); mata = 'twilightforest:ur_ghast' }
    @{ t = 'Floresta de neve'; depois = 'Três caminhos'; d = @(
        'A &eFloresta Nevada&r é fria e silenciosa. Leve comida e luz.'
        ''
        'Objetivo: visitar a Floresta Nevada.'
    ); bioma = 'twilightforest:snowy_forest' }
    @{ t = 'Caverna do Yeti'; depois = 'Floresta de neve'; d = @(
        'A &eCaverna do Iéti&r fica na Floresta Nevada.'
        ''
        'Os &eIétis&r de dentro soltam &ePelo Ártico&r, que serve para a armadura.'
        ''
        'Objetivo: entrar na Caverna do Iéti.'
    ); estrutura = 'twilightforest:yeti_cave' }
    @{ t = 'Yeti alfa'; depois = 'Caverna do Yeti'; forma = 'diamond'; sub = 'Floresta de neve'; d = @(
        'Na caverna vive o &eIéti Alfa&r. Ele solta &ePelo de Iéti Alfa&r, que protege do frio da &eGeleira&r.'
        ''
        'Leve armadura e comida. Fique em movimento e bata de longe quando puder.'
        ''
        'Objetivo: derrotar o Iéti Alfa.'
    ); mata = 'twilightforest:alpha_yeti' }
    @{ t = 'Armadura ártica'; depois = 'Yeti alfa'; opcional = $true; d = @(
        'O &ePelo Ártico&r (dos Iétis e Lobos do Inverno) vira armadura. A &eJaqueta Ártica&r usa 8 pelos.'
        ''
        'Aperte &eR&r na jaqueta no JEI para ver o desenho na bancada.'
        ''
        'Objetivo: fazer a Jaqueta Ártica.'
    ); item = 'twilightforest:arctic_chestplate' }
    @{ t = 'Palácio da Aurora'; depois = 'Yeti alfa'; d = @(
        'O &ePalácio Aurora&r fica na &eGeleira do Crepúsculo&r. Explore a neve a pé até o jogo avisar a estrutura.'
        ''
        'Objetivo: chegar ao Palácio Aurora.'
    ); estrutura = 'twilightforest:aurora_palace' }
    @{ t = 'Rainha da Neve'; depois = 'Palácio da Aurora'; marco = $true; forma = 'diamond'; sub = 'Chefe do palácio'; d = @(
        'No topo do palácio está a &eRainha da Neve&r. Leve armadura boa e poções.'
        ''
        'Objetivo: derrotar a Rainha da Neve.'
    ); mata = 'twilightforest:snow_queen' }
    @{ t = 'Planaltos'; depois = @('Ur-Ghast', 'Rainha da Neve', 'Twilight Forest > Hidra'); marco = $true; sub = 'Fim da chuva ácida'; d = @(
        'Matar o &eUr-Ghast&r, a &eRainha da Neve&r e a &eHidra&r limpa a chuva ácida e abre os &ePlanaltos do Crepúsculo&r.'
        ''
        'Objetivo: abrir os Planaltos.'
    ); conquista = 'twilightforest:progress_merge' }
    @{ t = 'Cavernas dos trolls'; depois = 'Planaltos'; d = @(
        'As &eCavernas dos Trolls&r ficam nos Planaltos do Crepúsculo. Lá vivem os &eTrolls&r.'
        ''
        'Mate um troll para ganhar os &eFeijões Mágicos&r.'
        ''
        'Objetivo: entrar em uma Caverna dos Trolls.'
    ); estrutura = 'twilightforest:troll_cave' }
    @{ t = 'Pé de feijão'; depois = 'Cavernas dos trolls'; d = @(
        'Use os &eFeijões Mágicos&r no solo luminoso embaixo das nuvens. Um &ePé de Feijão Enorme&r cresce e leva você até as nuvens.'
        ''
        'Objetivo: subir o Pé de Feijão.'
    ); conquista = 'twilightforest:beanstalk' }
    @{ t = 'Gigante'; depois = 'Pé de feijão'; d = @(
        'Nas nuvens vivem os &eMineiros Gigantes&r. Derrote um e pegue a &ePicareta do Gigante&r que ele solta.'
        ''
        'Objetivo: derrotar um Mineiro Gigante.'
    ); mata = 'twilightforest:giant_miner' }
    @{ t = 'Lâmpada de cinzas'; depois = 'Gigante'; marco = $true; d = @(
        'Volte às Cavernas dos Trolls com a picareta e procure o cofre dos trolls. Lá dentro está a &eLâmpada de Cinzas&r, que queima as barreiras de espinhos.'
        ''
        '&7Por enquanto este é o fim da história do Twilight. O resto dos Planaltos ainda está em construção no mod.&r'
        ''
        'Objetivo: pegar a Lâmpada de Cinzas.'
    ); conquista = 'twilightforest:progress_troll' }
    @{ t = 'Labirinto de sebes'; depois = 'Três caminhos'; opcional = $true; d = @(
        'O &eLabirinto de Cobertura&r tem baús e &eAranhas de Cobertura&r. Ele aparece em bosques e florestas comuns da dimensão.'
        ''
        'Objetivo: entrar no Labirinto de Cobertura.'
    ); estrutura = 'twilightforest:hedge_maze' }
) }
