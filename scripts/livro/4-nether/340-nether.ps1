@{ t = 'Nether'; g = 'Era do Nether'; era = 4; icone = 'minecraft:blaze_rod'; sub = 'Do portal aos perigos e estruturas do mundo de fogo'; m = @(
    @{ t = 'Portal de obsidiana'; id = 'Dimensões > Obsidiana'; marco = $true; item = 'minecraft:obsidian'; q = 10; depois = ''; sub = 'Comece por aqui'; d = @(
        'Além do mundo normal, há outros &emundos&r com bichos e itens próprios. Leve &ecomida&r, arma, armadura e blocos. &cNão durma em cama no Nether:&r ela explode.'
        ''
        'A moldura do portal usa &eobsidiana&r: 4 blocos de largura por 5 de altura, sem os 4 cantos. Faça obsidiana com água em lava parada e quebre com picareta de &ediamante&r.'
        ''
        'Objetivo: 10 obsidianas.'
    ) }
    @{ t = 'Isqueiro'; id = 'Dimensões > Isqueiro'; item = 'minecraft:flint_and_steel'; depois = 'Portal de obsidiana'; d = @(
        'O &eisqueiro&r acende a moldura do portal: aperte o botão direito na obsidiana de baixo da moldura.'
        ''
        'Aperte &eR&r no item no JEI para ver a receita.'
        ''
        'Objetivo: fazer um isqueiro.'
    ) }
    @{ t = 'Entrar no Nether'; id = 'Dimensões > Nether'; marco = $true; dim = 'minecraft:the_nether'; depois = 'Isqueiro'; sub = 'O mundo de fogo'; d = @(
        'Monte a moldura, acenda com o &eisqueiro&r e entre no portal roxo. Lá há &eouro&r, &equartzo&r e &erestos antigos&r para fazer netherite.'
        ''
        '&cCuidado:&r lava e ghasts matam rápido. Ande devagar e leve blocos para se proteger.'
        ''
        'Objetivo: entrar no Nether.'
    ) }
    @{ t = 'Lombo de hoglin'; id = 'Cozinha e fazenda 4: queijo, Nether e bebidas > Lombo de hoglin'; item = 'mynethersdelight:hoglin_loin'; depois = 'Entrar no Nether'; sub = 'My Nether''s Delight'; d = @(
        'No Nether, o hoglin dá o &elombo de hoglin&r, um ingrediente próprio para cozinhar pratos do mod My Nether''s Delight.'
        ''
        'Objetivo: ter 1 lombo de hoglin.'
    ); p = 'minecraft:crimson_fungus'; n = 4 }
    @{ t = 'Pimenta-bala'; id = 'Cozinha e fazenda 4: queijo, Nether e bebidas > Pimenta-bala'; item = 'mynethersdelight:bullet_pepper'; depois = 'Lombo de hoglin'; d = @(
        'A &epimenta-bala&r vem de uma planta que cresce no Nether e serve de ingrediente na cozinha.'
        ''
        'Aperte &eU&r nela, no JEI, para ver os pratos disponíveis.'
        ''
        'Objetivo: ter 1 pimenta-bala.'
    ) }
    @{ t = 'Ghast seco'; id = 'Explorar > Ghast seco'; opcional = $true; item = 'minecraft:dried_ghast'; mod = @('vanillabackport'); depois = 'Entrar no Nether'; d = @(
        'O &eghast seco&r é um bloco. Aperte &eR&r no item para ver a receita.'
        ''
        'Ponha ele na água para hidratar e virar um &eGhast Feliz&r, que dá para montar com um arreio.'
        ''
        'Objetivo: 1 ghast seco.'
    ) }
    @{ t = 'Sapo do Nether'; id = 'Bichos do mundo 1: domar e caçar > Sapo do Nether'; conquista = 'alexsmobs:alexsmobs/tame_warped_toad'; depois = 'Entrar no Nether'; d = @(
        'O &eSapo Distorcido&r vive no Nether e pode ser domado com larvas.'
        ''
        'Segundo o mod, ele funciona como a defesa perfeita contra insetos gigantes.'
        ''
        'Objetivo: domar um Sapo Distorcido.'
    ) }
    @{ t = 'Posto de troca'; id = 'Utilidades 2: trocas, vilas e música > Posto de troca'; marco = $true; item = 'barteringstation:bartering_station'; depois = 'Entrar no Nether'; sub = 'Bartering Station'; d = @(
        'A &eEstação de Trocas&r troca &elingotes de ouro&r com &epiglins&r por perto, mostrando quantos achou. Receita: 2 lingotes de ouro e 4 tábuas (aperte &eR&r no item).'
        ''
        'Ponha ouro nela e pegue as recompensas, ou ligue funis para pôr ouro e tirar os itens.'
        ''
        'Objetivo: fazer a Estação de Trocas.'
    ); p = 'minecraft:hopper'; n = 2 }
    @{ t = 'Floresta invertida'; id = 'Volta ao mundo > Floresta invertida'; bioma = 'incendium:inverted_forest'; depois = 'Entrar no Nether'; d = @(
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
    @{ t = 'Nether mais cheio'; id = 'Nether e End > Nether mais cheio'; mod = @('mns-moogs-nether-structures', 'repurposed-structures-forge'); depois = 'Entrar no Nether'; d = @(
        'Os mods de estruturas do Moogs e o Repurposed Structures colocam várias &econstruções&r novas pelo Nether.'
        ''
        'Explore a dimensão e encontre pelo menos uma construção diferente que você nunca viu.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Castelo de pedra-negra'; id = 'Nether e End > Castelo de pedra-negra'; estrutura = 'formationsnether:blackstone_castle'; mod = @('formations-nether'); depois = 'Nether mais cheio'; sub = 'Formations Nether'; d = @(
        'O mod &eFormations Nether&r espalha construções pequenas e médias pelo Nether, como castelos, templos e acampamentos.'
        ''
        'Explore o mapa até localizar uma dessas estruturas.'
        ''
        'Objetivo: achar um castelo de pedra-negra.'
    ) }
    @{ t = 'Fortaleza do Nether'; id = 'Nether e End > Fortaleza do Nether'; marco = $true; estrutura = 'betterfortresses:fortress'; depois = 'Entrar no Nether'; sub = 'Casa dos blazes'; d = @(
        'A fortaleza do Nether ficou maior e lá nascem os &eblazes&r e os &eesqueletos-wither&r.'
        ''
        'Leve armadura boa, blocos para ponte e comida. &cCair na lava é o perigo número um.&r'
        ''
        'Objetivo: achar a fortaleza do Nether.'
    ) }
    @{ t = 'Vara de blaze'; id = 'Nether e End > Vara de blaze'; item = 'minecraft:blaze_rod'; q = 6; depois = 'Fortaleza do Nether'; d = @(
        'Os blazes voam e atiram bolas de fogo. Use &earco&r ou bolas de neve, e ataque de perto só quando descerem.'
        ''
        'A &eVara de Blaze&r vira &ePó de Blaze&r, usado nos olhos de ender (aperte &eR&r no item).'
        ''
        'Objetivo: 6 varas de blaze.'
    ); p = 'minecraft:ender_pearl'; n = 2 }
    @{ t = 'Derrotar o Incêndio'; id = 'Bichos do mundo 2: monstros e perigos > Wildfire'; opcional = $true; conquista = 'friendsandfoes:nether/kill_wildfire'; sacola = 'epica'; depois = 'Vara de blaze'; d = @(
        'O &eIncêndio&r (Wildfire) é um inimigo forte que vive no Nether.'
        ''
        '&cLeve armadura, resistência ao fogo e comida antes de enfrentar um.&r'
        ''
        'Objetivo: derrotar um Incêndio.'
    ) }
    @{ t = 'Castelo proibido'; id = 'Nether e End > Castelo proibido'; estrutura = 'incendium:forbidden_castle'; depois = 'Fortaleza do Nether'; d = @(
        'O mod &eIncendium&r traz construções novas ao Nether, como o &ecastelo proibido&r, grande e cheio de perigos.'
        ''
        'Essa estrutura aparece no bioma Ash Barrens.'
        ''
        'Objetivo: achar o castelo proibido.'
    ) }
    @{ t = 'Vila piglin'; id = 'Nether e End > Vila piglin'; opcional = $true; estrutura = 'incendium:piglin_village'; depois = 'Castelo proibido'; d = @(
        'Uma &evila de piglins&r do mod &eIncendium&r aparece nas florestas carmesim e distorcida.'
        ''
        'Vista uma peça de armadura de &eouro&r para que os piglins não ataquem.'
        ''
        'Objetivo: achar a vila piglin.'
    ) }
    @{ t = 'Fortaleza dos piglins'; id = 'Nether e End > Fortaleza dos piglins'; opcional = $true; conquista = 'nova_structures:nether/find_donjon'; depois = 'Castelo proibido'; d = @(
        'O mod &eDungeons and Taverns&r adiciona um &edonjon&r dos piglins espalhado pelo Nether.'
        ''
        'Explore a dimensão até encontrar essa estrutura.'
        ''
        'Objetivo: achar o donjon dos piglins.'
    ) }
) }
