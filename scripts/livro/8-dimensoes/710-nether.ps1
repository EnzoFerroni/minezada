@{ t = 'Nether'; g = 'Dimensões'; era = 4; icone = 'minecraft:blaze_rod'; sub = 'Do portal aos perigos e estruturas do mundo de fogo'; m = @(
    @{ t = 'Portal de obsidiana'; id = 'Dimensões > Obsidiana'; marco = $true; item = 'minecraft:obsidian'; q = 10; depois = ''; sub = 'Comece por aqui'; d = @(
        'Além do mundo normal, há outros &emundos&r com criaturas e itens próprios. Leve &ecomida&r, arma, armadura e blocos. &cNão durma em cama no Nether:&r ela explode.'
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
    @{ t = 'Posto de troca'; id = 'Utilidades 2: trocas, vilas e música > Posto de troca'; marco = $true; item = 'barteringstation:bartering_station'; depois = 'Entrar no Nether'; sub = 'Bartering Station'; d = @(
        'A &eEstação de Trocas&r troca &elingotes de ouro&r com &epiglins&r por perto, mostrando quantos achou. Receita: 2 lingotes de ouro e 4 tábuas (aperte &eR&r no item).'
        ''
        'Ponha ouro nela e pegue as recompensas, ou ligue funis para pôr ouro e tirar os itens.'
        ''
        'Objetivo: fazer a Estação de Trocas.'
    ); p = 'minecraft:hopper'; n = 2 }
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
    @{ t = 'Netherite'; id = 'Colecionador > Netherite'; marco = $true; item = 'minecraft:netherite_ingot'; depois = 'Portal de obsidiana'; sub = 'O metal mais forte'; d = @(
        'No fundo do &cNether&r, cave na altura da &clava&r atrás de &erestos antigos&r e derreta na fornalha para obter &esucata de netherite&r.'
        ''
        'Na mesa de trabalho, junte 4 sucatas com 4 &elingotes de ouro&r. Aperte &eR&r no lingote para ver a receita.'
        ''
        'Objetivo: ter 1 &elingote de netherite&r.'
    ) }
    @{ t = 'Netherite melhor'; id = 'Utilidades 1: mineração e ajudas > Netherite melhor'; marco = $true; depois = 'Netherite'; sub = 'Advanced Netherite'; d = @(
        'O &eAdvanced Netherite&r traz lingotes de netherita melhorados, cada um com ferramentas e armaduras próprias.'
        ''
        'Os degraus seguem uma ordem: netherita, ferro, ouro, esmeralda e diamante. Aperte &eR&r no lingote para ver a receita e &eU&r para ver o uso.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 4 }
    @{ t = 'Lingote com ferro'; id = 'Utilidades 1: mineração e ajudas > Lingote de netherita com ferro'; item = 'advancednetherite:netherite_iron_ingot'; depois = 'Netherite melhor'; d = @(
        'O primeiro degrau é feito sem forma na bancada de trabalho: junte 1 &elingote de netherita&r e 4 &elingotes de ferro&r. Aperte &eR&r no lingote para conferir.'
        ''
        'Os próximos degraus (ouro, esmeralda e diamante) seguem a mesma lógica, usando o lingote anterior com 4 itens do novo material.'
        ''
        'Objetivo: fazer 1 &eLingote de Netherita-Ferro&r.'
    ); p = 'minecraft:diamond'; n = 4 }
    @{ t = 'Picareta melhorada'; id = 'Utilidades 1: mineração e ajudas > Picareta de netherita com diamante'; opcional = $true; item = 'advancednetherite:netherite_diamond_pickaxe'; sacola = 'epica'; depois = 'Lingote com ferro'; d = @(
        'Projeto para o fim do jogo, essa é uma das picaretas mais fortes disponíveis. Aperte &eR&r na picareta para ver.'
        ''
        'Faça na &eBancada de Ferraria&r usando o &emolde de netherita&r, a picareta do degrau anterior (esmeralda) e o &eLingote de Netherita-Diamante&r.'
        ''
        'Objetivo: fazer a &ePicareta de Netherita-Diamante&r.'
    ) }
) }
