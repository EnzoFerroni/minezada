@{ t = 'Twilight 2'; g = 'Era do Nether'; era = 4; icone = 'twilightforest:knightmetal_ingot'; sub = 'Floresta Escura, neve e Terras Altas'; m = @(
    @{ t = 'Três caminhos'; id = 'Twilight Forest 2: torres e gelo > Três caminhos'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'Depois do Lich, a floresta abre dois caminhos novos: a &eFloresta Escura&r (cavaleiros e Torre Sombria) e a &eFloresta Nevada&r (Iéti e palácio), em qualquer ordem.'
        ''
        'Derrotar o &eUr-Ghast&r, a &eRainha Gelada&r e a &eHidra&r abre as &eTerras Altas&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Fortaleza do Cavaleiro'; id = 'Twilight Forest 2: torres e gelo > Fortaleza dos cavaleiros'; opcional = $true; estrutura = 'twilightforest:knight_stronghold'; depois = 'Três caminhos'; d = @(
        'A &eFortaleza do Cavaleiro&r fica dentro da &eFloresta Escura&r.'
        ''
        'Explore a floresta a pé até achar a estrutura e entrar nela.'
        ''
        'Objetivo: entrar na Fortaleza do Cavaleiro.'
    ) }
    @{ t = 'Cavaleiros Espectros'; id = 'Twilight Forest 2: torres e gelo > Cavaleiros fantasmas'; conquista = 'twilightforest:progress_knights'; forma = 'diamond'; depois = 'Fortaleza do Cavaleiro'; d = @(
        'Na &eFloresta Escura&r, árvores escuras bloqueiam a luz e monstros aparecem mesmo de dia. &cLeve tochas e uma arma boa.&r'
        ''
        'Na fortaleza vivem os &eCavaleiros Espectros&r (Cavaleiros Fantasmas). Derrote todos eles para os aparelhos da &eTorre Sombria&r obedecerem a você.'
        ''
        'Objetivo: derrotar os Cavaleiros Espectros.'
    ) }
    @{ t = 'Metal de Cavaleiro'; id = 'Twilight Forest 2: torres e gelo > Knightmetal'; opcional = $true; item = 'twilightforest:knightmetal_ingot'; depois = 'Cavaleiros Espectros'; d = @(
        'Monstros da floresta deixam &eFragmentos de Armadura&r. Junte 9 na bancada para fazer um &eAmontoado de Fragmentos de Armadura&r e leve ao forno.'
        ''
        'Isso gera o &eLingote de Metal de Cavaleiro&r, usado em ferramentas e armadura fortes. Aperte &eR&r no lingote para ver receitas.'
        ''
        'Objetivo: 1 Lingote de Metal de Cavaleiro.'
    ) }
    @{ t = 'Torre Sombria'; id = 'Twilight Forest 2: torres e gelo > Torre escura'; estrutura = 'twilightforest:dark_tower'; depois = 'Cavaleiros Espectros'; d = @(
        'A &eTorre Sombria&r fica no centro da &eFloresta Escura&r e tem armadilhas dentro. &cLeve armadura e poções para enfrentar o caminho.&r'
        ''
        'Objetivo: chegar à Torre Sombria.'
    ) }
    @{ t = 'Ur-Ghast'; id = 'Twilight Forest 2: torres e gelo > Ur-Ghast'; marco = $true; forma = 'diamond'; mata = 'twilightforest:ur_ghast'; depois = 'Torre Sombria'; sub = 'Chefe da Torre Sombria'; d = @(
        'No topo da torre, mate os ghasts em volta da &eArmadilha de Ghast&r e ative ela para puxar o &eUr-Ghast&r do céu.'
        ''
        'Após vencer o chefe, toque nas &eLágrimas Ardentes&r dele para registrar o progresso.'
        ''
        'Objetivo: derrotar o Ur-Ghast.'
    ) }
    @{ t = 'Caverna do Iéti'; id = 'Twilight Forest 2: torres e gelo > Caverna do Yeti'; opcional = $true; estrutura = 'twilightforest:yeti_cave'; depois = 'Três caminhos'; d = @(
        'A &eCaverna do Iéti&r fica na &eFloresta Nevada&r.'
        ''
        'Lá, os &eIétis&r e os Lobos-do-Inverno soltam &ePelo Ártico&r, material usado para fazer armadura.'
        ''
        'Objetivo: entrar na Caverna do Iéti.'
    ) }
    @{ t = 'Iéti Alfa'; id = 'Twilight Forest 2: torres e gelo > Yeti alfa'; forma = 'diamond'; mata = 'twilightforest:alpha_yeti'; depois = 'Caverna do Iéti'; sub = 'Floresta Nevada'; d = @(
        'Na caverna vive o &eIéti Alfa&r. Ele solta &ePelo de Iéti Alfa&r, usado para forrar a armadura contra o frio da &eGeleira&r.'
        ''
        '&cLeve armadura e comida. Fique em movimento e bata de longe quando puder.&r'
        ''
        'Objetivo: derrotar o Iéti Alfa.'
    ) }
    @{ t = 'Armadura Ártica'; id = 'Twilight Forest 2: torres e gelo > Armadura ártica'; opcional = $true; item = 'twilightforest:arctic_chestplate'; depois = 'Iéti Alfa'; sub = 'Umbral Skies'; d = @(
        'O &ePeitoral Ártico&r usa 8 &ePelos Árticos&r. As &eLuvas Árticas&r, do mod &eUmbral Skies&r, vão no espaço de luvas do Aether e usam 2.'
        ''
        'Aperte &eR&r nos itens para ver o desenho na bancada.'
        ''
        'Objetivo: fazer o Peitoral Ártico e as Luvas Árticas.'
    ) }
    @{ t = 'Palácio da Aurora'; id = 'Twilight Forest 2: torres e gelo > Palácio da Aurora'; estrutura = 'twilightforest:aurora_palace'; depois = 'Iéti Alfa'; d = @(
        'O &ePalácio da Aurora&r fica dentro da região da &eGeleira&r.'
        ''
        'Explore a neve a pé até encontrar a entrada dessa estrutura.'
        ''
        'Objetivo: chegar ao Palácio da Aurora.'
    ) }
    @{ t = 'Rainha Gelada'; id = 'Twilight Forest 2: torres e gelo > Rainha da Neve'; marco = $true; forma = 'diamond'; mata = 'twilightforest:snow_queen'; depois = 'Palácio da Aurora'; sub = 'Chefe do palácio'; d = @(
        'No topo do &ePalácio da Aurora&r espera a &eRainha Gelada&r (Snow Queen).'
        ''
        '&cLeve armadura boa e poções suficientes antes de iniciar a luta.&r'
        ''
        'Objetivo: derrotar a Rainha Gelada.'
    ) }
    @{ t = 'Planaltos'; id = 'Twilight Forest 2: torres e gelo > Planaltos'; marco = $true; conquista = 'twilightforest:progress_merge'; depois = 'Rainha Gelada'; sub = 'Fim da chuva ácida'; d = @(
        'Derrotar o &eUr-Ghast&r, a &eRainha Gelada&r e a &eHidra&r acaba com a chuva ácida da floresta.'
        ''
        'Com esses três chefes vencidos, o caminho fica aberto para você entrar nas &eTerras Altas&r.'
        ''
        'Objetivo: abrir os Planaltos.'
    ) }
    @{ t = 'Cavernas dos Trolls'; id = 'Twilight Forest 2: torres e gelo > Cavernas dos trolls'; estrutura = 'twilightforest:troll_cave'; depois = 'Planaltos'; d = @(
        'As &eCavernas dos Trolls&r ficam nas &eTerras Altas&r e abrigam os &eTrolls&r.'
        ''
        'Mate um troll por lá para conseguir &eFeijões Mágicos&r e seguir adiante.'
        ''
        'Objetivo: entrar em uma Caverna dos Trolls.'
    ) }
    @{ t = 'Pé de Feijão'; id = 'Twilight Forest 2: torres e gelo > Pé de feijão'; conquista = 'twilightforest:beanstalk'; depois = 'Cavernas dos Trolls'; d = @(
        'Use os &eFeijões Mágicos&r no solo luminoso que fica embaixo das nuvens.'
        ''
        'Um pé de feijão enorme cresce na hora e leva você até lá em cima.'
        ''
        'Objetivo: subir o Pé de Feijão.'
    ) }
    @{ t = 'Gigante Minerador'; id = 'Twilight Forest 2: torres e gelo > Gigante'; mata = 'twilightforest:giant_miner'; depois = 'Pé de Feijão'; d = @(
        'Nas nuvens acima do pé de feijão vivem os &eGigantes Mineradores&r.'
        ''
        'Derrote um deles e pegue a &ePicareta de Gigante&r que ele solta.'
        ''
        'Objetivo: derrotar um Gigante Minerador.'
    ) }
    @{ t = 'Lâmpada das Cinzas'; id = 'Twilight Forest 2: torres e gelo > Lâmpada de cinzas'; marco = $true; conquista = 'twilightforest:progress_troll'; depois = 'Gigante Minerador'; d = @(
        'Volte às &eCavernas dos Trolls&r com a picareta e procure o cofre dos trolls. Lá dentro está a &eLâmpada das Cinzas&r, que queima barreiras de espinhos.'
        ''
        'Por enquanto este é o fim da história do Twilight, pois o resto das Terras Altas ainda está em construção no mod.'
        ''
        'Objetivo: pegar a Lâmpada das Cinzas.'
    ) }
) }
