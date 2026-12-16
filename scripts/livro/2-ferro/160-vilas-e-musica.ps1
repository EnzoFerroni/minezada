@{ t = 'Vilas e música'; g = 'Era do Ferro'; era = 2; icone = 'minecraft:emerald'; sub = 'Aldeões, profissões, música e tabaco'; m = @(
    @{ t = 'Trocar ofertas do aldeão'; id = 'Utilidades 1: mineração e ajudas > Trocar ofertas do aldeão'; mod = @('trade-cycling'); depois = ''; sub = 'Trade Cycling'; d = @(
        'Se um aldeão mostrar ofertas ruins, abra a tela de troca e clique no botão &eAlterar Trocas&r para sortear outras. Também há uma tecla com esse nome em &eOpções > Controles&r.'
        ''
        'Isso só funciona se o aldeão ainda não tiver negociado com ninguém.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Guardas da vila'; id = 'Utilidades 2: trocas, vilas e música > Guardas da vila'; marco = $true; mod = @('guard-villagers'); depois = 'Trocar ofertas do aldeão'; sub = 'Guard Villagers'; d = @(
        'O &eGuard Villagers&r adiciona &eguardas&r que defendem as vilas e atacam mobs hostis aos aldeões. Na próxima missão você aprende a recrutar um.'
        ''
        'Os &eclérigos&r da vila também podem curar jogadores, aldeões e guardas feridos após uma luta, caso essa opção esteja ativa no mod.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 2 }
    @{ t = 'Armar um guarda'; id = 'Utilidades 2: trocas, vilas e música > Armar um guarda'; item = 'minecraft:iron_sword'; mod = @('guard-villagers'); depois = 'Guardas da vila'; d = @(
        'Para recrutar um guarda, encontre um aldeão &edesempregado&r, ou seja, sem profissão definida.'
        ''
        'Entregue a ele uma &eespada&r para que ele passe a defender a vila.'
        ''
        'Objetivo: ter uma espada de ferro no inventário.'
    ) }
    @{ t = 'Alaúde'; id = 'Utilidades 2: trocas, vilas e música > Alaúde'; marco = $true; item = 'immersive_melodies:lute'; depois = ''; sub = 'Immersive Melodies'; d = @(
        'O &eImmersive Melodies&r traz instrumentos para tocar músicas sozinho ou com amigos.'
        ''
        'Faça o &eAlaúde&r com 3 tábuas, 1 barbante e 1 graveto. Segure o instrumento e clique com o botão direito para abrir a tela dele.'
        ''
        'Objetivo: fazer o Alaúde.'
    ) }
    @{ t = 'Flauta'; id = 'Utilidades 2: trocas, vilas e música > Flauta'; item = 'immersive_melodies:flute'; depois = 'Alaúde'; d = @(
        'A &eflauta&r é um instrumento simples para montar e tocar suas primeiras músicas.'
        ''
        'A receita usa 1 osso e 2 gravetos. Depois de fazer, segure a flauta na mão e clique com o botão direito para usar.'
        ''
        'Objetivo: fazer a Flauta.'
    ) }
    @{ t = 'Piano'; id = 'Utilidades 2: trocas, vilas e música > Piano'; opcional = $true; item = 'immersive_melodies:piano'; depois = 'Flauta'; d = @(
        'O &epiano&r possui uma opção para tocar usando o teclado do computador, chamada &ePlay with your keyboard!&r.'
        ''
        'Para fazer o instrumento, use 3 ossos e 3 blocos de nota.'
        ''
        'Objetivo: fazer o Piano.'
    ) }
    @{ t = 'Novas profissões'; id = 'Utilidades 2: trocas, vilas e música > Novas profissões'; marco = $true; item = 'villagersplus:occultist_table'; depois = ''; sub = 'Villagers Plus'; d = @(
        'O &eVillagers Plus&r adiciona novas profissões aos aldeões, cada uma ligada a uma estação de trabalho própria.'
        ''
        'A &eBacia encantada&r é a estação do ocultista. Ela usa 3 calcitas, 1 bloco de ametista e 3 basaltos lisos. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer a bacia encantada.'
    ); p = 'minecraft:glass'; n = 8 }
    @{ t = 'Aquário'; id = 'Utilidades 2: trocas, vilas e música > Aquário'; item = 'villagersplus:oceanographer_table'; depois = 'Novas profissões'; d = @(
        'O &eAquário&r é a estação de trabalho do oceanógrafo, outra profissão nova para os aldeões da vila.'
        ''
        'Na bancada de trabalho, coloque 8 vidros em volta de um espaço vazio.'
        ''
        'Objetivo: fazer o aquário.'
    ) }
    @{ t = 'Canteiro de flores'; id = 'Utilidades 2: trocas, vilas e música > Canteiro de flores'; opcional = $true; item = 'villagersplus:oak_horticulturist_table'; depois = 'Aquário'; d = @(
        'A &eJardineira de carvalho&r funciona como estação de trabalho para a profissão de horticultor.'
        ''
        'Para fazer uma, junte 5 troncos de carvalho sem casca e 1 terra. Aperte &eR&r sobre o item para conferir o formato.'
        ''
        'Objetivo: fazer a jardineira de carvalho.'
    ) }
    @{ t = 'Plantar tabaco'; id = 'Utilidades 2: trocas, vilas e música > Plantar tabaco'; item = 'tobacconistmod:virginia_tobacco_seeds'; q = 4; depois = ''; sub = 'Tobacconist'; d = @(
        'O &eTobacconist&r é um mod de diversão para plantar tabaco, secar folhas com efeitos diferentes e fumar.'
        ''
        'Plante as &eSementes de tabaco Virgínia&r como qualquer semente. As folhas precisam secar antes do uso, e o &eManual do Tabaqueiro&r explica todo o processo.'
        ''
        'Objetivo: ter 4 Sementes de tabaco Virgínia.'
    ) }
    @{ t = 'Cachimbo de madeira'; id = 'Utilidades 2: trocas, vilas e música > Cachimbo de madeira'; item = 'tobacconistmod:wooden_smoking_pipe'; depois = 'Plantar tabaco'; d = @(
        'O &eCachimbo de madeira&r é o primeiro modelo disponível para usar as folhas secas de tabaco.'
        ''
        'Aperte &eR&r no item para ver como fazer o cachimbo.'
        ''
        'Objetivo: fazer o Cachimbo de madeira.'
    ) }
    @{ t = 'Guia do tabaco'; id = 'Utilidades 2: trocas, vilas e música > Guia do tabaco'; marco = $true; item = 'tobacconistmod:tobacco_guide'; depois = 'Cachimbo de madeira'; d = @(
        'O &eManual do Tabaqueiro&r reúne todas as explicações sobre os tipos de tabaco, cachimbos e charutos do mod.'
        ''
        'A receita leva 1 livro e 1 cachimbo de madeira, colocados sem forma na bancada de trabalho.'
        ''
        'Objetivo: fazer o Manual do Tabaqueiro.'
    ) }
    @{ t = 'Charuto'; id = 'Utilidades 2: trocas, vilas e música > Charuto'; opcional = $true; item = 'tobacconistmod:cigar'; depois = 'Guia do tabaco'; d = @(
        'Depois de preparar as folhas secas de tabaco, você também pode montar um &echaruto&r.'
        ''
        'Como ele usa uma receita especial, aperte &eR&r no item pelo JEI para ver como montar com a folha seca.'
        ''
        'Objetivo: fazer um charuto.'
    ) }
) }
