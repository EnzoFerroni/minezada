@{ t = 'Decorar 4: cercas, luzes e festas'; g = 'Começo'; icone = 'mcwfences:oak_picket_fence'; sub = 'Cercas, luzes, caminhos e enfeites de festa'; m = @(
    @{ t = 'Cerca de estacas'; marco = $true; sub = 'Macaw''s Fences and Walls'; d = @(
        'O &eMacaw''s Fences and Walls&r tem cercas, muros e portões de vários estilos.'
        ''
        'Na &emesa de trabalho&r: &e4 troncos de carvalho&r, &e1 tábua de carvalho&r e &e1 graveto&r. Rende 3 &eCercas de Estacas de Carvalho&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 8 cercas de estacas.'
    ); item = 'mcwfences:oak_picket_fence'; q = 8; p = 'minecraft:iron_bars'; n = 4 }
    @{ t = 'Paliçada'; depois = 'Cerca de estacas'; d = @(
        'A &eCerca de Paliçada de Carvalho&r é alta e fechada.'
        ''
        'Na &emesa de trabalho&r: &e4 troncos de carvalho&r e &e2 tábuas de carvalho&r. Rende 3.'
        ''
        'Objetivo: 1 paliçada.'
    ); item = 'mcwfences:oak_stockade_fence' }
    @{ t = 'Cerca de cavalo'; depois = 'Cerca de estacas'; d = @(
        'A &eCerca de Cavalos de Carvalho&r tem travessas cruzadas.'
        ''
        'Na &emesa de trabalho&r: &e3 troncos de carvalho&r e &e3 gravetos&r. Rende 3.'
        ''
        'Objetivo: 1 cerca de cavalo.'
    ); item = 'mcwfences:oak_horse_fence' }
    @{ t = 'Cerca de arame'; depois = 'Cerca de estacas'; d = @(
        'A &eCerca de Arame de Carvalho&r leva &egrade de ferro&r.'
        ''
        'Aperte &eR&r no item no JEI para ver como fazer na &emesa de trabalho&r.'
        ''
        'Objetivo: 1 cerca de arame.'
    ); item = 'mcwfences:oak_wired_fence' }
    @{ t = 'Portão'; depois = 'Cerca de estacas'; d = @(
        'O &ePortão Curvo de Carvalho&r combina com as cercas.'
        ''
        'Na &emesa de trabalho&r: &e2 troncos de carvalho&r e &e3 tábuas de carvalho&r. Rende 4. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 portão.'
    ); item = 'mcwfences:oak_curved_gate' }
    @{ t = 'Cerca viva'; depois = 'Cerca de estacas'; opcional = $true; d = @(
        'A &eCerca Viva de Carvalho&r é feita de folhas.'
        ''
        'Na &emesa de trabalho&r: &e4 folhas de carvalho&r em quadrado. Rende 4.'
        ''
        'Objetivo: 1 cerca viva.'
    ); item = 'mcwfences:oak_hedge' }
    @{ t = 'Muro de pedra'; depois = 'Cerca de estacas'; opcional = $true; d = @(
        'O &eMuro de Pilares de Pedra&r serve para cercar o terreno.'
        ''
        'Na &emesa de trabalho&r: &e3 tijolos de pedra&r em linha e &e2 pedregulhos&r embaixo, nas pontas. Rende 5.'
        ''
        'Objetivo: 1 muro de pedra.'
    ); item = 'mcwfences:stone_pillar_wall' }
    @{ t = 'Muro com grama'; depois = 'Muro de pedra'; opcional = $true; d = @(
        'O &eMuro de Pedra com Topo de Grama&r tem terra e grama em cima.'
        ''
        'Na &emesa de trabalho&r: &e3 tijolos de pedra&r embaixo, &e1 terra&r no meio de cima e &e2 pedregulhos&r nos cantos de cima. Rende 6.'
        ''
        'Objetivo: 1 muro com grama.'
    ); item = 'mcwfences:stone_grass_topped_wall' }
    @{ t = 'Portão pirâmide'; depois = 'Portão'; opcional = $true; d = @(
        'O &ePortão Pirâmide de Carvalho&r é um portão em forma de pirâmide.'
        ''
        'Na &emesa de trabalho&r: &e4 gravetos&r, &e1 tronco de carvalho&r e &e1 tábua de carvalho&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 portão pirâmide.'
    ); item = 'mcwfences:oak_pyramid_gate' }
    @{ t = 'Poste de rua'; marco = $true; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Macaw''s Lights and Lamps'; d = @(
        'O &eMacaw''s Lights and Lamps&r tem postes, lustres, tochas tiki e luminárias de jardim.'
        ''
        'Na &emesa de trabalho&r, em coluna: &e1 lampião&r, &e1 cerca de madeira&r e &e1 muro de tijolos de pedra&r. Rende 3 &ePostes de Luz&r.'
        ''
        'Objetivo: 1 poste de rua clássico.'
    ); item = 'mcwlights:classic_street_lamp'; p = 'minecraft:glowstone_dust'; n = 4 }
    @{ t = 'Tocha tiki'; depois = 'Poste de rua'; d = @(
        'A &eTocha Tiki de Carvalho&r é uma tocha alta de jardim.'
        ''
        'Na &emesa de trabalho&r: &e1 tocha&r em cima de &e1 cerca de carvalho&r. Rende 1.'
        ''
        'Objetivo: 4 tochas tiki.'
    ); item = 'mcwlights:oak_tiki_torch'; q = 4 }
    @{ t = 'Lustre'; depois = 'Poste de rua'; d = @(
        'O &eCandelabro de Ferro&r pendura no teto.'
        ''
        'Na &emesa de trabalho&r: &e4 lingotes de ferro&r, &e2 favos de mel&r e &e2 linhas&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 lustre.'
    ); item = 'mcwlights:iron_chandelier' }
    @{ t = 'Ventilador de teto'; depois = 'Lustre'; d = @(
        'O &eVentilador de Teto com Luz de Carvalho&r tem luz.'
        ''
        'Na &emesa de trabalho&r: &e1 pepita de ferro&r, &e2 lingotes de ferro&r, &e1 laje de carvalho&r e &e1 pó de pedra-luminosa&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 ventilador de teto.'
    ); item = 'mcwlights:oak_ceiling_fan_light' }
    @{ t = 'Luz de jardim'; depois = 'Poste de rua'; d = @(
        'A &eLuz de Jardim&r ilumina caminhos.'
        ''
        'Na &emesa de trabalho&r: &e3 pepitas de ferro&r, &e1 pó de pedra-luminosa&r e &e1 lingote de ferro&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 4 luzes de jardim.'
    ); item = 'mcwlights:garden_light'; q = 4 }
    @{ t = 'Caminho de tábuas'; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Macaw''s Paths and Pavings'; d = @(
        'O &eMacaw''s Paths and Pavings&r tem caminhos e pisos de vários materiais.'
        ''
        'Na &emesa de trabalho&r, ponha &e1 laje de carvalho&r (sem forma). Rende 3 &eCaminhos de Tábuas de Carvalho&r.'
        ''
        'Objetivo: 8 caminhos de tábuas.'
    ); item = 'mcwpaths:oak_planks_path'; q = 8 }
    @{ t = 'Calçamento'; depois = 'Caminho de tábuas'; d = @(
        'O &ePavimento Quadrado de Pedregulho&r é um piso de pedra.'
        ''
        'Ponha &e1 pedregulho&r no &ecortador de pedras&r. Rende 4.'
        ''
        'Objetivo: 8 calçamentos de pedregulho.'
    ); item = 'mcwpaths:cobblestone_square_paving'; q = 8 }
    @{ t = 'Laje de pedra'; depois = 'Caminho de tábuas'; d = @(
        'O &eLadrilho de Pedra&r é um piso de pedra liso.'
        ''
        'Ponha &e1 tijolo de pedra&r no &ecortador de pedras&r.'
        ''
        'Objetivo: 8 lajes de pedra.'
    ); item = 'mcwpaths:stone_flagstone'; q = 8 }
    @{ t = 'Trilha de terra'; depois = 'Caminho de tábuas'; opcional = $true; d = @(
        'O &eBloco de Caminho de Terra&r é um caminho de terra de bloco inteiro.'
        ''
        'Ponha &e1 terra&r no &ecortador de pedras&r.'
        ''
        'Objetivo: 8 trilhas de terra.'
    ); item = 'mcwpaths:dirt_path_block'; q = 8 }
    @{ t = 'Árvore de Natal'; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Macaw''s Holidays'; d = @(
        'O &eMacaw''s Holidays&r tem decoração de Natal, Halloween e outras datas.'
        ''
        'Para a &eBase de Árvore de Natal&r, na &emesa de trabalho&r: &e4 folhas de abeto&r e &e1 tronco de abeto&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 base de árvore de Natal.'
    ); item = 'mcwholidays:christmas_tree_base' }
    @{ t = 'Guirlanda'; depois = 'Árvore de Natal'; d = @(
        'O &eFestão&r enfeita paredes e portas.'
        ''
        'Na &emesa de trabalho&r: &e3 folhas de abeto&r em linha. Rende 9.'
        ''
        'Objetivo: 1 guirlanda.'
    ); item = 'mcwholidays:garland' }
    @{ t = 'Abóbora esculpida'; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; d = @(
        'A &eAbóbora Esculpida Amigável&r é uma abóbora de Halloween.'
        ''
        'Na &emesa de trabalho&r: &e8 abóboras&r em volta de &e1 picareta de madeira&r. Rende 8.'
        ''
        'Objetivo: 1 abóbora esculpida.'
    ); item = 'mcwholidays:carved_friendly_pumpkin' }
    @{ t = 'Lápide'; depois = 'Abóbora esculpida'; opcional = $true; d = @(
        'A &eLápide&r enfeita cemitérios e casas assombradas.'
        ''
        'Ponha &e1 pedra&r no &ecortador de pedras&r.'
        ''
        'Objetivo: 1 lápide.'
    ); item = 'mcwholidays:gravestone' }
) }
