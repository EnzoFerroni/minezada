@{ t = 'Agricultura mística 2: addons'; g = 'Começo'; icone = 'mysticalagradditions:insanium_essence'; sub = 'Vasos, Create, cozinha e o nível 6'; m = @(
    @{ t = 'Agricultura conectada'; marco = $true; mod = @('mystical-agriculture'); sub = 'Comece por aqui'; d = @(
        'Faça antes o capítulo &aAgricultura mística&r até ter a primeira semente.'
        ''
        'Aqui as sementes se ligam aos outros mods: &evasos&r, máquinas do &eCreate&r e a cozinha do &eFarmer''s Delight&r. No fim vem o &enível 6&r.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Semente no vaso'; depois = 'Agricultura conectada'; marco = $true; mod = @('botany-pots-mystical-agriculture-compat'); sub = 'Botany Pots'; d = @(
        'As sementes do Mystical Agriculture crescem no &evaso&r do Botany Pots.'
        ''
        'O solo do vaso precisa ser do &emesmo nível&r da semente ou maior. Exemplo: semente de nível 2 pede Terra de Prudentium.'
        ''
        'Objetivo: colher uma semente mística em um vaso e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Triturar no Create'; depois = 'Semente no vaso'; marco = $true; mod = @('cf:1809837'); sub = 'Create'; d = @(
        'As &erodas de trituração&r do Create dão mais essência por minério de Inferium e mais fragmentos por minério de Prosperidade.'
        ''
        'Semente sobrando? A &emó&r transforma cada uma em &e2 essências&r dela.'
        ''
        'Objetivo: moer uma semente e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Cristal por nível'; depois = 'Agricultura conectada'; marco = $true; sub = 'Tiered Crystals'; d = @(
        'Agora cada nível de essência tem o seu &ecristal de infusão&r. Cada cristal pede o anterior na receita.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 cristal de Inferium.'
    ); item = 'matc:inferium_crystal' }
    @{ t = 'Cristal de Prudentium'; depois = 'Cristal por nível'; d = @(
        'O próximo da fila. Aperte &eU&r no cristal, no JEI, para ver quais essências ele faz.'
        ''
        'Objetivo: fazer 1 cristal de Prudentium.'
    ); item = 'matc:prudentium_crystal' }
    @{ t = 'Cristal de Supremium'; depois = 'Cristal de Prudentium'; opcional = $true; d = @(
        'O último cristal da fila. Antes dele vêm o de Tertium e o de Imperium.'
        ''
        'Objetivo: fazer 1 cristal de Supremium.'
    ); item = 'matc:supremium_crystal' }
    @{ t = 'Faca de essência'; depois = 'Agricultura conectada'; marco = $true; sub = 'Mystical Delight'; d = @(
        'A &efaca de Inferium&r corta na tábua do Farmer''s Delight. Há uma faca para cada nível de essência.'
        ''
        'Objetivo: fazer 1 faca de Inferium.'
    ); item = 'mysticaldelight:inferium_knife' }
    @{ t = 'Torta de essência'; depois = 'Faca de essência'; d = @(
        'Cada nível de essência tem uma &etorta&r. As de nível maior dão efeitos mais fortes.'
        ''
        'Objetivo: fazer 1 torta de Inferium.'
    ); item = 'mysticaldelight:inferium_pie' }
    @{ t = 'Ingredientes plantados'; depois = 'Faca de essência'; d = @(
        'O &eaglomerado de colheita&r é o material da semente que dá ingredientes de cozinha.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 aglomerado de colheita.'
    ); item = 'mysticaldelight:crop_agglomeratio' }
    @{ t = 'Insanium'; depois = 'Cristal de Supremium'; marco = $true; sub = 'Mystical Agradditions'; d = @(
        '&eInsanium&r é o nível 6, acima do Supremium.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Essência de Insanium.'
    ); item = 'mysticalagradditions:insanium_essence' }
    @{ t = 'Terra de Insanium'; depois = 'Insanium'; d = @(
        'A &eterra de Insanium&r é o melhor solo para as sementes místicas.'
        ''
        'Objetivo: ter 1 terra de Insanium.'
    ); item = 'mysticalagradditions:insanium_farmland' }
    @{ t = 'Plantar Estrela do Nether'; depois = 'Insanium'; opcional = $true; d = @(
        'Sementes de nível 6 crescem em cima de um &enúcleo&r próprio. O &enúcleo da Estrela do Nether&r é o bloco da semente de Estrela do Nether.'
        ''
        'Objetivo: fazer 1 núcleo da Estrela do Nether.'
    ); item = 'mysticalagradditions:nether_star_crux' }
    @{ t = 'Paxel'; depois = 'Cristal por nível'; d = @(
        'O &epaxel&r é picareta, machado e pá em uma ferramenta só.'
        ''
        'Objetivo: fazer 1 paxel de Inferium.'
    ); item = 'mysticalagradditions:inferium_paxel' }
    @{ t = 'Carvão de essência'; depois = 'Cristal por nível'; d = @(
        'O &ecarvão de Inferium&r cozinha mais itens que o carvão comum.'
        ''
        'Objetivo: fazer 1 carvão de Inferium.'
    ); item = 'mysticalagradditions:inferium_coal' }
) }
