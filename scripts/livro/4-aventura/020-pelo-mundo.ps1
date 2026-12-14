@{ t = 'Pelo mundo'; g = 'Aventura'; icone = 'minecraft:filled_map'; sub = 'Vilas, ruínas, torres e acampamentos'; m = @(
    @{ t = 'Viajante'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Vários mods espalham &eestruturas pequenas&r pelo mundo: ruínas, torres, acampamentos, pontes e vilas novas.'
        ''
        'Para achar uma estrutura sem andar à toa, faça uma &eBússola do Explorador&r (aperte &eR&r no item). Clique direito com ela, escolha a estrutura na lista e clique em &eBuscar grupo&r.'
        ''
        'Quase todas as construções têm baú. Vale parar para olhar.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Vila nova'; depois = 'Viajante'; marco = $true; sub = 'Vilas'; d = @(
        'O &eTowns and Towers&r traz vilas de estilos diferentes. A &evila sueca&r aparece em florestas e taigas frias.'
        ''
        'Clique direito em um aldeão para trocar esmeraldas por itens úteis.'
        ''
        'Objetivo: achar uma vila sueca.'
    ); estrutura = 'towns_and_towers:exclusives/village_swedish' }
    @{ t = 'Vila mediterrânea'; depois = 'Vila nova'; opcional = $true; d = @(
        'Outra vila do Towns and Towers. Ela aparece em matagais e terras secas e quentes.'
        ''
        'Objetivo: achar uma vila mediterrânea.'
    ); estrutura = 'towns_and_towers:exclusives/village_mediterranean' }
    @{ t = 'Vila dos sapos'; depois = 'Vila nova'; opcional = $true; d = @(
        'O &eRibbits&r tem vilas de sapos no &epântano&r. Eles trocam itens por &efragmentos de ametista&r: clique direito em um sapo para ver as ofertas.'
        ''
        'Objetivo: achar uma vila de sapos.'
    ); estrutura = 'ribbits:ribbit_village' }
    @{ t = 'Vila do pântano'; depois = 'Vila nova'; opcional = $true; d = @(
        'Uma &evila no pântano&r do Dungeons and Taverns. Procure em biomas de pântano.'
        ''
        'Objetivo: achar uma vila no pântano.'
    ); conquista = 'nova_structures:adventure/find_swamp_village' }
    @{ t = 'Torre do mago'; depois = 'Viajante'; marco = $true; sub = 'Torres e ruínas'; d = @(
        'O &eStructory Towers&r espalha torres pelo mundo. A &etorre do mago&r aparece em florestas.'
        ''
        'Entre com cuidado: pode ter bichos no caminho.'
        ''
        'Objetivo: achar a torre do mago.'
    ); estrutura = 'structory_towers:wizard_tower' }
    @{ t = 'Mansão velha'; depois = 'Torre do mago'; d = @(
        'O &eStructory&r tem ruínas com história. A &emansão velha&r aparece em floresta escura e em taiga de árvores gigantes.'
        ''
        'Objetivo: achar a mansão velha.'
    ); estrutura = 'structory:old_manor' }
    @{ t = 'Cemitério'; depois = 'Mansão velha'; opcional = $true; d = @(
        'Um &ecemitério&r com uma capela abandonada, do Structory.'
        ''
        'Objetivo: achar um cemitério.'
    ); estrutura = 'structory:graveyard' }
    @{ t = 'Acampamento'; depois = 'Torre do mago'; d = @(
        'O &eExplorify&r tem acampamentos, mausoléus e torres de vigia. O &eacampamento&r aparece em taigas.'
        ''
        'Objetivo: achar um acampamento.'
    ); estrutura = 'explorify:campsite' }
    @{ t = 'Mausoléu'; depois = 'Acampamento'; opcional = $true; d = @(
        'Um &emausoléu&r do Explorify. Procure em florestas e taigas.'
        ''
        'Objetivo: achar um mausoléu.'
    ); estrutura = 'explorify:mausoleum' }
    @{ t = 'Mansão illager'; depois = 'Torre do mago'; d = @(
        'O &eDungeons and Taverns&r tem uma &emansão illager&r nova. Dentro moram illagers: leve armadura e espada.'
        ''
        'Objetivo: achar uma mansão illager.'
    ); conquista = 'nova_structures:adventure/find_illager_manor' }
    @{ t = 'Ruínas de cristal'; depois = 'Acampamento'; opcional = $true; d = @(
        'As &eruínas esquecidas&r do Galosphere ficam na superfície, em rios, montanhas, taigas e selvas.'
        ''
        'Elas têm blocos suspeitos. Faça uma &epincel&r (aperte &eR&r no item) e use nos blocos para escavar tesouros.'
        ''
        'Objetivo: achar as ruínas esquecidas.'
    ); conquista = 'galosphere:adventure/find_forgotten_ruins' }
    @{ t = 'Cidade antiga'; depois = 'Viajante'; marco = $true; sub = 'Cuidado com o Warden'; d = @(
        'No subsolo bem fundo e escuro ficam as &ecidades antigas&r. Ande agachado: o barulho chama o &eWarden&r.'
        ''
        'Objetivo: achar uma cidade antiga.'
    ); estrutura = 'minecraft:ancient_city' }
    @{ t = 'Câmaras de desafio'; depois = 'Cidade antiga'; d = @(
        'Salas com &egeradores de desafio&r. Vença as ondas de bichos para ganhar &echaves de desafio&r e abrir os cofres.'
        ''
        'Objetivo: achar uma câmara de desafio.'
    ); estrutura = 'minecraft:trial_chambers' }
    @{ t = 'Monumento do oceano'; depois = 'Viajante'; marco = $true; sub = 'Oceano'; d = @(
        'O monumento do oceano fica em oceano fundo. Leve &epoção de respirar na água&r e leite para tirar a fadiga dos guardiões.'
        ''
        'Objetivo: achar um monumento do oceano.'
    ); estrutura = 'betteroceanmonuments:ocean_monument' }
    @{ t = 'Cem estruturas'; depois = 'Viajante'; mod = @('moogs-voyager-structures'); opcional = $true; sub = 'Moog''s Voyager Structures'; d = @(
        'O &eMoog''s Voyager Structures&r espalha mais de 130 estruturas pequenas pelo mundo: casas, poços, ilhas flutuantes e muito mais.'
        ''
        'Ache três diferentes e clique em &aConcluir&r.'
    ) }
) }
