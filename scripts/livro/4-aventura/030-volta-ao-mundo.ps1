@{ t = 'Volta ao mundo'; g = 'Aventura'; icone = 'minecraft:compass'; sub = 'Biomas novos do Terralith, Biomes O'' Plenty e mais'; m = @(
    @{ t = 'Mundo novo'; marco = $true; sub = 'Comece a explorar'; d = @(
        'O &eTerralith&r, o &eBiomes O'' Plenty&r e o &eTectonic&r mudaram o relevo e os biomas do mundo. Cada missão abaixo manda você visitar um bioma.'
        ''
        'Para achar um bioma, faça a &eBússola da Natureza&r (aperte &eR&r no item). Ela precisa de uma bússola comum: ganhe uma de prêmio ao concluir esta missão.'
        ''
        'Segure a bússola, clique com o botão direito, escolha o bioma em &eSelecionar Bioma&r e aperte &eIniciar Busca&r. Ela aponta o caminho.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'minecraft:compass'; n = 1 }
    @{ t = 'Cerejeiras'; depois = 'Mundo novo'; d = @(
        'O &eVale de Sakura&r é um bioma do Terralith. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar o Vale de Sakura.'
    ); bioma = 'terralith:sakura_valley' }
    @{ t = 'Cânion vermelho'; depois = 'Cerejeiras'; d = @(
        'O &eCânion Bryce&r é um bioma do Terralith. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar o Cânion Bryce.'
    ); bioma = 'terralith:bryce_canyon' }
    @{ t = 'Vulcão'; depois = 'Cânion vermelho'; d = @(
        'A &eCratera Vulcânica&r é um bioma do Terralith. Tome cuidado com lava na beirada.'
        ''
        'Objetivo: visitar a Cratera Vulcânica.'
    ); bioma = 'terralith:volcanic_crater' }
    @{ t = 'Ilhas no céu'; depois = 'Vulcão'; marco = $true; sub = 'No alto'; d = @(
        'As &eTerras Celestes (Verão)&r do Terralith ficam no alto. Use a Bússola da Natureza e leve blocos para fazer uma ponte.'
        ''
        'Objetivo: visitar as Terras Celestes (Verão).'
    ); bioma = 'terralith:skylands_summer' }
    @{ t = 'Penhascos brancos'; depois = 'Ilhas no céu'; opcional = $true; d = @(
        'Os &ePenhascos Brancos&r são um bioma do Terralith. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar os Penhascos Brancos.'
    ); bioma = 'terralith:white_cliffs' }
    @{ t = 'Oásis'; depois = 'Penhascos brancos'; opcional = $true; d = @(
        'O &eOásis do Deserto&r é um bioma do Terralith, dentro do deserto. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar o Oásis do Deserto.'
    ); bioma = 'terralith:desert_oasis' }
    @{ t = 'Floresta de sequoias'; depois = 'Mundo novo'; d = @(
        'A &eFloresta de Sequóias&r é um bioma do Biomes O'' Plenty. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar a Floresta de Sequóias.'
    ); bioma = 'biomesoplenty:redwood_forest' }
    @{ t = 'Sequoia'; depois = 'Floresta de sequoias'; d = @(
        'Quebre troncos de sequóia com um machado. É madeira nova para construir: aperte &eR&r no item para ver o que dá para fazer com ela.'
        ''
        'Objetivo: 16 troncos de sequóia.'
    ); item = 'biomesoplenty:redwood_log'; q = 16 }
    @{ t = 'Bosque místico'; depois = 'Sequoia'; d = @(
        'O &eBosque Místico&r é um bioma do Biomes O'' Plenty. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar o Bosque Místico.'
    ); bioma = 'biomesoplenty:mystic_grove' }
    @{ t = 'Campo de lavanda'; depois = 'Bosque místico'; opcional = $true; d = @(
        'O &eCampo de Lavanda&r é um bioma do Biomes O'' Plenty. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar o Campo de Lavanda.'
    ); bioma = 'biomesoplenty:lavender_field' }
    @{ t = 'Fontes termais'; depois = 'Campo de lavanda'; opcional = $true; d = @(
        'As &eFontes Termais&r são um bioma do Biomes O'' Plenty. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar as Fontes Termais.'
    ); bioma = 'biomesoplenty:hot_springs' }
    @{ t = 'Vale da origem'; depois = 'Fontes termais'; opcional = $true; d = @(
        'O &eVale de Origem&r é um bioma do Biomes O'' Plenty. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar o Vale de Origem.'
    ); bioma = 'biomesoplenty:origin_valley' }
    @{ t = 'Vulcão do Biomes'; depois = 'Vale da origem'; opcional = $true; d = @(
        'O &eVulcão&r do Biomes O'' Plenty. Use a Bússola da Natureza para achar o caminho e tome cuidado com a lava.'
        ''
        'Objetivo: visitar o Vulcão.'
    ); bioma = 'biomesoplenty:volcano' }
    @{ t = 'Quartzo rosa'; depois = 'Vulcão do Biomes'; opcional = $true; d = @(
        'O &eAglomerado de Quartzo Rosa&r é um cristal do Biomes O'' Plenty. Quebre o aglomerado com uma picareta para pegar pedaços de quartzo rosa.'
        ''
        'Aperte &eR&r no pedaço para ver o que ele faz.'
        ''
        'Objetivo: 1 pedaço de quartzo rosa.'
    ); item = 'biomesoplenty:rose_quartz_chunk' }
    @{ t = 'Selva subterrânea'; depois = 'Mundo novo'; marco = $true; sub = 'Cavernas'; d = @(
        'A &eSelva Subterrânea&r do Terralith fica dentro de uma caverna. Use a Bússola da Natureza e leve tochas.'
        ''
        'Objetivo: visitar a Selva Subterrânea.'
    ); bioma = 'terralith:cave/underground_jungle' }
    @{ t = 'Cânion de cristal'; depois = 'Selva subterrânea'; marco = $true; sub = 'Galosphere'; d = @(
        'O &eGalosphere&r tem os &eCânions de Cristal&r, cavernas com cristais de &eallurite&r e &elumiere&r. Use a Bússola da Natureza e leve tochas.'
        ''
        'Objetivo: visitar os Cânions de Cristal.'
    ); bioma = 'galosphere:crystal_canyons' }
    @{ t = 'Cristal de allurite'; depois = 'Cânion de cristal'; opcional = $true; d = @(
        'Pegue um &eFragmento de Allurite&r nos cristais do cânion. Aperte &eR&r no item para ver o que dá para fazer com ele.'
        ''
        'Objetivo: 1 fragmento de allurite.'
    ); item = 'galosphere:allurite_shard' }
    @{ t = 'Cavernas de sal rosa'; depois = 'Cânion de cristal'; d = @(
        'As &eCavernas de Sal Rosa&r são outro bioma do Galosphere. Use a Bússola da Natureza e leve tochas.'
        ''
        'Objetivo: visitar as Cavernas de Sal Rosa.'
    ); bioma = 'galosphere:pink_salt_caves' }
    @{ t = 'Paládio'; depois = 'Cavernas de sal rosa'; d = @(
        'O &epaládio&r é o metal do Galosphere. Cave o minério de paládio e derreta o paládio bruto em uma fornalha ou em um &eAlto-Forno&r para ter a barra.'
        ''
        'Objetivo: 1 barra de paládio.'
    ); item = 'galosphere:palladium_ingot' }
    @{ t = 'Capacete de sterling'; depois = 'Paládio'; d = @(
        'O &eCapacete Sterling&r é feito de paládio e couro na bancada de trabalho (aperte &eR&r no item). Ele pode segurar um estandarte.'
        ''
        'Objetivo: fazer o capacete sterling.'
    ); item = 'galosphere:sterling_helmet' }
    @{ t = 'Sinalizador brilhante'; depois = 'Cânion de cristal'; opcional = $true; d = @(
        'O &eSinalizador Luminoso&r é um item que você joga para iluminar um lugar escuro. Aperte &eR&r no item para ver como fazer.'
        ''
        'Objetivo: 1 sinalizador luminoso.'
    ); item = 'galosphere:glow_flare' }
    @{ t = 'Cavernas de gelo'; depois = 'Selva subterrânea'; sub = 'YUNG''s Cave Biomes'; d = @(
        'As &eCavernas Congeladas&r do YUNG''s Cave Biomes são cavernas cheias de gelo. Use a Bússola da Natureza e leve tochas.'
        ''
        'Objetivo: visitar as Cavernas Congeladas.'
    ); bioma = 'yungscavebiomes:frosted_caves' }
    @{ t = 'Lírio de gelo'; depois = 'Cavernas de gelo'; opcional = $true; d = @(
        'O &eLírio de Gelo&r cresce nas Cavernas Congeladas. Quebre para pegar.'
        ''
        'Objetivo: 1 lírio de gelo.'
    ); item = 'yungscavebiomes:frost_lily' }
    @{ t = 'Cavernas perdidas'; depois = 'Cavernas de gelo'; sub = 'YUNG''s Cave Biomes'; d = @(
        'As &eCavernas Perdidas&r do YUNG''s Cave Biomes são um deserto embaixo da terra. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar as Cavernas Perdidas.'
    ); bioma = 'yungscavebiomes:lost_caves' }
    @{ t = 'Arenito antigo'; depois = 'Cavernas perdidas'; d = @(
        'O &eArenito Antigo&r das Cavernas Perdidas serve para construir e tem várias versões (cortado, liso, em camadas).'
        ''
        'Objetivo: 16 blocos de arenito antigo.'
    ); item = 'yungscavebiomes:ancient_sandstone'; q = 16 }
    @{ t = 'Pêssego espinhoso'; depois = 'Arenito antigo'; opcional = $true; d = @(
        'O &eCacto de Pêssego Espinhoso&r cresce nas Cavernas Perdidas e dá o &ePêssego Espinhoso&r.'
        ''
        'Objetivo: 1 pêssego espinhoso.'
    ); item = 'yungscavebiomes:prickly_peach' }
    @{ t = 'Floresta invertida'; depois = 'Mundo novo'; marco = $true; sub = 'Nether'; d = @(
        'No Nether, o &eIncendium&r tem a Floresta Invertida (Inverted Forest). Use a Bússola da Natureza e leve blocos para andar com segurança.'
        ''
        'Objetivo: visitar a Floresta Invertida.'
    ); bioma = 'incendium:inverted_forest' }
    @{ t = 'Vale do choro'; depois = 'Floresta invertida'; opcional = $true; d = @(
        'O Vale do Choro (Weeping Valley) é outro bioma do Nether, do Incendium. Use a Bússola da Natureza para achar o caminho.'
        ''
        'Objetivo: visitar o Vale do Choro.'
    ); bioma = 'incendium:weeping_valley' }
    @{ t = 'Calendário'; depois = 'Mundo novo'; sub = 'Serene Seasons'; d = @(
        'O mundo tem &eestações do ano&r. O &eCalendário&r mostra a estação e o dia dentro dela. Aperte &eR&r no item para ver como fazer.'
        ''
        'As plantas só crescem bem nas &eEstações Férteis&r. Passe o mouse em uma semente ou planta para ler as dicas.'
        ''
        'Objetivo: fazer um calendário.'
    ); item = 'sereneseasons:calendar' }
) }
