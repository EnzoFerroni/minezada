@{ t = 'Biomas e cavernas'; g = 'Exploração'; era = 3; icone = 'minecraft:spore_blossom'; sub = 'Novos biomas da superfície às cavernas'; m = @(
    @{ t = 'Mundo novo'; id = 'Volta ao mundo > Mundo novo'; marco = $true; depois = ''; sub = 'Comece a explorar'; d = @(
        'O &eTerralith&r, o &eBiomes O'' Plenty&r e o &eTectonic&r mudaram os biomas do mundo.'
        ''
        'Faça a &eBússola da Natureza&r (aperte &eR&r no item) usando a bússola comum ganha aqui. Segure ela, clique com o botão direito, use &eSelecionar Bioma&r e &eIniciar Busca&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:compass'; n = 1 }
    @{ t = 'Cerejeiras'; id = 'Volta ao mundo > Cerejeiras'; bioma = 'terralith:sakura_valley'; depois = 'Mundo novo'; d = @(
        'O &eVale de Sakura&r é um bioma do Terralith. Use a &eBússola da Natureza&r para selecionar o bioma e seguir até lá.'
        ''
        'Objetivo: visitar o Vale de Sakura.'
    ) }
    @{ t = 'Sequoia'; id = 'Volta ao mundo > Sequoia'; item = 'biomesoplenty:redwood_log'; q = 16; depois = 'Mundo novo'; d = @(
        'A &eFloresta de Sequóias&r é um bioma do Biomes O'' Plenty. Use a &eBússola da Natureza&r para achar o caminho.'
        ''
        'Quebre troncos de sequóia com um machado e aperte &eR&r no item para ver o que construir com essa madeira.'
        ''
        'Objetivo: 16 troncos de sequóia.'
    ) }
    @{ t = 'Bosque místico'; id = 'Volta ao mundo > Bosque místico'; bioma = 'biomesoplenty:mystic_grove'; depois = 'Sequoia'; d = @(
        'O &eBosque Místico&r é um bioma do Biomes O'' Plenty. Selecione o bioma na &eBússola da Natureza&r e siga a direção apontada.'
        ''
        'Objetivo: visitar o Bosque Místico.'
    ) }
    @{ t = 'Campo de lavanda'; id = 'Volta ao mundo > Campo de lavanda'; opcional = $true; bioma = 'biomesoplenty:lavender_field'; depois = 'Bosque místico'; d = @(
        'O &eCampo de Lavanda&r é um bioma do Biomes O'' Plenty. Use a &eBússola da Natureza&r para encontrar o caminho até ele.'
        ''
        'Objetivo: visitar o Campo de Lavanda.'
    ) }
    @{ t = 'Fontes termais'; id = 'Volta ao mundo > Fontes termais'; opcional = $true; bioma = 'biomesoplenty:hot_springs'; depois = 'Campo de lavanda'; d = @(
        'As &eFontes Termais&r são um bioma do Biomes O'' Plenty. Use a &eBússola da Natureza&r para iniciar a busca e chegar lá.'
        ''
        'Objetivo: visitar as Fontes Termais.'
    ) }
    @{ t = 'Vulcão'; id = 'Volta ao mundo > Vulcão'; bioma = 'terralith:volcanic_crater'; depois = 'Cerejeiras'; d = @(
        'A &eCratera Vulcânica&r é um bioma do Terralith. Use a &eBússola da Natureza&r para achar o lugar e tome cuidado com a &clava&r na beirada.'
        ''
        'Objetivo: visitar a Cratera Vulcânica.'
    ) }
    @{ t = 'Quartzo rosa'; id = 'Volta ao mundo > Quartzo rosa'; opcional = $true; item = 'biomesoplenty:rose_quartz_chunk'; depois = 'Vulcão'; d = @(
        'O &eAglomerado de Quartzo Rosa&r é um cristal do Biomes O'' Plenty. Quebre o aglomerado com uma picareta para pegar pedaços de quartzo rosa.'
        ''
        'Aperte &eR&r no pedaço para ver o que ele faz.'
        ''
        'Objetivo: 1 pedaço de quartzo rosa.'
    ) }
    @{ t = 'Ilhas no céu'; id = 'Volta ao mundo > Ilhas no céu'; marco = $true; bioma = 'terralith:skylands_summer'; depois = 'Vulcão'; sub = 'No alto'; d = @(
        'As &eTerras Celestes (Verão)&r do Terralith ficam no alto. Use a &eBússola da Natureza&r e leve blocos para fazer uma ponte.'
        ''
        'Objetivo: visitar as Terras Celestes (Verão).'
    ) }
    @{ t = 'Selva subterrânea'; id = 'Volta ao mundo > Selva subterrânea'; marco = $true; bioma = 'terralith:cave/underground_jungle'; depois = 'Mundo novo'; sub = 'Cavernas'; d = @(
        'A &eSelva Subterrânea&r do Terralith fica dentro de uma caverna. Use a &eBússola da Natureza&r para localizar o bioma e leve tochas.'
        ''
        'Objetivo: visitar a Selva Subterrânea.'
    ) }
    @{ t = 'Cavernas de gelo'; id = 'Volta ao mundo > Cavernas de gelo'; bioma = 'yungscavebiomes:frosted_caves'; depois = 'Selva subterrânea'; sub = 'YUNG''s Cave Biomes'; d = @(
        'As &eCavernas Congeladas&r do YUNG''s Cave Biomes são cavernas cheias de gelo. Use a &eBússola da Natureza&r e leve tochas.'
        ''
        'Lá dentro cresce o &eLírio de Gelo&r, que você pode quebrar para pegar.'
        ''
        'Objetivo: visitar as Cavernas Congeladas.'
    ) }
    @{ t = 'Cavernas perdidas'; id = 'Volta ao mundo > Cavernas perdidas'; bioma = 'yungscavebiomes:lost_caves'; depois = 'Cavernas de gelo'; sub = 'YUNG''s Cave Biomes'; d = @(
        'As &eCavernas Perdidas&r do YUNG''s Cave Biomes são um deserto embaixo da terra. Use a &eBússola da Natureza&r para achar o caminho.'
        ''
        'Objetivo: visitar as Cavernas Perdidas.'
    ) }
    @{ t = 'Arenito antigo'; id = 'Volta ao mundo > Arenito antigo'; item = 'yungscavebiomes:ancient_sandstone'; q = 16; depois = 'Cavernas perdidas'; d = @(
        'O &eArenito Antigo&r fica nas Cavernas Perdidas, serve para construir e tem várias versões: cortado, liso e em camadas.'
        ''
        'Objetivo: 16 blocos de arenito antigo.'
    ) }
    @{ t = 'Cânion de cristal'; id = 'Volta ao mundo > Cânion de cristal'; marco = $true; bioma = 'galosphere:crystal_canyons'; depois = 'Selva subterrânea'; sub = 'Galosphere'; d = @(
        'O &eGalosphere&r traz os &eCânions de Cristal&r, cavernas com cristais de &eallurite&r e &elumiere&r. Use a &eBússola da Natureza&r e leve tochas.'
        ''
        'Você também pode pegar um &eFragmento de Allurite&r nos cristais e apertar &eR&r no item para ver o que fazer com ele.'
        ''
        'Objetivo: visitar os Cânions de Cristal.'
    ) }
    @{ t = 'Sinalizador brilhante'; id = 'Volta ao mundo > Sinalizador brilhante'; opcional = $true; item = 'galosphere:glow_flare'; depois = 'Cânion de cristal'; d = @(
        'O &eSinalizador Luminoso&r é um item que você joga para iluminar um lugar escuro. Aperte &eR&r no item para ver como fazer.'
        ''
        'Objetivo: 1 sinalizador luminoso.'
    ) }
    @{ t = 'Cavernas de sal rosa'; id = 'Volta ao mundo > Cavernas de sal rosa'; bioma = 'galosphere:pink_salt_caves'; depois = 'Cânion de cristal'; d = @(
        'As &eCavernas de Sal Rosa&r são outro bioma do Galosphere. Use a &eBússola da Natureza&r para achar o caminho e leve tochas.'
        ''
        'Objetivo: visitar as Cavernas de Sal Rosa.'
    ) }
    @{ t = 'Paládio'; id = 'Volta ao mundo > Paládio'; item = 'galosphere:palladium_ingot'; depois = 'Cavernas de sal rosa'; d = @(
        'O &epaládio&r é o metal do Galosphere. Cave o minério de paládio e derreta o paládio bruto em uma fornalha ou em um &eAlto-Forno&r para ter a barra.'
        ''
        'Objetivo: 1 barra de paládio.'
    ) }
    @{ t = 'Capacete de sterling'; id = 'Volta ao mundo > Capacete de sterling'; item = 'galosphere:sterling_helmet'; depois = 'Paládio'; d = @(
        'O &eCapacete Sterling&r é feito de paládio e couro na bancada de trabalho (aperte &eR&r no item). Ele pode segurar um estandarte.'
        ''
        'Objetivo: fazer o capacete sterling.'
    ) }
    @{ t = 'Campos de cogumelo'; id = 'Explorar > Ilha de cogumelos'; bioma = 'minecraft:mushroom_fields'; mod = @('natures-compass'); depois = 'Mundo novo'; d = @(
        'Escolha &ecampos de cogumelo&r na bússola e siga a agulha até lá. Nesse bioma, monstros não nascem sozinhos.'
        ''
        'Se a busca falhar, ande para outro ponto e tente de novo, pois ela procura apenas em uma área ao seu redor.'
        ''
        'Objetivo: visitar os campos de cogumelo.'
    ) }
    @{ t = 'Ruínas de cristal'; id = 'Pelo mundo > Ruínas de cristal'; conquista = 'galosphere:adventure/find_forgotten_ruins'; depois = 'Mundo novo'; d = @(
        'As &eRuínas Esquecidas&r do &eGalosphere&r aparecem em vários biomas da superfície, como rios, montanhas, taigas, florestas e selvas.'
        ''
        'Elas têm blocos suspeitos. Faça um &ePincel&r (aperte &eR&r no item) e use nos blocos para escavar tesouros.'
        ''
        'Objetivo: achar as Ruínas Esquecidas.'
    ) }
    @{ t = 'Floresta invertida'; id = 'Volta ao mundo > Floresta invertida'; bioma = 'incendium:inverted_forest'; depois = 'Mundo novo'; d = @(
        'No Nether, o mod &eIncendium&r adiciona a Floresta Invertida.'
        ''
        'Use a &eBússola da Natureza&r para achar o bioma e leve blocos para andar com segurança.'
        ''
        'Objetivo: visitar a Floresta Invertida.'
    ) }
    @{ t = 'Vale do choro'; id = 'Volta ao mundo > Vale do choro'; opcional = $true; bioma = 'incendium:weeping_valley'; depois = 'Floresta invertida'; d = @(
        'O Vale do Choro é outro bioma novo do Nether adicionado pelo mod &eIncendium&r.'
        ''
        'Use a &eBússola da Natureza&r para localizar o bioma e traçar o caminho.'
        ''
        'Objetivo: visitar o Vale do Choro.'
    ) }
) }
