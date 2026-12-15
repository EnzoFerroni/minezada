@{ t = 'Agricultura mística 2: addons'; g = 'Começo'; icone = 'mysticalagradditions:insanium_essence'; sub = 'Vasos, Create, cozinha e o nível 6'; m = @(
    @{ t = 'Agricultura conectada'; marco = $true; mod = @('mystical-agriculture'); sub = 'Comece por aqui'; d = @(
        'Faça antes o capítulo &aAgricultura mística&r até ter a primeira semente.'
        ''
        'Aqui as sementes se ligam aos outros mods: o &eVaso de Botânica&r, as máquinas do &eCreate&r e a cozinha do &eFarmer''s Delight&r. Também ficam aqui os cristais de cada nível e o &enível 6&r.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'mysticalagriculture:inferium_farmland'; n = 2 }
    @{ t = 'Semente no vaso'; depois = 'Agricultura conectada'; marco = $true; mod = @('botany-pots-mystical-agriculture-compat'); sub = 'Botany Pots'; d = @(
        'As sementes do Mystical Agriculture crescem no &eVaso de Botânica&r.'
        ''
        'O solo do vaso é uma &eTerra Arada&r de essência. A terra de um nível serve para sementes daquele nível e de níveis abaixo.'
        ''
        'Objetivo: colher uma planta mística em um vaso e clicar em &aConcluir&r.'
    ); p = 'mysticalagriculture:inferium_essence'; n = 16 }
    @{ t = 'Triturar no Create'; depois = 'Semente no vaso'; marco = $true; mod = @('cf:1809837'); sub = 'Create'; d = @(
        'As &eRodas Moedoras&r do Create moem o Minério de Infério em 3 essências (com chance de mais uma) e o Minério de Prosperita em 2 fragmentos (com chance de mais um).'
        ''
        'Semente de recurso sobrando? O &eMoedor&r transforma cada uma em &e2 essências&r dela.'
        ''
        'Objetivo: moer uma semente no Moedor e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Cristal por nível'; depois = 'Agricultura conectada'; marco = $true; mod = @('mystical-agriculture-tiered-crystals'); sub = 'Tiered Crystals'; d = @(
        'Cada nível de essência tem o seu &ecristal&r: Infério, Prudênio, Tértio, Imperita e Suprêmio. O de cada nível pede o cristal do nível anterior na receita.'
        ''
        'O cristal de um nível é o que faz a essência do nível seguinte (o de Prudênio faz a essência de Tértio, e assim por diante). Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Você já fez o Cristal de Infério no capítulo anterior. Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'mysticalagriculture:prosperity_shard'; n = 4 }
    @{ t = 'Cristal de Prudentium'; depois = 'Cristal por nível'; d = @(
        'O segundo cristal leva essências de Prudênio e o Cristal de Infério. Com ele você faz Essência de Tértio.'
        ''
        'Aperte &eU&r no cristal, no JEI, para ver o que ele faz.'
        ''
        'Objetivo: fazer 1 Cristal de Prudênio.'
    ); item = 'matc:prudentium_crystal' }
    @{ t = 'Cristal de Tertium'; depois = 'Cristal de Prudentium'; d = @(
        'O terceiro cristal leva essências de Tértio e o Cristal de Prudênio. Com ele você faz Essência de Imperita.'
        ''
        'Aperte &eR&r no cristal, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Cristal de Tértio.'
    ); item = 'matc:tertium_crystal' }
    @{ t = 'Cristal de Imperium'; depois = 'Cristal de Tertium'; d = @(
        'O quarto cristal leva essências de Imperita e o Cristal de Tértio. Com ele você faz Essência de Suprêmio.'
        ''
        'Aperte &eR&r no cristal, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Cristal de Imperita.'
    ); item = 'matc:imperium_crystal' }
    @{ t = 'Cristal de Supremium'; depois = 'Cristal de Imperium'; d = @(
        'O último cristal da fila leva essências de Suprêmio e o Cristal de Imperita. Com ele você faz Essência de Insânio.'
        ''
        'Aperte &eR&r no cristal, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Cristal de Suprêmio.'
    ); item = 'matc:supremium_crystal' }
    @{ t = 'Faca de essência'; depois = 'Agricultura conectada'; marco = $true; sub = 'Mystical Delight'; d = @(
        'A &eFaca de Inferium&r corta na tábua de corte do Farmer''s Delight. Há uma faca para cada nível de essência.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Faca de Inferium.'
    ); item = 'mysticaldelight:inferium_knife'; p = 'farmersdelight:pie_crust'; n = 1 }
    @{ t = 'Torta de essência'; depois = 'Faca de essência'; opcional = $true; d = @(
        'Cada nível de essência tem uma &etorta&r. A &eTorta de Inferium&r é um bloco: corte com uma faca e saem 4 fatias.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Torta de Inferium.'
    ); item = 'mysticaldelight:inferium_pie' }
    @{ t = 'Ingredientes plantados'; depois = 'Faca de essência'; d = @(
        'O &eAglomerado do Fazendeiro&r junta quatro plantações do Farmer''s Delight (arroz, tomate, repolho e cebola). Ele é o material de uma semente que dá esses ingredientes.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Aglomerado do Fazendeiro.'
    ); item = 'mysticaldelight:crop_agglomeratio' }
    @{ t = 'Insanium'; depois = 'Cristal de Supremium'; marco = $true; sub = 'Mystical Agradditions'; d = @(
        'A &eEssência de Insânio&r é o nível 6, acima de Suprêmio. Ela se faz com essências de Suprêmio e o Cristal de Suprêmio.'
        ''
        'Plantas de nível 6 não soltam segunda semente e não crescem com Fertilizante Místico. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Essência de Insânio.'
    ); item = 'mysticalagradditions:insanium_essence'; p = 'minecraft:diamond_block'; n = 1 }
    @{ t = 'Cristal mestre'; depois = 'Insanium'; sacola = 'epica'; d = @(
        'O &eCristal de Infusão Mestre&r tem durabilidade infinita e serve no lugar do cristal de qualquer nível.'
        ''
        'Neste pacote ele se faz com o Cristal de Suprêmio e essências de Insânio. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Cristal de Infusão Mestre.'
    ); item = 'mysticalagriculture:master_infusion_crystal' }
    @{ t = 'Terra de Insanium'; depois = 'Insanium'; d = @(
        'A &eTerra Arada de Insânio&r é o solo do nível 6. Clique com uma Essência de Insânio em uma terra arada no mundo, ou faça na mesa de trabalho.'
        ''
        'Objetivo: ter 1 Terra Arada de Insânio.'
    ); item = 'mysticalagradditions:insanium_farmland' }
    @{ t = 'Plantar Estrela do Nether'; depois = 'Terra de Insanium'; opcional = $true; sacola = 'epica'; d = @(
        'Sementes de nível 6 só crescem com um &eCatalisador&r embaixo da terra arada. O &eCatalisador de Estrela do Nether&r é o da semente de Estrela do Nether.'
        ''
        'Ele pede Estrelas do Nether, Almas do Wither (o Wither larga ao morrer) e um bloco de diamante. Aperte &eR&r no item, no JEI.'
        ''
        'Objetivo: fazer 1 Catalisador de Estrela do Nether.'
    ); item = 'mysticalagradditions:nether_star_crux' }
    @{ t = 'Paxel'; depois = 'Agricultura conectada'; opcional = $true; d = @(
        'O &ePacachado&r é picareta, machado e pá em uma ferramenta só. O de Infério junta as três ferramentas de Infério.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Pacachado de Infério.'
    ); item = 'mysticalagradditions:inferium_paxel' }
    @{ t = 'Carvão de essência'; depois = 'Agricultura conectada'; opcional = $true; d = @(
        'O &eCarvão de Infério&r é um combustível feito de carvão com Essência de Infério. Há um carvão para cada nível.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Carvão de Infério.'
    ); item = 'mysticalagradditions:inferium_coal' }
) }
