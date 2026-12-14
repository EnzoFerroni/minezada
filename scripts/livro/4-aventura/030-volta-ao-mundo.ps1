@{ t = 'Volta ao mundo'; g = 'Aventura'; icone = 'minecraft:compass'; sub = 'Biomas novos do Terralith, Biomes O'' Plenty e mais'; m = @(
    @{ t = 'Mundo novo'; marco = $true; sub = 'Comece a explorar'; d = @(
        'O &eTerralith&r, o &eBiomes O'' Plenty&r e o &eTectonic&r mudaram o relevo e os biomas do mundo. Cada missão abaixo manda você visitar um bioma.'
        'Para achar um bioma, faça a &eNature''s Compass&r: 4 mudas, 4 troncos e 1 bússola na mesa de trabalho (aperte &eR&r para ver).'
        'Segure a bússola, clique com o botão direito, escolha o bioma na lista (&eSelect Biome&r) e aperte &eStart Search&r. Ela aponta o caminho.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Cerejeiras'; depois = 'Mundo novo'; d = @(
        'Vale das cerejeiras do Terralith (Sakura Valley). Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar o vale das cerejeiras.'
    ); bioma = 'terralith:sakura_valley' }
    @{ t = 'Cânion vermelho'; depois = 'Cerejeiras'; d = @(
        'O Bryce Canyon do Terralith. Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar o cânion vermelho.'
    ); bioma = 'terralith:bryce_canyon' }
    @{ t = 'Vulcão'; depois = 'Cânion vermelho'; d = @(
        'A cratera vulcânica do Terralith (Volcanic Crater). Tome cuidado com lava na beirada.'
        ''
        'Objetivo: visitar a cratera do vulcão.'
    ); bioma = 'terralith:volcanic_crater' }
    @{ t = 'Ilhas no céu'; depois = 'Vulcão'; marco = $true; sub = 'No alto'; d = @(
        'As Skylands (Summer) do Terralith ficam no alto. Procure pela bússola e leve blocos para fazer uma ponte.'
        ''
        'Objetivo: visitar as ilhas no céu.'
    ); bioma = 'terralith:skylands_summer' }
    @{ t = 'Penhascos brancos'; depois = 'Ilhas no céu'; opcional = $true; d = @(
        'White Cliffs do Terralith, na beira do mar. Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar os penhascos brancos.'
    ); bioma = 'terralith:white_cliffs' }
    @{ t = 'Oásis'; depois = 'Penhascos brancos'; opcional = $true; d = @(
        'O Desert Oasis do Terralith fica dentro do deserto. Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar o oásis.'
    ); bioma = 'terralith:desert_oasis' }
    @{ t = 'Floresta de sequoias'; depois = 'Mundo novo'; d = @(
        'O Redwood Forest do Biomes O'' Plenty. Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar a floresta de sequoias.'
    ); bioma = 'biomesoplenty:redwood_forest' }
    @{ t = 'Sequoia'; depois = 'Floresta de sequoias'; d = @(
        'Quebre troncos de sequoia com um machado. É madeira nova para construir: aperte &eR&r para ver o que dá para fazer com ela.'
        ''
        'Objetivo: 16 troncos de sequoia.'
    ); item = 'biomesoplenty:redwood_log'; q = 16 }
    @{ t = 'Bosque místico'; depois = 'Sequoia'; d = @(
        'O Mystic Grove do Biomes O'' Plenty. Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar o bosque místico.'
    ); bioma = 'biomesoplenty:mystic_grove' }
    @{ t = 'Campo de lavanda'; depois = 'Bosque místico'; opcional = $true; d = @(
        'O Lavender Field do Biomes O'' Plenty. Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar o campo de lavanda.'
    ); bioma = 'biomesoplenty:lavender_field' }
    @{ t = 'Fontes termais'; depois = 'Campo de lavanda'; opcional = $true; d = @(
        'Os Hot Springs do Biomes O'' Plenty. Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar as fontes termais.'
    ); bioma = 'biomesoplenty:hot_springs' }
    @{ t = 'Vale da origem'; depois = 'Fontes termais'; opcional = $true; d = @(
        'O Origin Valley do Biomes O'' Plenty. Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar o vale da origem.'
    ); bioma = 'biomesoplenty:origin_valley' }
    @{ t = 'Vulcão do Biomes'; depois = 'Vale da origem'; opcional = $true; d = @(
        'O Volcano do Biomes O'' Plenty. Procure pela bússola de biomas e tome cuidado com a lava.'
        ''
        'Objetivo: visitar o vulcão.'
    ); bioma = 'biomesoplenty:volcano' }
    @{ t = 'Quartzo rosa'; depois = 'Vulcão do Biomes'; opcional = $true; d = @(
        'O quartzo rosa vem de cachos de cristal (rose quartz cluster). Quebre um cacho com uma picareta para pegar os pedaços.'
        'Aperte &eR&r no pedaço para ver o que ele faz.'
        ''
        'Objetivo: 1 pedaço de quartzo rosa.'
    ); item = 'biomesoplenty:rose_quartz_chunk' }
    @{ t = 'Selva subterrânea'; depois = 'Mundo novo'; marco = $true; sub = 'Cavernas'; d = @(
        'A Underground Jungle do Terralith fica dentro de uma caverna. Procure pela bússola de biomas e leve tochas.'
        ''
        'Objetivo: visitar a selva subterrânea.'
    ); bioma = 'terralith:cave/underground_jungle' }
    @{ t = 'Cânion de cristal'; depois = 'Selva subterrânea'; marco = $true; sub = 'Galosphere'; d = @(
        'O &eGalosphere&r tem as Crystal Canyons, cavernas com cristais de &eallurite&r e &elumiere&r. Procure pela bússola de biomas e leve tochas.'
        ''
        'Objetivo: visitar o cânion de cristal.'
    ); bioma = 'galosphere:crystal_canyons' }
    @{ t = 'Cristal de allurite'; depois = 'Cânion de cristal'; opcional = $true; d = @(
        'Pegue um fragmento de &eallurite&r nos cristais do cânion. 4 fragmentos fazem um bloco de allurite (aperte &eR&r para ver os usos).'
        ''
        'Objetivo: 1 fragmento de allurite.'
    ); item = 'galosphere:allurite_shard' }
    @{ t = 'Cavernas de sal rosa'; depois = 'Cânion de cristal'; d = @(
        'As Pink Salt Caves do Galosphere. Procure pela bússola de biomas e leve tochas.'
        ''
        'Objetivo: visitar as cavernas de sal rosa.'
    ); bioma = 'galosphere:pink_salt_caves' }
    @{ t = 'Paládio'; depois = 'Cavernas de sal rosa'; d = @(
        'O &epaládio&r é o metal do Galosphere. Cave o minério de paládio e derreta o bruto em um alto-forno (blast furnace) para ter o lingote.'
        ''
        'Objetivo: 1 lingote de paládio.'
    ); item = 'galosphere:palladium_ingot' }
    @{ t = 'Capacete de sterling'; depois = 'Paládio'; d = @(
        'Receita: 3 lingotes de paládio e 2 couros na mesa de trabalho. O capacete evita o congelamento da neve em pó e aceita um estandarte.'
        ''
        'Objetivo: fazer o capacete de sterling.'
    ); item = 'galosphere:sterling_helmet' }
    @{ t = 'Sinalizador brilhante'; depois = 'Cânion de cristal'; opcional = $true; d = @(
        'Receita: 1 tinta brilhante, 1 lingote de cobre e 1 graveto em fila (rende 4). Jogue em uma caverna escura para iluminar.'
        ''
        'Objetivo: 1 sinalizador brilhante.'
    ); item = 'galosphere:glow_flare' }
    @{ t = 'Cavernas de gelo'; depois = 'Selva subterrânea'; sub = 'YUNG''s Cave Biomes'; d = @(
        'As Frosted Caves do YUNG''s Cave Biomes são cavernas geladas. Procure pela bússola de biomas e leve roupa quente: tochas ajudam.'
        ''
        'Objetivo: visitar as cavernas de gelo.'
    ); bioma = 'yungscavebiomes:frosted_caves' }
    @{ t = 'Lírio de gelo'; depois = 'Cavernas de gelo'; opcional = $true; d = @(
        'O lírio de gelo (Frost Lily) cresce nas cavernas geladas. Quebre para pegar.'
        ''
        'Objetivo: 1 lírio de gelo.'
    ); item = 'yungscavebiomes:frost_lily' }
    @{ t = 'Cavernas perdidas'; depois = 'Cavernas de gelo'; sub = 'YUNG''s Cave Biomes'; d = @(
        'As Lost Caves do YUNG''s Cave Biomes são um deserto embaixo da terra. Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar as cavernas perdidas.'
    ); bioma = 'yungscavebiomes:lost_caves' }
    @{ t = 'Arenito antigo'; depois = 'Cavernas perdidas'; d = @(
        'O arenito antigo das cavernas perdidas serve para construir e tem várias versões (cortado, liso, em escada).'
        ''
        'Objetivo: 16 blocos de arenito antigo.'
    ); item = 'yungscavebiomes:ancient_sandstone'; q = 16 }
    @{ t = 'Pêssego espinhoso'; depois = 'Arenito antigo'; opcional = $true; d = @(
        'O pêssego espinhoso (Prickly Peach) vem do cacto de pêssego espinhoso (Prickly Peach Cactus) das cavernas perdidas.'
        ''
        'Objetivo: 1 pêssego espinhoso.'
    ); item = 'yungscavebiomes:prickly_peach' }
    @{ t = 'Floresta invertida'; depois = 'Mundo novo'; marco = $true; sub = 'Nether'; d = @(
        'No Nether, o &eIncendium&r tem a Inverted Forest. Procure pela bússola de biomas e leve blocos para andar com segurança.'
        ''
        'Objetivo: visitar a floresta invertida.'
    ); bioma = 'incendium:inverted_forest' }
    @{ t = 'Vale do choro'; depois = 'Floresta invertida'; opcional = $true; d = @(
        'O Weeping Valley, outro bioma do Nether do Incendium. Procure pela bússola de biomas.'
        ''
        'Objetivo: visitar o vale do choro.'
    ); bioma = 'incendium:weeping_valley' }
    @{ t = 'Calendário'; depois = 'Mundo novo'; sub = 'Serene Seasons'; d = @(
        'O mundo tem &eestações do ano&r. O calendário mostra a estação e o dia dentro dela. Receita: 1 relógio cercado por 8 papéis.'
        'As plantas só crescem bem nas estações certas. Leia as dicas do item ao passar o mouse.'
        ''
        'Objetivo: fazer um calendário.'
    ); item = 'sereneseasons:calendar' }
) }
