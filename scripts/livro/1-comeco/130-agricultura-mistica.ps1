@{ t = 'Agricultura mística'; g = 'Começo'; icone = 'mysticalagriculture:inferium_essence'; sub = 'Mystical Agriculture: plantar minério'; m = @(
    @{ t = 'Minério que se planta'; marco = $true; sub = 'Comece por aqui'; d = @(
        'O &eMystical Agriculture&r faz &esementes de recursos&r: ferro, carvão, diamante e até bichos. Elas crescem como trigo e dão o recurso de volta.'
        ''
        'Tudo começa com a &eEssência de Infério&r. Ache o &eMinério de Infério&r no mundo, entre Y -32 e 64, ou mate criaturas: elas também soltam essência.'
        ''
        'Os níveis se chamam Infério, Prudênio, Tértio, Imperita e Suprêmio. Os títulos das missões usam o nome em inglês (Inferium, Prudentium, Tertium, Imperium e Supremium).'
        ''
        'Aperte &eU&r em uma essência, no JEI, para ver para que ela serve.'
        ''
        'Objetivo: 16 Essências de Infério.'
    ); item = 'mysticalagriculture:inferium_essence'; q = 16; p = 'mysticalagriculture:inferium_essence'; n = 16 }
    @{ t = 'Livro da agricultura'; depois = 'Minério que se planta'; opcional = $true; sub = 'Tutorial do mod'; d = @(
        'O &eguia do Mystical Agriculture&r mostra as sementes, as essências, as máquinas e como subir de nível.'
        ''
        'Pegue o seu como prêmio desta missão e clique com o botão direito para abrir.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'patchouli:guide_book'; livro = 'mysticalagriculture:guide' }
    @{ t = 'Prosperidade'; depois = 'Minério que se planta'; d = @(
        'O &eMinério de Prosperita&r fica fundo, entre Y -60 e 24. Fundido na fornalha, ele dá &eFragmentos de Prosperita&r.'
        ''
        'Os fragmentos entram em quase tudo: a &eSemente Base de Prosperita&r, o corpo de toda semente de recurso, leva 4 deles em volta de uma semente de trigo.'
        ''
        'Objetivo: 8 Fragmentos de Prosperita.'
    ); item = 'mysticalagriculture:prosperity_shard'; q = 8 }
    @{ t = 'Cristal de infusão'; depois = 'Prosperidade'; marco = $true; sub = 'Subir de nível'; d = @(
        'O Cristal de Infusão original foi trocado por &eum cristal para cada nível&r: Infério, Prudênio, Tértio, Imperita e Suprêmio.'
        ''
        'O primeiro é o &eCristal de Infério&r. A receita passa por uma Gema de Infério, que leva uma Gema de Prosperita (e ela pede um diamante). Aperte &eR&r no cristal, no JEI, para ver tudo.'
        ''
        'Para subir de nível, cada essência pede o cristal do nível anterior. Os próximos cristais estão no capítulo &aAgricultura mística 2: addons&r.'
        ''
        'Objetivo: fazer 1 Cristal de Infério.'
    ); item = 'matc:inferium_crystal'; p = 'minecraft:gold_ingot'; n = 2 }
    @{ t = 'Altar de infusão'; depois = 'Cristal de infusão'; marco = $true; sub = 'Onde as sementes nascem'; d = @(
        'O &eAltar de Infusão&r é uma estrutura de fabricação, usada para criar as sementes de recurso. Ele fica no centro de &e8 Pedestais de Infusão&r.'
        ''
        'Ponha o altar no chão: o jogo mostra onde vão os pedestais. Você ganha 8 pedestais de prêmio.'
        ''
        'Aperte &eR&r no altar para ver a receita.'
        ''
        'Objetivo: fazer 1 Altar de Infusão.'
    ); item = 'mysticalagriculture:infusion_altar'; p = 'mysticalagriculture:infusion_pedestal'; n = 8 }
    @{ t = 'Varinha'; depois = 'Altar de infusão'; d = @(
        'A &eVarinha&r liga o altar: com a receita montada, clique com o botão direito no altar. Um sinal de redstone também liga.'
        ''
        'Aperte &eR&r na varinha, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Varinha.'
    ); item = 'mysticalagriculture:wand' }
    @{ t = 'Primeira semente'; depois = 'Varinha'; marco = $true; sub = 'A primeira colheita'; d = @(
        'Comece pela &eSemente de Infério&r, que dá mais essência. Plante em qualquer terra arada e espere crescer.'
        ''
        'Depois faça uma semente de recurso (ferro, carvão): aperte &eR&r na semente, no JEI. Ela usa o material do recurso, a essência dele e uma Semente Base de Prosperita. Na planta pronta, o recurso cai.'
        ''
        'Colheu a primeira? Clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 8 }
    @{ t = 'Prudentium'; depois = 'Cristal de infusão'; d = @(
        'Prudênio é o segundo nível de essência. Para subir, você usa o &eCristal de Infério&r junto de essências de Infério. Aperte &eR&r na essência, no JEI, para ver a receita.'
        ''
        'Sementes melhores pedem essência de nível mais alto. Aperte &eU&r na essência para ver quais.'
        ''
        'Objetivo: 8 Essências de Prudênio.'
    ); item = 'mysticalagriculture:prudentium_essence'; q = 8 }
    @{ t = 'Tertium'; depois = 'Prudentium'; d = @(
        'Tértio é o terceiro nível. Ele pede o &eCristal de Prudênio&r, que fica no capítulo &aAgricultura mística 2: addons&r.'
        ''
        'Aperte &eR&r na essência, no JEI, para ver a receita.'
        ''
        'Objetivo: 8 Essências de Tértio.'
    ); item = 'mysticalagriculture:tertium_essence'; q = 8 }
    @{ t = 'Imperium'; depois = 'Tertium'; d = @(
        'Imperita é o quarto nível. Ela pede o &eCristal de Tértio&r, do capítulo &aAgricultura mística 2: addons&r.'
        ''
        'Aperte &eR&r na essência, no JEI, para ver a receita.'
        ''
        'Objetivo: 8 Essências de Imperita.'
    ); item = 'mysticalagriculture:imperium_essence'; q = 8 }
    @{ t = 'Supremium'; depois = 'Imperium'; marco = $true; sacola = 'epica'; d = @(
        'Suprêmio é o nível mais alto comum. Ele pede o &eCristal de Imperita&r, do capítulo &aAgricultura mística 2: addons&r.'
        ''
        'Com essência de Suprêmio você faz o bloco para o Suprêmio Desperto, mais adiante. O Cristal de Infusão Mestre, que nunca gasta, também vem do capítulo dos addons.'
        ''
        'Objetivo: 8 Essências de Suprêmio.'
    ); item = 'mysticalagriculture:supremium_essence'; q = 8; p = 'mysticalagriculture:supremium_essence'; n = 4 }
    @{ t = 'Terra mística'; depois = 'Primeira semente'; d = @(
        'A &eTerra Arada de Infério&r rende mais. Clique com uma Essência de Infério em uma terra arada no mundo, ou faça na mesa de trabalho.'
        ''
        'Plantas em qualquer terra arada de essência têm 10% de chance de soltar uma segunda semente. Na terra do mesmo nível da semente, são mais 10%.'
        ''
        'Objetivo: 4 Terras Aradas de Infério.'
    ); item = 'mysticalagriculture:inferium_farmland'; q = 4 }
    @{ t = 'Acelerador'; depois = 'Terra mística'; d = @(
        'O &eAcelerador de Crescimento&r faz a planta que fica acima dele crescer mais rápido. Ponha ele &eembaixo da terra arada&r, dentro do alcance que o item mostra.'
        ''
        'Dá para empilhar vários. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Acelerador de Crescimento de Infério.'
    ); item = 'mysticalagriculture:inferium_growth_accelerator' }
    @{ t = 'Fertilizante místico'; depois = 'Terra mística'; opcional = $true; d = @(
        'O &eFertilizante Místico&r faz uma plantação ou muda crescer na hora, até as sementes de recurso. Use na planta.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita. Cada receita rende 4.'
        ''
        'Objetivo: 4 Fertilizantes Místicos.'
    ); item = 'mysticalagriculture:mystical_fertilizer'; q = 4 }
    @{ t = 'Ferramentas de essência'; depois = 'Prudentium'; d = @(
        'A &eFoice&r colhe ou destrói uma área de plantas de uma vez. Foices de nível mais alto têm área maior.'
        ''
        'A Foice de Infério se faz a partir de uma &eFoice de Diamante&r, com gemas e lingotes de Infério. Aperte &eR&r no item, no JEI.'
        ''
        'Objetivo: fazer 1 Foice de Infério.'
    ); item = 'mysticalagriculture:inferium_sickle' }
    @{ t = 'Mesa de melhorias'; depois = 'Ferramentas de essência'; opcional = $true; d = @(
        'A &eMesa de Ajustes&r põe &eaprimoramentos&r nas ferramentas e armaduras de essência.'
        ''
        'Ela leva &ePó de Almalio&r, que sai de fundir o Minério de Almalio. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Mesa de Ajustes.'
    ); item = 'mysticalagriculture:tinkering_table' }
    @{ t = 'Sementes de bichos'; depois = 'Primeira semente'; sub = 'Almas'; d = @(
        'Sementes de bichos (vaca, creeper, blaze) pedem &ealmas&r. A &eAdaga de Almalio&r coleta a alma da criatura que ela mata, e o &eJarro de Almas&r guarda. Um jarro cheio vira semente do bicho.'
        ''
        'O &eMinério de Almalio&r nasce em veios de Pedra das Almas, no Nether. Fundido, dá Pó de Almalio.'
        ''
        'Aperte &eR&r no jarro e na adaga, no JEI, para ver as receitas.'
        ''
        'Objetivo: fazer 1 Jarro de Almas.'
    ); item = 'mysticalagriculture:soul_jar'; p = 'mysticalagriculture:soulium_dagger' }
    @{ t = 'Fábrica de essência'; depois = 'Primeira semente'; opcional = $true; d = @(
        'A &eColheitadeira&r colhe sozinha as plantas prontas e planta de novo. Ela funciona com &ecombustível sólido&r e guarda tudo em um inventário próprio.'
        ''
        'Leva uma &eEstrutura de Máquina&r e duas Gadanhas de Diamante na receita. Aperte &eR&r no item, no JEI.'
        ''
        'Objetivo: fazer 1 Colheitadeira.'
    ); item = 'mysticalagriculture:harvester' }
    @{ t = 'Reprocessador de sementes'; depois = 'Fábrica de essência'; opcional = $true; d = @(
        'O &eReprocessador de Semente&r transforma semente sobrando em essência. Ele também usa combustível sólido.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Reprocessador de Semente.'
    ); item = 'mysticalagriculture:seed_reprocessor' }
    @{ t = 'Supremium desperto'; depois = 'Supremium'; opcional = $true; marco = $true; sacola = 'epica'; sub = 'O fim do mod'; d = @(
        'O &eSuprêmio Desperto&r é o material mais forte do mod. Ele sai do &eAltar de Despertar&r, uma estrutura com 4 Pedestais de Despertar e 4 Recipientes de Essência em volta.'
        ''
        'Você infunde um &eBloco de Suprêmio&r com 4 &ePó Cognitivo&r e 10 essências de cada elemento (Ar, Terra, Água e Fogo). O pó cai do Wither e do Dragão do Ender mortos com uma arma de essência encantada com Iluminação Mística.'
        ''
        'Desfazer o Bloco de Suprêmio Desperto dá 9 essências. Aperte &eR&r no bloco, no JEI, para ver tudo.'
        ''
        'Objetivo: fazer 1 Essência de Suprêmio Desperto.'
    ); item = 'mysticalagriculture:awakened_supremium_essence' }
) }
