@{ t = 'Utilidades 2: trocas, vilas e música'; g = 'Começo'; icone = 'barteringstation:bartering_station'; sub = 'Trocas, vilas, troféus, tabaco e música'; m = @(
    @{ t = 'Posto de troca'; marco = $true; sub = 'Bartering Station'; d = @(
        'O &ePosto de troca&r (Bartering Station) faz a troca de ouro com os &epiglins&r por perto. A tela diz quantos piglins ele achou.'
        ''
        'Receita: 2 lingotes de ouro e 4 tábuas. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o posto de troca.'
    ); item = 'barteringstation:bartering_station' }
    @{ t = 'Ouro na troca'; depois = 'Posto de troca'; mod = @('bartering-station'); d = @(
        'Ponha &elingotes de ouro&r no posto com um piglin por perto e pegue o que ele dá em troca.'
        ''
        'Objetivo: 16 lingotes de ouro.'
    ); item = 'minecraft:gold_ingot'; q = 16 }
    @{ t = 'Troca automática'; depois = 'Ouro na troca'; opcional = $true; mod = @('bartering-station'); d = @(
        'Ligue funis no posto de troca: um para pôr ouro e outro para tirar os itens sozinho.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Novas profissões'; marco = $true; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; sub = 'Villagers Plus'; d = @(
        'O &eVillagers Plus&r dá novas profissões aos aldeões. Cada uma tem a sua estação de trabalho.'
        ''
        'Faça uma &eBacia encantada&r, a estação do ocultista. Receita: calcita, bloco de ametista e basalto liso.'
        ''
        'Objetivo: fazer a bacia encantada.'
    ); item = 'villagersplus:occultist_table' }
    @{ t = 'Aquário'; depois = 'Novas profissões'; d = @(
        'O &eAquário&r é a estação do oceanógrafo. Receita: 8 vidros em volta de um espaço vazio, na mesa de trabalho.'
        ''
        'Objetivo: fazer o aquário.'
    ); item = 'villagersplus:oceanographer_table' }
    @{ t = 'Canteiro de flores'; depois = 'Aquário'; d = @(
        'A &eJardineira de carvalho&r é a estação do horticultor. Receita: 5 troncos de carvalho sem casca e 1 terra. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer a jardineira de carvalho.'
    ); item = 'villagersplus:oak_horticulturist_table' }
    @{ t = 'Portal gun'; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; opcional = $true; sub = 'Aperture Innovations'; d = @(
        'A &ePortal Gun&r do jogo Portal: atire um portal &bazul&r e um &6laranja&r e atravesse de um para o outro. O modo &ePaired&r liga os dois.'
        ''
        'Ela usa energia: a dica do item mostra &eEnergy&r. Receita: estrela do Nether, lingote de netherite, olho do Ender, ametista e ferro.'
        ''
        'Objetivo: fazer a portal gun.'
    ); item = 'aperture_innovations:portal_gun' }
    @{ t = 'Botas de queda longa'; depois = 'Portal gun'; d = @(
        'As &eLong Fall Boots&r evitam o dano de queda. Combinam com a portal gun.'
        ''
        'Receita: botas de netherite, 2 blocos de ferro, 2 lingotes de ferro e 2 lãs pretas. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer as botas de queda longa.'
    ); item = 'aperture_innovations:long_fall_boots' }
    @{ t = 'Cubo companheiro'; depois = 'Portal gun'; mod = @('aperture-innovations'); opcional = $true; d = @(
        'Faça um &eWeighted Storage Cube&r (aperte &eR&r no item). O mod tem também o &eWeighted Companion Cube&r, o cubo com coração.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Fumar'; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; mod = @('cf:896915'); opcional = $true; sub = 'Tobacconist'; d = @(
        'O &eTobacconist&r é só diversão: plante tabaco, seque as folhas e fume no cachimbo. Cada tipo de folha tem um efeito.'
        ''
        'O jogo traz um livro, o &eManual do Tabaqueiro&r, com tudo explicado. A missão &aGuia do tabaco&r ensina a fazer o livro.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Cachimbo de madeira'; depois = 'Fumar'; d = @(
        'O &eCachimbo de madeira&r é o primeiro cachimbo. Aperte &eR&r no item para ver como fazer.'
        ''
        'Objetivo: fazer o cachimbo de madeira.'
    ); item = 'tobacconistmod:wooden_smoking_pipe' }
    @{ t = 'Plantar tabaco'; depois = 'Fumar'; d = @(
        'Plante as &esementes de tabaco&r como qualquer semente e seque as folhas (veja como no JEI).'
        ''
        'Objetivo: 4 sementes de tabaco.'
    ); item = 'tobacconistmod:virginia_tobacco_seeds'; q = 4 }
    @{ t = 'Guia do tabaco'; depois = 'Plantar tabaco'; d = @(
        'O &eManual do Tabaqueiro&r explica os tipos de tabaco, cachimbos e charutos.'
        ''
        'Receita: 1 livro e 1 cachimbo de madeira, sem forma na mesa de trabalho.'
        ''
        'Objetivo: fazer o guia do tabaco.'
    ); item = 'tobacconistmod:tobacco_guide' }
    @{ t = 'Cachimbo de ouro'; depois = 'Guia do tabaco'; opcional = $true; d = @(
        'Cachimbos melhores duram mais. O de ouro é feito com 4 lingotes de ouro em volta de um cachimbo de madeira. Também há de cobre, ferro e cravejados de gema.'
        ''
        'Objetivo: fazer o cachimbo de ouro.'
    ); item = 'tobacconistmod:gold_smoking_pipe' }
    @{ t = 'Charuto'; depois = 'Guia do tabaco'; opcional = $true; d = @(
        'O &echaruto&r tem receita especial: aperte &eR&r no item no JEI para ver como montar com a folha seca.'
        ''
        'Objetivo: fazer um charuto.'
    ); item = 'tobacconistmod:cigar' }
    @{ t = 'Cigarro'; depois = 'Plantar tabaco'; opcional = $true; d = @(
        'O &ecigarro&r também tem receita especial. Aperte &eR&r no item no JEI para ver os ingredientes.'
        ''
        'Objetivo: fazer um cigarro.'
    ); item = 'tobacconistmod:cigarette' }
    @{ t = 'Alaúde'; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; sub = 'Immersive Melodies'; d = @(
        'O &eImmersive Melodies&r tem instrumentos para tocar músicas, sozinho ou com os amigos.'
        ''
        'Receita do alaúde: 3 tábuas, 1 fio e 1 graveto. Segure o alaúde e clique com o botão direito para abrir a tela do instrumento.'
        ''
        'Objetivo: fazer o alaúde.'
    ); item = 'immersive_melodies:lute' }
    @{ t = 'Flauta'; depois = 'Alaúde'; d = @(
        'A &eflauta&r é simples. Receita: 1 osso e 2 gravetos. Segure e clique com o botão direito.'
        ''
        'Objetivo: fazer a flauta.'
    ); item = 'immersive_melodies:flute' }
    @{ t = 'Piano'; depois = 'Flauta'; d = @(
        'O &epiano&r tem uma opção de tocar com o teclado do computador (&ePlay with your keyboard!&r). Receita: 3 ossos e 3 blocos de nota.'
        ''
        'Objetivo: fazer o piano.'
    ); item = 'immersive_melodies:piano' }
    @{ t = 'Troféu de bicho'; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; sub = 'Jonn''s Trophies'; d = @(
        'O &eJonn''s Trophies&r tem troféus de bichos. O dragão do End sempre solta o seu. Aperte &eR&r no troféu no JEI para ver a receita de fazer um.'
        ''
        'Objetivo: pegar um troféu.'
    ); item = 'trophymanager:trophy' }
    @{ t = 'Estante de troféus'; depois = 'Troféu de bicho'; mod = @('jonns-trophies'); d = @(
        'Os troféus são blocos: coloque eles no chão ou sobre uma laje e monte a sua coleção.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Troféu de chefe'; depois = 'Estante de troféus'; opcional = $true; mod = @('jonns-trophies'); d = @(
        'Os &echefes&r podem soltar troféus. O dragão do End sempre solta o dele.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Guardas da vila'; marco = $true; depois = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; mod = @('guard-villagers'); sub = 'Guard Villagers'; d = @(
        'O &eGuard Villagers&r traz &eguardas&r para as vilas. Eles ficam agressivos contra mobs que atacam os aldeões.'
        ''
        'Os &eclérigos&r da vila podem curar você e os aldeões.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Armar um guarda'; depois = 'Guardas da vila'; mod = @('guard-villagers'); d = @(
        'Para virar guarda, o aldeão precisa receber uma arma. Segure uma &eespada&r e tente com o botão direito no aldeão (agachado). Se nada acontecer, aperte &eU&r na espada no JEI e veja o texto do mod.'
        ''
        'Objetivo: ter uma espada de ferro no inventário.'
    ); item = 'minecraft:iron_sword' }
    @{ t = 'Guarda ferido'; depois = 'Armar um guarda'; opcional = $true; mod = @('guard-villagers'); d = @(
        'Os &eclérigos&r da vila podem curar jogadores e aldeões (ligado na configuração do mod).'
        ''
        'Clique em &aConcluir&r.'
    ) }
) }
