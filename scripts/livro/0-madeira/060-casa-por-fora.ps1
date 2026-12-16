@{ t = 'Casa por fora'; g = 'Era da Madeira'; era = 1; icone = 'minecraft:oak_door'; sub = 'Telhados, janelas, portas, cercas e luzes para o exterior da casa.'; m = @(
    @{ t = 'Caminho de tábuas'; id = 'Decorar 4: cercas, luzes e festas > Caminho de tábuas'; item = 'mcwpaths:oak_planks_path'; q = 8; depois = ''; sub = 'Macaw''s Paths and Pavings'; d = @(
        'O &eMacaw''s Paths and Pavings&r traz caminhos e pisos de vários materiais.'
        ''
        'Na &emesa de trabalho&r, &e1 laje de carvalho&r rende 3 &eCaminhos de Tábuas de Carvalho&r. Para piso de pedra, &e1 pedregulho&r no &ecortador de pedras&r rende 4 &ePavimentos Quadrados de Pedregulho&r.'
        ''
        'Objetivo: 8 caminhos de tábuas.'
    ) }
    @{ t = 'Porta nova'; id = 'Decorar 3: portas, pontes e gadgets > Porta nova'; marco = $true; item = 'mcwdoors:oak_cottage_door'; depois = 'Caminho de tábuas'; sub = 'Macaw''s Doors'; d = @(
        'O &eMacaw''s Doors&r traz portas de vários estilos e madeiras usando uma &eestampa&r.'
        ''
        'Na &emesa de trabalho&r, &e4 papéis&r em cruz com &e1 porta de abeto&r no meio rendem 4 &ePortas de Chalé com Estampa&r.'
        ''
        'Junte &e1 tábua de carvalho&r em cima, &e1 estampa&r no meio e &e1 tábua&r embaixo.'
        ''
        'Objetivo: 1 porta de casa de campo.'
    ); p = 'minecraft:oak_planks'; n = 16 }
    @{ t = 'Porta de celeiro'; id = 'Decorar 3: portas, pontes e gadgets > Porta de celeiro'; opcional = $true; item = 'mcwdoors:oak_barn_door'; depois = 'Porta nova'; d = @(
        'A &ePorta de Celeiro de Carvalho&r é uma porta larga e rústica para a casa.'
        ''
        'Na &emesa de trabalho&r, coloque &e2 gravetos&r em cima e &e4 tábuas de carvalho&r embaixo. Essa receita rende 2 unidades.'
        ''
        'Objetivo: 1 porta de celeiro.'
    ) }
    @{ t = 'Alçapão de vidro'; id = 'Construir 2: enfeites e blocos > Alçapão de vidro'; item = 'mcwtrpdoors:oak_glass_trapdoor'; depois = 'Porta nova'; sub = 'Macaw''s Trapdoors'; d = @(
        'O &eAlçapão de Vidro de Carvalho&r deixa a luz passar mesmo fechado. Novos alçapões servem de tampa, janela ou enfeite.'
        ''
        'O &eAlçapão de Celeiro de Carvalho&r usa um &ealçapão de vidro&r na receita. Aperte &eR&r nos itens no JEI para ver as receitas na &emesa de trabalho&r.'
        ''
        'Objetivo: fazer 1 alçapão de vidro de carvalho.'
    ) }
    @{ t = 'Vidro sem borda'; id = 'Decorar 2: telhados, janelas e vidros > Vidro sem borda'; item = 'connectedglass:borderless_glass'; q = 8; depois = 'Alçapão de vidro'; sub = 'Connected Glass'; d = @(
        'O &eVidro Conectado&r junta com os vizinhos e forma uma janela só.'
        ''
        'Na &emesa de trabalho&r, junte &e4 vidros&r em quadrado. A receita rende 4 unidades desse vidro.'
        ''
        'Objetivo: 8 vidros sem borda.'
    ) }
    @{ t = 'Vidro limpo'; id = 'Decorar 2: telhados, janelas e vidros > Vidro limpo'; opcional = $true; item = 'connectedglass:clear_glass'; q = 8; depois = 'Vidro sem borda'; d = @(
        'O &eVidro Límpido&r fica ainda mais limpo que o vidro sem borda da missão anterior.'
        ''
        'Use os &eVidros Conectados&r que você fez para fabricar o &eVidro Límpido&r. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 8 vidros limpos.'
    ) }
    @{ t = 'Janela'; id = 'Decorar 2: telhados, janelas e vidros > Janela'; marco = $true; item = 'mcwwindows:oak_window'; q = 4; depois = 'Vidro sem borda'; sub = 'Macaw''s Windows'; d = @(
        'O &eMacaw''s Windows&r traz janelas, persianas, portinholas e parapeitos.'
        ''
        'Na &emesa de trabalho&r, faça a &eBase de Janela&r com &e8 gravetos&r em volta de &e1 vidro&r, rendendo 4.'
        ''
        'Depois ponha &e4 bases&r em cruz com &e1 tronco de carvalho&r no meio para fazer 4 &eJanelas Redimensionáveis de Carvalho&r.'
        ''
        'Objetivo: 4 janelas de carvalho.'
    ); p = 'minecraft:glass_pane'; n = 8 }
    @{ t = 'Persiana'; id = 'Decorar 2: telhados, janelas e vidros > Persiana'; opcional = $true; item = 'mcwwindows:oak_blinds'; depois = 'Janela'; d = @(
        'As &ePersianas de Carvalho&r abrem e fecham. Clique nelas depois de colocar para ver como se comportam.'
        ''
        'Na &emesa de trabalho&r, junte &e3 lajes de carvalho&r em cima e &e6 gravetos&r embaixo. Rende 3.'
        ''
        'Objetivo: 1 persiana.'
    ) }
    @{ t = 'Escada compacta'; id = 'Construir 2: enfeites e blocos > Escada compacta'; item = 'mcwstairs:oak_compact_stairs'; depois = 'Alçapão de vidro'; sub = 'Macaw''s Stairs'; d = @(
        'Escadas que ocupam menos espaço, com &ecorrimão&r e &esacada&r combinando. O &ecorrimão&r vai nas laterais e muda de estilo com uma &etesoura&r.'
        ''
        'O corrimão é feito a partir da &eSacada de Carvalho&r. Aperte &eR&r nos itens no JEI para ver as receitas na &emesa de trabalho&r.'
        ''
        'Objetivo: fazer 1 escada compacta de carvalho.'
    ); p = 'minecraft:stick'; n = 8 }
    @{ t = 'Telhado de verdade'; id = 'Decorar 2: telhados, janelas e vidros > Telhado de verdade'; marco = $true; item = 'mcwroofs:oak_roof'; q = 8; depois = 'Janela'; sub = 'Macaw''s Roofs'; d = @(
        'O &eMacaw''s Roofs&r tem telhados de várias formas, madeiras e de pedra.'
        ''
        'Na &emesa de trabalho&r, junte &e2 troncos de carvalho&r e &e1 graveto&r para fazer 2 &eTelhados de Carvalho&r. Aperte &eR&r no JEI para ver o desenho ou troque o tronco para outra madeira.'
        ''
        'Objetivo: 8 telhados de carvalho.'
    ); p = 'minecraft:oak_planks'; n = 16 }
    @{ t = 'Sótão'; id = 'Decorar 2: telhados, janelas e vidros > Sótão'; item = 'mcwroofs:oak_attic_roof'; depois = 'Telhado de verdade'; d = @(
        'O &eTelhado de Sótão de Carvalho&r tem janela, pensado para o quarto que fica debaixo do telhado.'
        ''
        'Na &emesa de trabalho&r, junte &e2 troncos de carvalho&r e &e1 vidro&r. Essa receita rende 2.'
        ''
        'Objetivo: 1 telhado de sótão.'
    ) }
    @{ t = 'Cerca de estacas'; id = 'Decorar 4: cercas, luzes e festas > Cerca de estacas'; item = 'mcwfences:oak_picket_fence'; q = 8; depois = 'Caminho de tábuas'; sub = 'Macaw''s Fences and Walls'; d = @(
        'O &eMacaw''s Fences and Walls&r traz cercas, muros e portões.'
        ''
        'Na &emesa de trabalho&r, &e4 troncos de carvalho&r, &e1 tábua de carvalho&r e &e1 graveto&r rendem 3 &eCercas de Estacas de Carvalho&r.'
        ''
        'Para combinar, o &ePortão Curvo de Carvalho&r usa &e2 troncos de carvalho&r e &e3 tábuas de carvalho&r e rende 4. Veja os desenhos com &eR&r no JEI.'
        ''
        'Objetivo: 8 cercas de estacas.'
    ); p = 'minecraft:iron_bars'; n = 4 }
    @{ t = 'Ponte'; id = 'Decorar 3: portas, pontes e gadgets > Ponte'; opcional = $true; item = 'mcwbridges:rope_oak_bridge'; q = 8; depois = 'Cerca de estacas'; sub = 'Macaw''s Bridges'; d = @(
        'O &eMacaw''s Bridges&r tem pontes de corda, madeira, pedra e ferro, incluindo versão em escada.'
        ''
        'Na &emesa de trabalho&r, &e2 linhas&r nos cantos de cima e &e3 lajes de carvalho&r embaixo rendem 4 &ePontes de Corda de Carvalho&r.'
        ''
        'Para uma opção mais firme, faça a &ePonte de Tijolos de Pedra&r colocando &e1 tijolo de pedra&r no &ecortador de pedras&r.'
        ''
        'Objetivo: 8 pontes de corda.'
    ) }
    @{ t = 'Poste de rua'; id = 'Decorar 4: cercas, luzes e festas > Poste de rua'; marco = $true; item = 'mcwlights:classic_street_lamp'; depois = 'Cerca de estacas'; sub = 'Macaw''s Lights and Lamps'; d = @(
        'O &eMacaw''s Lights and Lamps&r traz postes, lustres, tochas tiki e luminárias.'
        ''
        'Em coluna na &emesa de trabalho&r: &e1 lampião&r, &e1 cerca de madeira&r e &e1 muro de tijolos de pedra&r rendem 3 &ePostes de Luz&r.'
        ''
        'Para o teto, o &eCandelabro de Ferro&r usa &e4 lingotes de ferro&r, &e2 favos de mel&r e &e2 linhas&r.'
        ''
        'Objetivo: 1 poste de rua clássico.'
    ); p = 'minecraft:glowstone_dust'; n = 4 }
    @{ t = 'Ventilador de teto'; id = 'Decorar 4: cercas, luzes e festas > Ventilador de teto'; item = 'mcwlights:oak_ceiling_fan_light'; depois = 'Poste de rua'; d = @(
        'O &eVentilador de Teto com Luz de Carvalho&r ilumina o ambiente.'
        ''
        'Na &emesa de trabalho&r, junte &e1 pepita de ferro&r, &e2 lingotes de ferro&r, &e1 laje de carvalho&r e &e1 pó de pedra-luminosa&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 ventilador de teto.'
    ) }
    @{ t = 'Decoração de festas'; id = 'Decorar 4: cercas, luzes e festas > Árvore de Natal'; opcional = $true; item = 'mcwholidays:christmas_tree_base'; depois = 'Poste de rua'; sub = 'Macaw''s Holidays'; d = @(
        'O &eMacaw''s Holidays&r tem decoração de Natal, Halloween e outras datas.'
        ''
        'Na &emesa de trabalho&r, &e4 folhas de abeto&r e &e1 tronco de abeto&r fazem a &eBase de Árvore de Natal&r (veja o desenho com &eR&r no JEI).'
        ''
        'Já &e8 abóboras&r em volta de &e1 picareta de madeira&r rendem 8 &eAbóboras Esculpidas Amigáveis&r.'
        ''
        'Objetivo: 1 base de árvore de Natal.'
    ) }
) }
