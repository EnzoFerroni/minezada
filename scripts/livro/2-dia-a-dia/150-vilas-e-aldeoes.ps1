@{ t = 'Vilas e aldeões'; id = 'Vilas e música'; g = 'Dia a dia'; era = 2; icone = 'minecraft:emerald'; sub = 'Profissões, trocas, guardas e aldeões em um bloco'; m = @(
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
    @{ t = 'Fazenda sem bagunça'; id = 'Bichos em um bloco > Fazenda sem bagunça'; marco = $true; mod = @('easy-villagers', 'easy-mob-farm'); depois = 'Trocar ofertas do aldeão'; sub = 'Leia antes'; d = @(
        'Fazendas de animais normais precisam de muito espaço e deixam o servidor lento.'
        ''
        'Aqui o animal fica &edentro de um bloco&r: o aldeão vira item, o golem de ferro vira uma fazenda e os outros animais viram cartões.'
        ''
        'Em qualquer item, &eR&r mostra a receita e &eU&r mostra para que ele serve.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:emerald'; n = 4 }
    @{ t = 'Aldeão no bolso'; id = 'Bichos em um bloco > Aldeão no bolso'; marco = $true; item = 'easy_villagers:villager'; depois = 'Fazenda sem bagunça'; sub = 'Easy Villagers'; d = @(
        'Agache (&eShift&r) e clique com o botão direito em um &ealdeão&r para pegar ele como item.'
        ''
        'Se não funcionar, veja a tecla &ePegar&r em &eOpções > Controles > Easy Villagers&r.'
        ''
        'Para soltar, clique com o botão direito no chão.'
        ''
        'Objetivo: pegar um aldeão.'
    ); p = 'minecraft:glass_pane'; n = 8 }
    @{ t = 'Troca segura'; id = 'Bichos em um bloco > Troca segura'; item = 'easy_villagers:trader'; depois = 'Aldeão no bolso'; d = @(
        'O bloco &eComerciante&r guarda o aldeão para você trocar com ele a qualquer hora, sem o aldeão andar por aí.'
        ''
        'Receita: 5 painéis de vidro, 3 lingotes de ferro e 1 pó de redstone. Aperte &eR&r no item para ver como montar.'
        ''
        'Objetivo: fazer o Comerciante.'
    ) }
    @{ t = 'Horta com aldeão'; id = 'Bichos em um bloco > Horta com aldeão'; opcional = $true; item = 'easy_villagers:farmer'; depois = 'Aldeão no bolso'; d = @(
        'O &eFazendeiro&r é um bloco em que um aldeão cuida de uma plantação. Ele usa sementes.'
        ''
        'Receita: painéis de vidro, ferro, terra e um balde de água. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o Fazendeiro.'
    ) }
    @{ t = 'Mais aldeões'; id = 'Bichos em um bloco > Mais aldeões'; opcional = $true; item = 'easy_villagers:breeder'; depois = 'Aldeão no bolso'; d = @(
        'O &eCriador&r faz bebês aldeões. Ele tem um espaço de &eAlimentos&r para pôr comida. A &eIncubadora&r faz o bebê crescer.'
        ''
        'Receita do Criador: painéis de vidro, ferro, uma cama e uma tábua. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o Criador.'
    ) }
    @{ t = 'Golem em uma caixa'; id = 'Bichos em um bloco > Golem em uma caixa'; marco = $true; item = 'easy_villagers:iron_farm'; depois = 'Aldeão no bolso'; sub = 'Ferro sem fim'; d = @(
        'A &eFazenda de Ferro&r é um bloco que faz o trabalho de uma fazenda de golem de ferro: ela solta os mesmos drops do golem.'
        ''
        'Receita: painéis de vidro, ferro, pedra e um balde de lava. Ponha um funil e um baú embaixo para juntar o ferro.'
        ''
        'Objetivo: fazer a Fazenda de Ferro.'
    ); p = 'minecraft:hopper' }
    @{ t = 'Troca automática'; id = 'Bichos em um bloco > Troca automática'; opcional = $true; item = 'easy_villagers:auto_trader'; depois = 'Troca segura'; d = @(
        'O &eComerciante Automático&r faz a troca sozinho. Ele tem uma tela com &eItens de Entrada&r e &eItens de Saída&r.'
        ''
        'A receita leva 1 lingote de netherite, além de painéis de vidro, ferro e redstone. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o Comerciante Automático.'
    ) }
    @{ t = 'Profissão e nível'; depois = 'Trocar ofertas do aldeão'; d = @(
        'Um aldeão desempregado pega uma profissão quando encontra uma estação de trabalho livre por perto.'
        ''
        'Depois da primeira troca, a profissão e as ofertas ficam fixas. Continue trocando para o aldeão ganhar experiência, subir de nível e liberar novas ofertas.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Mesa de alquimista'; item = 'villagersplus:alchemist_table'; depois = 'Novas profissões'; sub = 'Villagers Plus'; d = @(
        'A &eMesa de alquimista&r é a estação de trabalho do aldeão alquimista.'
        ''
        'Coloque perto de um aldeão desempregado para ele assumir a profissão. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer 1 Mesa de alquimista.'
    ) }
    @{ t = 'Triturador de minério'; item = 'villagersplus:ore_grinder'; depois = 'Novas profissões'; sub = 'Villagers Plus'; d = @(
        'O &eTriturador de minério&r é a estação de trabalho de mais uma profissão nova do &eVillagers Plus&r.'
        ''
        'Aperte &eR&r em cima do &eTriturador de minério&r no JEI para conferir a receita.'
        ''
        'Objetivo: fazer 1 Triturador de minério.'
    ) }
    @{ t = 'Incubadora'; opcional = $true; item = 'easy_villagers:incubator'; depois = 'Mais aldeões'; d = @(
        'A &eIncubadora&r recebe o &eBebê Aldeão&r gerado pelo &eCriador&r e faz ele crescer até virar adulto.'
        ''
        'Aperte &eR&r na &eIncubadora&r para conferir a receita na bancada.'
        ''
        'Objetivo: fazer 1 Incubadora.'
    ) }
    @{ t = 'Conversor'; opcional = $true; item = 'easy_villagers:converter'; depois = 'Aldeão no bolso'; d = @(
        'O &eConversor&r do &eEasy Villagers&r trabalha com o aldeão guardado como item, em um bloco só.'
        ''
        'Aperte &eR&r no &eConversor&r para ver a receita e &eU&r para ver os usos.'
        ''
        'Objetivo: fazer 1 Conversor.'
    ) }
) }
