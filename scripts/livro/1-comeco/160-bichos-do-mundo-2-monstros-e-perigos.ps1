@{ t = 'Bichos do mundo 2: monstros e perigos'; g = 'Começo'; icone = 'minecraft:spider_eye'; sub = 'Monstros novos para enfrentar'; m = @(
    @{ t = 'Labirinto de gelo'; marco = $true; sub = 'Aquamirae'; d = @(
        'O &eAquamirae&r tem um labirinto de gelo que cobre o bioma &eOceano congelado profundo&r, com navios piratas congelados.'
        ''
        '&cLeve armadura, comida e roupa para o frio.&r'
        ''
        'Objetivo: entrar no labirinto de gelo.'
    ); conquista = 'aquamirae:adventure/find_ice_maze'; p = 'minecraft:cooked_beef'; n = 8 }
    @{ t = 'Corneta de concha'; depois = 'Labirinto de gelo'; d = @(
        'O &eChifre de Concha&r pode ser achado nos navios piratas congelados.'
        ''
        'Objetivo: pegar um Chifre de Concha.'
    ); conquista = 'aquamirae:adventure/obtain_shell_horn' }
    @{ t = 'Chave congelada'; depois = 'Corneta de concha'; forma = 'diamond'; sacola = 'epica'; d = @(
        'O &eFantasma da Capitã Cornelia&r guarda a &eChave Congelada&r. Vença ele para pegar a chave.'
        ''
        '&cLeve armadura boa: é um chefe.&r'
        ''
        'Objetivo: pegar a Chave Congelada.'
    ); conquista = 'aquamirae:adventure/obtain_frozen_key' }
    @{ t = 'Montaria de casco'; depois = 'Chave congelada'; opcional = $true; d = @(
        'Um &eScuttler&r pode crescer e virar um &eShellback&r, que serve de montaria. Aperte &eU&r no Shellback, no JEI, para ver como.'
        ''
        'Objetivo: domar um Shellback.'
    ); conquista = 'aquamirae:adventure/tame_shellback' }
    @{ t = 'Iceologer'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Friends and Foes'; d = @(
        'O &eGeleiro&r (Iceologer) é um mago de gelo. Ele fica em uma cabana de gelo.'
        ''
        '&cLeve armadura e comida: ele usa magia.&r'
        ''
        'Objetivo: derrotar um Geleiro.'
    ); conquista = 'friendsandfoes:adventure/kill_iceologer' }
    @{ t = 'Esconde-esconde'; depois = 'Iceologer'; d = @(
        'O &eMalandro&r (Rascal) brinca de esconde-esconde. Ache ele três vezes no jogo dele.'
        ''
        'Objetivo: ganhar o esconde-esconde do Malandro.'
    ); conquista = 'friendsandfoes:adventure/complete_hide_and_seek_game' }
    @{ t = 'Wildfire'; depois = 'Esconde-esconde'; opcional = $true; sacola = 'epica'; d = @(
        'O &eIncêndio&r (Wildfire) vive no Nether. Vença um.'
        ''
        '&cLeve armadura, resistência ao fogo e comida.&r'
        ''
        'Objetivo: derrotar um Incêndio.'
    ); conquista = 'friendsandfoes:nether/kill_wildfire' }
    @{ t = 'Planta carnívora'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Mowzie''s Mobs'; d = @(
        'A &eFoliata&r (Foliaath) é um monstro do Mowzie''s Mobs. Mantenha distância e vença uma.'
        ''
        'Objetivo: derrotar uma Foliata.'
    ); conquista = 'mowziesmobs:kill_foliaath' }
    @{ t = 'Disfarce'; depois = 'Planta carnívora'; opcional = $true; d = @(
        'Vista uma máscara dos &eUmvuthana&r e entre em um &eArvoredo Umvuthana&r sem ser visto. Aperte &eU&r em uma máscara, no JEI, para ver como conseguir.'
        ''
        'Objetivo: entrar disfarçado em um arvoredo dos Umvuthana.'
    ); conquista = 'mowziesmobs:sneak_grove' }
    @{ t = 'Creeper do deserto'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Creeper Overhaul'; d = @(
        'O &eCreeper Overhaul&r traz creepers novos, cada um com a cara de um lugar. Procure o &eCreeper do Deserto&r nos desertos.'
        ''
        '&cMantenha distância: creepers explodem.&r'
        ''
        'Objetivo: derrotar um Creeper do Deserto.'
    ); mata = 'creeperoverhaul:desert_creeper' }
    @{ t = 'Creeper da selva'; depois = 'Creeper do deserto'; d = @(
        'O &eCreeper da Selva&r é outro da família. Procure na selva.'
        ''
        'Objetivo: derrotar um Creeper da Selva.'
    ); mata = 'creeperoverhaul:jungle_creeper' }
    @{ t = 'Creeper da caverna'; depois = 'Creeper da selva'; d = @(
        'O &eCreeper de Caverna&r espera nas cavernas. Leve tochas e olhe os cantos.'
        ''
        'Objetivo: derrotar um Creeper de Caverna.'
    ); mata = 'creeperoverhaul:cave_creeper' }
    @{ t = 'Esqueleto gélido'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Variants and Ventures'; d = @(
        'O &eVariants and Ventures&r traz novas versões de monstros. O &eGélido&r é a versão congelada do zumbi.'
        ''
        'Objetivo: derrotar um Gélido.'
    ); mata = 'variantsandventures:gelid' }
    @{ t = 'Monstro do pântano'; depois = 'Esqueleto gélido'; d = @(
        'O &eAfundado&r (Murk) é a versão afundada do esqueleto. Ele atira em você.'
        ''
        'Objetivo: derrotar um Afundado.'
    ); mata = 'variantsandventures:murk' }
    @{ t = 'Monstro da mata'; depois = 'Monstro do pântano'; d = @(
        'O &eVerdejante&r (Thicket) é a versão do zumbi da selva.'
        ''
        'Objetivo: derrotar um Verdejante.'
    ); mata = 'variantsandventures:thicket' }
    @{ t = 'Aranhas que escalam'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; mod = @('nyfs-spiders'); sub = 'Nyf''s Spiders'; d = @(
        'O mod &eNyf''s Spiders&r muda o comportamento das aranhas.'
        ''
        'Fique atento ao entrar em caverna. Clique em &aConcluir&r.'
    ) }
) }
