@{ t = 'Twilight Forest 2: torres e gelo'; g = 'Dimensões'; icone = 'twilightforest:knightmetal_ingot'; sub = 'Floresta escura, neve e planaltos'; m = @(
    @{ t = 'Três caminhos'; depois = 'Twilight Forest > Lich'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Depois do Lich a floresta abre dois caminhos novos: a &eFloresta Escura&r (cavaleiros e Torre Sombria) e a &eFloresta Nevada&r (Iéti e palácio). Você pode fazer em qualquer ordem.'
        ''
        'Vencer o Ur-Ghast, a Rainha Gelada e a Hidra abre as &eTerras Altas&r.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Floresta escura'; depois = 'Três caminhos'; d = @(
        'A &eFloresta Escura&r tem árvores escuras que bloqueiam a luz. Monstros aparecem mesmo de dia.'
        ''
        '&cLeve tochas e uma arma boa.&r'
        ''
        'Objetivo: visitar a Floresta Escura.'
    ); bioma = 'twilightforest:dark_forest' }
    @{ t = 'Fortaleza dos cavaleiros'; depois = 'Floresta escura'; d = @(
        'A &eFortaleza do Cavaleiro&r fica dentro da Floresta Escura. Explore a floresta a pé até achar a estrutura.'
        ''
        'Objetivo: entrar na Fortaleza do Cavaleiro.'
    ); estrutura = 'twilightforest:knight_stronghold' }
    @{ t = 'Cavaleiros fantasmas'; depois = 'Fortaleza dos cavaleiros'; forma = 'diamond'; d = @(
        'Na fortaleza vivem os &eCavaleiros Espectros&r (os Cavaleiros Fantasmas), chefes que deixam um troféu. Derrote todos eles.'
        ''
        'Isso faz os aparelhos da &etorre de carminita&r (a Torre Sombria) obedecerem a você.'
        ''
        'Objetivo: derrotar os Cavaleiros Espectros.'
    ); conquista = 'twilightforest:progress_knights' }
    @{ t = 'Knightmetal'; depois = 'Cavaleiros fantasmas'; d = @(
        'Os Cavaleiros Goblin e outros monstros da floresta deixam &eFragmentos de Armadura&r. Junte 9 deles na bancada para fazer um &eAmontoado de Fragmentos de Armadura&r e leve ele ao forno.'
        ''
        'O resultado é o &eLingote de Metal de Cavaleiro&r, usado em ferramentas e armadura fortes. Aperte &eR&r no lingote para ver as receitas.'
        ''
        'Objetivo: 1 Lingote de Metal de Cavaleiro.'
    ); item = 'twilightforest:knightmetal_ingot' }
    @{ t = 'Torre escura'; depois = 'Cavaleiros fantasmas'; d = @(
        'A &eTorre Sombria&r fica no centro da Floresta Escura e tem armadilhas dentro. Leve armadura e poções.'
        ''
        'Objetivo: chegar à Torre Sombria.'
    ); estrutura = 'twilightforest:dark_tower' }
    @{ t = 'Ur-Ghast'; depois = 'Torre escura'; marco = $true; forma = 'diamond'; sub = 'Chefe da torre escura'; d = @(
        'No topo da torre, mate os ghasts em volta da &eArmadilha de Ghast&r e ative ela. Isso puxa o &eUr-Ghast&r do céu.'
        ''
        'Depois de derrotar o chefe, toque nas &eLágrimas Ardentes&r dele para registrar o progresso.'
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
        'Os &eIétis&r e os Lobos-do-Inverno soltam &ePelo Ártico&r, que serve para a armadura.'
        ''
        'Objetivo: entrar na Caverna do Iéti.'
    ); estrutura = 'twilightforest:yeti_cave' }
    @{ t = 'Yeti alfa'; depois = 'Caverna do Yeti'; forma = 'diamond'; sub = 'Floresta de neve'; d = @(
        'Na caverna vive o &eIéti Alfa&r. Ele solta &ePelo de Iéti Alfa&r, usado para forrar a armadura e se proteger do frio da &eGeleira&r.'
        ''
        'Leve armadura e comida. Fique em movimento e bata de longe quando puder.'
        ''
        'Objetivo: derrotar o Iéti Alfa.'
    ); mata = 'twilightforest:alpha_yeti' }
    @{ t = 'Armadura ártica'; depois = 'Yeti alfa'; opcional = $true; d = @(
        'O &ePelo Ártico&r (dos Iétis e Lobos-do-Inverno) vira armadura. O &ePeitoral Ártico&r usa 8 pelos.'
        ''
        'Aperte &eR&r no peitoral no JEI para ver o desenho na bancada.'
        ''
        'Objetivo: fazer o Peitoral Ártico.'
    ); item = 'twilightforest:arctic_chestplate' }
    @{ t = 'Luvas árticas'; depois = 'Armadura ártica'; opcional = $true; sub = 'Umbral Skies'; d = @(
        'O mod &eUmbral Skies&r liga a Twilight Forest ao Aether e cria &eluvas&r para as armaduras da floresta. Elas vão no espaço de luvas do Aether.'
        ''
        'As &eArctic Mittens&r levam 2 &ePelos Árticos&r. Aperte &eR&r nelas para ver o desenho.'
        ''
        'Objetivo: fazer as Arctic Mittens.'
    ); item = 'umbral_skies:arctic_gloves' }
    @{ t = 'Palácio da Aurora'; depois = 'Yeti alfa'; d = @(
        'O &ePalácio da Aurora&r fica na &eGeleira&r. Explore a neve a pé até achar a estrutura.'
        ''
        'Objetivo: chegar ao Palácio da Aurora.'
    ); estrutura = 'twilightforest:aurora_palace' }
    @{ t = 'Rainha da Neve'; depois = 'Palácio da Aurora'; marco = $true; forma = 'diamond'; sub = 'Chefe do palácio'; d = @(
        'No topo do palácio está a &eRainha Gelada&r (Snow Queen). Leve armadura boa e poções.'
        ''
        'Objetivo: derrotar a Rainha Gelada.'
    ); mata = 'twilightforest:snow_queen' }
    @{ t = 'Planaltos'; depois = @('Ur-Ghast', 'Rainha da Neve', 'Twilight Forest > Hidra'); marco = $true; sub = 'Fim da chuva ácida'; d = @(
        'Matar o &eUr-Ghast&r, a &eRainha Gelada&r e a &eHidra&r acaba com a chuva ácida e prepara você para as &eTerras Altas&r.'
        ''
        'Objetivo: abrir os Planaltos.'
    ); conquista = 'twilightforest:progress_merge' }
    @{ t = 'Cavernas dos trolls'; depois = 'Planaltos'; d = @(
        'As &eCavernas dos Trolls&r ficam nas Terras Altas. Lá vivem os &eTrolls&r.'
        ''
        'Mate um troll para ganhar &eFeijões Mágicos&r.'
        ''
        'Objetivo: entrar em uma Caverna dos Trolls.'
    ); estrutura = 'twilightforest:troll_cave' }
    @{ t = 'Pé de feijão'; depois = 'Cavernas dos trolls'; d = @(
        'Use os &eFeijões Mágicos&r no solo luminoso embaixo das nuvens. Um pé de feijão enorme cresce e leva você até as nuvens.'
        ''
        'Objetivo: subir o Pé de Feijão.'
    ); conquista = 'twilightforest:beanstalk' }
    @{ t = 'Gigante'; depois = 'Pé de feijão'; d = @(
        'Nas nuvens vivem os &eGigantes Mineradores&r. Derrote um e pegue a &ePicareta de Gigante&r que ele solta.'
        ''
        'Objetivo: derrotar um Gigante Minerador.'
    ); mata = 'twilightforest:giant_miner' }
    @{ t = 'Lâmpada de cinzas'; depois = 'Gigante'; marco = $true; d = @(
        'Volte às Cavernas dos Trolls com a picareta e procure o cofre dos trolls. Lá dentro está a &eLâmpada das Cinzas&r, que queima as barreiras de espinhos.'
        ''
        '&7Por enquanto este é o fim da história do Twilight. O resto das Terras Altas ainda está em construção no mod.&r'
        ''
        'Objetivo: pegar a Lâmpada das Cinzas.'
    ); conquista = 'twilightforest:progress_troll' }
    @{ t = 'Labirinto de sebes'; depois = 'Três caminhos'; opcional = $true; d = @(
        'O &eLabirinto de Cercas Vivas&r tem baús e aranhas. Ele aparece em florestas comuns da dimensão.'
        ''
        'Objetivo: entrar no Labirinto de Cercas Vivas.'
    ); estrutura = 'twilightforest:hedge_maze' }
) }
