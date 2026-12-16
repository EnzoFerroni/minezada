@{ t = 'Bichos do mundo 2: monstros e perigos'; g = 'Começo'; icone = 'minecraft:spider_eye'; sub = 'Monstros novos para enfrentar'; m = @(
    @{ t = 'Corneta de concha'; depois = ''; d = @(
        'O &eChifre de Concha&r pode ser achado nos navios piratas congelados.'
        ''
        'Objetivo: pegar um Chifre de Concha.'
    ); conquista = 'aquamirae:adventure/obtain_shell_horn' }
    @{ t = 'Montaria de casco'; depois = 'Corneta de concha'; opcional = $true; d = @(
        'Um &eScuttler&r pode crescer e virar um &eShellback&r, que serve de montaria. Aperte &eU&r no Shellback, no JEI, para ver como.'
        ''
        'Objetivo: domar um Shellback.'
    ); conquista = 'aquamirae:adventure/tame_shellback' }
    @{ t = 'Wildfire'; depois = 'Monstros do mundo > Jogo do Malandro'; opcional = $true; sacola = 'epica'; d = @(
        'O &eIncêndio&r (Wildfire) vive no Nether. Vença um.'
        ''
        '&cLeve armadura, resistência ao fogo e comida.&r'
        ''
        'Objetivo: derrotar um Incêndio.'
    ); conquista = 'friendsandfoes:nether/kill_wildfire' }
) }
