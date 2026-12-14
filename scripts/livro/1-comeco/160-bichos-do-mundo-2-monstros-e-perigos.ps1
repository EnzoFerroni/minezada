@{ t = 'Bichos do mundo 2: monstros e perigos'; g = 'Começo'; icone = 'minecraft:spider_eye'; sub = 'Monstros novos para enfrentar'; m = @(
    @{ t = 'Labirinto de gelo'; marco = $true; sub = 'Aquamirae'; d = @(
        'O &eAquamirae&r tem um labirinto de gelo no bioma Oceano Congelado Profundo, cheio de navios afundados.'
        ''
        '&cLeve armadura, comida e roupa para o frio.&r'
        ''
        'Objetivo: entrar no labirinto de gelo.'
    ); conquista = 'aquamirae:adventure/find_ice_maze' }
    @{ t = 'Corneta de concha'; depois = 'Labirinto de gelo'; d = @(
        'Procure um &eChifre de Concha&r nos navios piratas congelados.'
        ''
        'Objetivo: pegar um Chifre de Concha.'
    ); conquista = 'aquamirae:adventure/obtain_shell_horn' }
    @{ t = 'Chave congelada'; depois = 'Corneta de concha'; d = @(
        'O Fantasma da &eCapitã Cornelia&r guarda uma &eChave Congelada&r. Vença ele para pegar a chave.'
        ''
        '&cLeve armadura boa: é um chefe.&r'
        ''
        'Objetivo: pegar a Chave Congelada.'
    ); conquista = 'aquamirae:adventure/obtain_frozen_key' }
    @{ t = 'Montaria de casco'; depois = 'Chave congelada'; opcional = $true; d = @(
        'Crie um &eScuttler&r até virar um &eShellback&r e domine ele para montar. Aperte &eU&r no Shellback no JEI para ver como.'
        ''
        'Objetivo: domar um Shellback.'
    ); conquista = 'aquamirae:adventure/tame_shellback' }
    @{ t = 'Iceologer'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Friends and Foes'; d = @(
        'O &eIceologer&r é um mago de gelo. Ele mora em cabanas dos biomas de neve. Vença um.'
        ''
        '&cLeve armadura e comida: ele usa magia.&r'
        ''
        'Objetivo: derrotar um Iceologer.'
    ); conquista = 'friendsandfoes:adventure/kill_iceologer' }
    @{ t = 'Esconde-esconde'; depois = 'Iceologer'; d = @(
        'O &eRascal&r vive em minas abandonadas e brinca de esconde-esconde. Ache ele três vezes e ele dá um prêmio.'
        ''
        'Objetivo: ganhar o esconde-esconde do Rascal.'
    ); conquista = 'friendsandfoes:adventure/complete_hide_and_seek_game' }
    @{ t = 'Wildfire'; depois = 'Esconde-esconde'; opcional = $true; d = @(
        'O &eIncêndio&r (Wildfire) mora nas cidadelas do Nether. Vença um.'
        ''
        '&cLeve armadura, resistência ao fogo e comida.&r'
        ''
        'Objetivo: derrotar um Incêndio.'
    ); conquista = 'friendsandfoes:nether/kill_wildfire' }
    @{ t = 'Planta carnívora'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Mowzie''s Mobs'; d = @(
        'A &eFoliata&r (Foliaath) parece uma planta, mas morde. Mantenha distância e vença uma.'
        ''
        'Objetivo: derrotar uma Foliata.'
    ); conquista = 'mowziesmobs:kill_foliaath' }
    @{ t = 'Disfarce'; depois = 'Planta carnívora'; opcional = $true; d = @(
        'Vista uma máscara de &eUmvuthana&r (como a Máscara do Medo) e entre em um bosque deles sem ser visto. Aperte &eU&r na máscara para ver como conseguir.'
        ''
        'Objetivo: entrar disfarçado em um bosque dos Umvuthana.'
    ); conquista = 'mowziesmobs:sneak_grove' }
    @{ t = 'Creeper do deserto'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Creeper Overhaul'; d = @(
        'O &eCreeper Overhaul&r troca o creeper por versões de cada bioma, com ataques diferentes. Procure no deserto.'
        ''
        '&cMantenha distância: creepers explodem.&r'
        ''
        'Objetivo: derrotar um Creeper do Deserto.'
    ); mata = 'creeperoverhaul:desert_creeper' }
    @{ t = 'Creeper da selva'; depois = 'Creeper do deserto'; d = @(
        'O &eCreeper da Selva&r é mais um da família. Procure na selva.'
        ''
        'Objetivo: derrotar um Creeper da Selva.'
    ); mata = 'creeperoverhaul:jungle_creeper' }
    @{ t = 'Creeper da caverna'; depois = 'Creeper da selva'; d = @(
        'O &eCreeper da Caverna&r espera no escuro, nas cavernas. Leve tochas e olhe os cantos.'
        ''
        'Objetivo: derrotar um Creeper da Caverna.'
    ); mata = 'creeperoverhaul:cave_creeper' }
    @{ t = 'Esqueleto gélido'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; sub = 'Variants and Ventures'; d = @(
        'O &eVariants and Ventures&r traz novas versões de monstros para cada bioma. O &eGelido&r é a versão do esqueleto nos lugares de neve e gelo.'
        ''
        'Objetivo: derrotar um Gelido.'
    ); mata = 'variantsandventures:gelid' }
    @{ t = 'Monstro do pântano'; depois = 'Esqueleto gélido'; d = @(
        'O &eAfundado&r (Murk) é uma versão de esqueleto dos oceanos mornos. Vença um.'
        ''
        'Objetivo: derrotar um Afundado.'
    ); mata = 'variantsandventures:murk' }
    @{ t = 'Monstro da mata'; depois = 'Monstro do pântano'; d = @(
        'O &eVerdejante&r (Thicket) vive nas selvas. Vença um.'
        ''
        'Objetivo: derrotar um Verdejante.'
    ); mata = 'variantsandventures:thicket' }
    @{ t = 'Aranhas que escalam'; depois = 'Bichos do mundo 1: domar e caçar > Safári'; mod = @('nyfs-spiders'); sub = 'Nyf''s Spiders'; d = @(
        'As &earanhas&r agora andam pelas paredes e pelo teto. Elas também acham o caminho em volta de obstáculos.'
        ''
        'Olhe para cima antes de entrar em caverna. Clique em &aConcluir&r.'
    ) }
) }
