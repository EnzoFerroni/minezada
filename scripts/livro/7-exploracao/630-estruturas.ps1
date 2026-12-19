@{ t = 'Estruturas'; id = 'Vilas e ruínas'; g = 'Exploração'; era = 2; icone = 'minecraft:bell'; sub = 'Explore vilas, torres, ruínas e monumentos espalhados pelo mundo.'; m = @(
    @{ t = 'Viajante'; id = 'Pelo mundo > Viajante'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'Vários mods espalham &eestruturas pequenas&r pelo mundo: ruínas, torres, acampamentos, pontes e vilas novas.'
        ''
        'Para achar uma estrutura sem andar à toa, faça uma &eBússola do Explorador&r (aperte &eR&r no item). Clique direito com ela, escolha a estrutura em &eSelecionar Estrutura&r e clique em &eBuscar Grupo&r.'
        ''
        'Quase todas as construções têm baú. Vale parar para olhar.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Vila nova'; id = 'Pelo mundo > Vila nova'; marco = $true; estrutura = 'towns_and_towers:exclusives/village_swedish'; depois = 'Viajante'; sub = 'Vilas'; d = @(
        'O &eTowns and Towers&r traz vilas de estilos diferentes. A &evila sueca&r aparece em florestas e taigas frias.'
        ''
        'Clique direito em um aldeão para trocar esmeraldas por itens úteis.'
        ''
        'Objetivo: achar uma vila sueca.'
    ) }
    @{ t = 'Vila mediterrânea'; id = 'Pelo mundo > Vila mediterrânea'; opcional = $true; estrutura = 'towns_and_towers:exclusives/village_mediterranean'; depois = 'Vila nova'; d = @(
        'A &evila mediterrânea&r é outra vila adicionada pelo mod &eTowns and Towers&r.'
        ''
        'Ela aparece em biomas de matagais e arbustais de clima quente pelo mundo.'
        ''
        'Objetivo: achar uma vila mediterrânea.'
    ) }
    @{ t = 'Vila do pântano'; id = 'Pelo mundo > Vila do pântano'; conquista = 'nova_structures:adventure/find_swamp_village'; depois = 'Vila nova'; d = @(
        'Esta &evila no pântano&r faz parte das construções do mod &eDungeons and Taverns&r.'
        ''
        'Procure por ela ao explorar biomas de pântano pelo mundo.'
        ''
        'Objetivo: achar uma vila no pântano.'
    ) }
    @{ t = 'Cem estruturas'; id = 'Pelo mundo > Cem estruturas'; opcional = $true; mod = @('moogs-voyager-structures'); depois = 'Vila nova'; sub = 'Moog''s Voyager Structures'; d = @(
        'O &eMoog''s Voyager Structures&r espalha mais de 100 estruturas pequenas pelo mundo: casas, poços, ilhas flutuantes e muito mais.'
        ''
        'Objetivo: achar três estruturas diferentes e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Torre do mago'; id = 'Pelo mundo > Torre do mago'; marco = $true; estrutura = 'structory_towers:wizard_tower'; depois = 'Viajante'; sub = 'Torres e ruínas'; d = @(
        'O &eStructory Towers&r espalha torres pelo mundo. A &etorre do mago&r aparece em florestas.'
        ''
        'Entre com cuidado: pode ter &ccriaturas&r no caminho.'
        ''
        'Objetivo: achar a torre do mago.'
    ) }
    @{ t = 'Acampamento'; id = 'Pelo mundo > Acampamento'; estrutura = 'explorify:campsite'; depois = 'Torre do mago'; d = @(
        'O &eExplorify&r traz acampamentos, mausoléus e torres de vigia pelo mundo.'
        ''
        'O &eacampamento&r aparece em biomas de taigas durante a sua exploração.'
        ''
        'Objetivo: achar um acampamento.'
    ) }
    @{ t = 'Mansão velha'; id = 'Pelo mundo > Mansão velha'; estrutura = 'structory:old_manor'; depois = 'Torre do mago'; d = @(
        'O &eStructory&r tem ruínas com história. A &emansão velha&r aparece na floresta escura e nas taigas de pinheiros e abetos antigos.'
        ''
        'Objetivo: achar a mansão velha.'
    ) }
    @{ t = 'Cemitério'; id = 'Pelo mundo > Cemitério'; opcional = $true; estrutura = 'structory:graveyard'; depois = 'Mansão velha'; d = @(
        'Este &ecemitério&r abandonado também faz parte das construções do mod &eStructory&r.'
        ''
        'Leve &etochas&r e uma &eespada&r antes de explorar o local.'
        ''
        'Objetivo: achar um cemitério.'
    ) }
    @{ t = 'Mausoléu'; id = 'Pelo mundo > Mausoléu'; opcional = $true; estrutura = 'explorify:mausoleum'; depois = 'Acampamento'; d = @(
        'Este &emausoléu&r faz parte das construções adicionadas pelo mod &eExplorify&r.'
        ''
        'Para encontrá-lo, procure em biomas de florestas e taigas pelo mundo.'
        ''
        'Objetivo: achar um mausoléu.'
    ) }
    @{ t = 'Monumento do oceano'; id = 'Pelo mundo > Monumento do oceano'; marco = $true; estrutura = 'betteroceanmonuments:ocean_monument'; depois = 'Viajante'; sub = 'Oceano'; d = @(
        'O monumento do oceano fica em oceano fundo. Leve uma &ePoção de Respiração Aquática&r e um &eBalde de Leite&r: o leite tira a &cExaustão&r que o &cGuardião-Mestre&r causa.'
        ''
        'Objetivo: achar um monumento do oceano.'
    ) }
    @{ t = 'Vilas e caminhos'; id = 'Explorar > Vilas e caminhos'; mod = @('mmv-moogs-missing-villages', 'mp-moogs-paths'); depois = 'Viajante'; d = @(
        'O mundo agora tem &evilas na selva, no pântano e na floresta escura&r, além de &ecaminhos de terra&r pelo mundo.'
        ''
        'Aldeões cartógrafos podem vender mapas que apontam para essas vilas. Ao encontrar uma delas, finalize a tarefa.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Mansão da floresta'; id = 'Explorar > Mansão da floresta'; estrutura = 'minecraft:mansion'; mod = @('explorers-compass'); depois = 'Viajante'; d = @(
        'Use a &eBússola do Explorador&r para escolher a &emansão da floresta&r e seguir a busca. Ela fica longe e tem &eillagers&r dentro.'
        ''
        '&cLeve armadura, comida e armas:&r os illagers são fortes.'
        ''
        'Objetivo: achar uma mansão da floresta.'
    ) }
    @{ t = 'Vila dos sapos'; id = 'Animais > Vila dos sapos'; opcional = $true; estrutura = 'ribbits:ribbit_village'; depois = 'Viajante'; sub = 'Ribbits'; d = @(
        'O mod Ribbits cria vilas de sapos pelo mundo. A missão pede para localizar uma dessas estruturas andando pelos pântanos.'
        ''
        'Objetivo: achar uma vila de sapos.'
    ) }
) }
