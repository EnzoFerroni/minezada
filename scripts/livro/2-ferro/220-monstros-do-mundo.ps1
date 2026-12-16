@{ t = 'Monstros do mundo'; g = 'Era do Ferro'; era = 2; icone = 'minecraft:zombie_head'; sub = 'Novos monstros e perigos espalhados pelo mundo'; m = @(
    @{ t = 'Aranhas nas cavernas'; id = 'Bichos do mundo 2: monstros e perigos > Aranhas que escalam'; mod = @('nyfs-spiders'); depois = ''; sub = 'Nyf''s Spiders'; d = @(
        'O mod &eNyf''s Spiders&r muda o comportamento das aranhas pelo mundo.'
        ''
        '&cFique atento ao entrar em uma caverna para não ser pego de surpresa.&r'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'O Gélido'; id = 'Bichos do mundo 2: monstros e perigos > Esqueleto gélido'; mata = 'variantsandventures:gelid'; depois = ''; sub = 'Variants and Ventures'; d = @(
        'O mod &eVariants and Ventures&r traz novas versões de monstros para o jogo.'
        ''
        'O &eGélido&r é a versão congelada do zumbi. Prepare suas armas antes de enfrentar um.'
        ''
        'Objetivo: derrotar um Gélido.'
    ) }
    @{ t = 'Afundado e Verdejante'; id = 'Bichos do mundo 2: monstros e perigos > Monstro do pântano'; marco = $true; mata = 'variantsandventures:murk'; depois = 'O Gélido'; d = @(
        'Conheça outros dois monstros: o &eAfundado&r, versão afundada do esqueleto, e o &eVerdejante&r, versão do zumbi da selva.'
        ''
        '&cCuidado ao enfrentar o Afundado, pois ele atira em você.&r'
        ''
        'Objetivo: derrotar um Afundado e um Verdejante.'
    ) }
    @{ t = 'Creepers de bioma'; id = 'Bichos do mundo 2: monstros e perigos > Creeper do deserto'; mata = 'creeperoverhaul:desert_creeper'; depois = ''; sub = 'Creeper Overhaul'; d = @(
        'O &eCreeper Overhaul&r traz creepers novos, cada um com a cara de um lugar. Procure o &eCreeper do Deserto&r nos desertos e o &eCreeper da Selva&r na selva.'
        ''
        '&cMantenha distância: creepers explodem.&r'
        ''
        'Objetivo: derrotar um Creeper do Deserto e um Creeper da Selva.'
    ) }
    @{ t = 'Creeper de caverna'; id = 'Bichos do mundo 2: monstros e perigos > Creeper da caverna'; marco = $true; mata = 'creeperoverhaul:cave_creeper'; depois = 'Creepers de bioma'; d = @(
        'O &eCreeper de Caverna&r espera nas cavernas. Antes de explorar, leve tochas e olhe bem todos os cantos.'
        ''
        '&cMantenha distância ao encontrá-lo: creepers explodem.&r'
        ''
        'Objetivo: derrotar um Creeper de Caverna.'
    ) }
    @{ t = 'Mago de gelo'; id = 'Bichos do mundo 2: monstros e perigos > Iceologer'; marco = $true; conquista = 'friendsandfoes:adventure/kill_iceologer'; depois = ''; sub = 'Friends and Foes'; d = @(
        'O &eGeleiro&r (Iceologer) é um mago de gelo. Para encontrá-lo, procure por uma cabana de gelo.'
        ''
        '&cLeve armadura e comida: ele usa magia.&r'
        ''
        'Objetivo: derrotar um Geleiro.'
    ) }
    @{ t = 'Jogo do Malandro'; id = 'Bichos do mundo 2: monstros e perigos > Esconde-esconde'; opcional = $true; conquista = 'friendsandfoes:adventure/complete_hide_and_seek_game'; depois = 'Mago de gelo'; d = @(
        'O &eMalandro&r (Rascal) brinca de esconde-esconde pelo mundo. Para vencer essa brincadeira, ache ele três vezes no jogo dele.'
        ''
        'Objetivo: ganhar o esconde-esconde do Malandro.'
    ) }
    @{ t = 'Planta carnívora'; id = 'Bichos do mundo 2: monstros e perigos > Planta carnívora'; marco = $true; conquista = 'mowziesmobs:kill_foliaath'; depois = ''; sub = 'Mowzie''s Mobs'; d = @(
        'A &eFoliata&r (Foliaath) é um monstro do Mowzie''s Mobs.'
        ''
        '&cMantenha distância durante o combate para conseguir vencer uma.&r'
        ''
        'Objetivo: derrotar uma Foliata.'
    ) }
    @{ t = 'Disfarce Umvuthana'; id = 'Bichos do mundo 2: monstros e perigos > Disfarce'; opcional = $true; conquista = 'mowziesmobs:sneak_grove'; depois = 'Planta carnívora'; d = @(
        'Vista uma máscara dos &eUmvuthana&r e entre em um &eArvoredo Umvuthana&r sem ser visto.'
        ''
        'Aperte &eU&r em uma máscara, no JEI, para ver como conseguir a sua.'
        ''
        'Objetivo: entrar disfarçado em um arvoredo dos Umvuthana.'
    ) }
) }
