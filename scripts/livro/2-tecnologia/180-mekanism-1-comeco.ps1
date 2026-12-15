@{ t = 'Mekanism 1: começo'; g = 'Tecnologia'; icone = 'mekanism:metallurgic_infuser'; sub = 'Máquinas elétricas e aço'; m = @(
    @{ t = 'O que é o Mekanism'; marco = $true; sub = 'Comece por aqui'; mod = 'mekanism'; d = @(
        'O &eMekanism&r é um mod de máquinas elétricas. Ele rende mais lingotes por minério, usa gases e fluidos e chega até teletransporte e armadura de ficção científica.'
        ''
        'Tudo anda com &benergia&r. É mais complexo que o Create, então vá com calma: este capítulo faz o básico e os próximos mostram o resto.'
        ''
        'Dica: com o mouse em cima de qualquer item, aperte &eR&r para ver a receita e &eU&r para ver onde ele é usado (JEI).'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 4 }
    @{ t = 'Ósmio'; depois = 'O que é o Mekanism'; d = @(
        'O &eósmio&r é o metal do Mekanism. O &eminério de ósmio&r aparece dentro de cavernas, com pintas azuladas na pedra.'
        ''
        'Quebre com picareta de ferro ou melhor e derreta o minério bruto na fornalha.'
        ''
        'Objetivo: 8 lingotes de ósmio.'
    ); item = 'mekanism:ingot_osmium'; q = 8 }
    @{ t = 'Infusor metalúrgico'; depois = 'Ósmio'; marco = $true; sub = 'Misturar materiais'; d = @(
        'O &einfusor metalúrgico&r junta um item com um material que fica ao lado, como &ecarvão&r ou &eredstone&r. É com ele que você faz o &eaço&r.'
        ''
        'Como os cabos vêm depois do aço, coloque &eredstone&r no espaço de &benergia&r da máquina ou ligue direto em uma fonte do capítulo &aMekanism 4: geradores&r.'
        ''
        'Objetivo: fazer o infusor metalúrgico.'
    ); item = 'mekanism:metallurgic_infuser'; p = 'minecraft:coal'; n = 8 }
    @{ t = 'Ferro enriquecido'; depois = 'Infusor metalúrgico'; d = @(
        'Ponha um lingote de ferro no infusor e carvão no espaço de material. O resultado é o &eferro enriquecido&r, o primeiro passo do aço.'
        ''
        'Objetivo: 8 ferros enriquecidos.'
    ); item = 'mekanism:enriched_iron'; q = 8 }
    @{ t = 'Pó de aço'; depois = 'Ferro enriquecido'; d = @(
        'Ferro enriquecido com mais carvão no infusor vira &epó de aço&r.'
        ''
        'Objetivo: 8 pós de aço.'
    ); item = 'mekanism:dust_steel'; q = 8 }
    @{ t = 'Aço'; depois = 'Pó de aço'; d = @(
        'Leve o pó de aço para a fornalha comum: sai o &elingote de aço&r, o metal das máquinas.'
        ''
        'Objetivo: 8 lingotes de aço.'
    ); item = 'mekanism:ingot_steel'; q = 8 }
    @{ t = 'Cabo universal'; depois = 'Aço'; marco = $true; sub = 'Energia nos fios'; d = @(
        'Toda máquina do Mekanism precisa de &benergia&r. O &ecabo universal&r leva essa energia de onde ela é feita até onde ela é gasta.'
        ''
        'Sem energia, a barra vermelha ao lado da máquina fica vazia e nada acontece.'
        ''
        'Objetivo: 8 cabos universais.'
    ); item = 'mekanism:basic_universal_cable'; q = 8; p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Revestimento de aço'; depois = 'Aço'; marco = $true; sub = 'Base das máquinas'; d = @(
        '{image:mekanism:textures/block/steel_casing.png width:32 height:32 align:center}'
        'O &erevestimento de aço&r é a base de quase todas as máquinas do Mekanism. Aperte &eR&r nele para ver o que leva.'
        ''
        'Objetivo: fazer o revestimento de aço.'
    ); item = 'mekanism:steel_casing'; p = 'mekanism:ingot_steel'; n = 8 }
    @{ t = 'Cubo de energia'; depois = 'Revestimento de aço'; d = @(
        'O &ecubo de energia&r guarda &benergia&r, como uma bateria grande. Máquinas e cabos puxam dele quando falta.'
        ''
        'Mais para a frente ele sobe de nível com instaladores.'
        ''
        'Objetivo: fazer um cubo de energia.'
    ); item = 'mekanism:basic_energy_cube' }
    @{ t = '> Ligar uma fonte'; link = 'Mekanism 4: geradores > Gerador de calor'; depois = 'Cubo de energia' }
    @{ t = 'Circuito básico'; depois = 'Revestimento de aço'; d = @(
        'O &ecircuito de controle básico&r entra em muitas receitas do Mekanism, de máquinas a melhorias.'
        ''
        'Ele é feito no &einfusor metalúrgico&r: aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 4 circuitos básicos.'
    ); item = 'mekanism:basic_control_circuit'; q = 4 }
    @{ t = 'Fornalha elétrica'; depois = 'Circuito básico'; d = @(
        'A &efornalha energizada&r cozinha sem carvão, só com &benergia&r, e mais rápido que a comum.'
        ''
        'Ligue um cabo nela, ponha o item em cima e veja o resultado sair.'
        ''
        'Objetivo: fazer a fornalha energizada.'
    ); item = 'mekanism:energized_smelter' }
    @{ t = 'Triturador'; depois = 'Fornalha elétrica'; opcional = $true; d = @(
        'O &etriturador&r mói lingotes e minérios em pó e quebra pedra em cascalho. Os próximos capítulos usam muito.'
        ''
        'Objetivo: fazer o triturador.'
    ); item = 'mekanism:crusher' }
    @{ t = 'Baú pessoal'; depois = 'Revestimento de aço'; opcional = $true; d = @(
        'O &ebaú pessoal&r só abre para quem o colocou. Bom no servidor, para guardar o que é seu.'
        ''
        'Objetivo: fazer um baú pessoal.'
    ); item = 'mekanism:personal_chest' }
    @{ t = 'Configurador'; depois = 'Revestimento de aço'; d = @(
        'O &econfigurador&r escolhe, lado por lado, o que entra e o que sai de uma máquina.'
        ''
        'Clique direito para ver o lado atual, &eShift&r + clique direito para mudar o lado e &eShift&r + scroll para trocar o modo da ferramenta.'
        ''
        'Objetivo: fazer um configurador.'
    ); item = 'mekanism:configurator' }
    @{ t = 'Melhorias'; depois = 'Triturador'; d = @(
        'As &emelhorias&r de velocidade e de &benergia&r vão na aba de melhorias da máquina e deixam ela mais rápida.'
        ''
        'Para a de velocidade, moa ósmio no &etriturador&r para conseguir o &epó de ósmio&r e aperte &eR&r no item.'
        ''
        'Objetivo: fazer uma melhoria de velocidade.'
    ); item = 'mekanism:upgrade_speed' }
    @{ t = 'Instalador de nível'; depois = 'Melhorias'; opcional = $true; d = @(
        'O &einstalador de nível básico&r sobe uma máquina um nível: uma máquina comum vira &efábrica&r. Clique com ele na máquina.'
        ''
        'Objetivo: fazer o instalador de nível básico.'
    ); item = 'mekanism:basic_tier_installer' }
    @{ t = 'Fábrica'; depois = 'Instalador de nível'; marco = $true; opcional = $true; sub = 'Várias de uma vez'; d = @(
        'A &efábrica de fundição&r processa vários itens ao mesmo tempo. Fica ainda melhor com melhorias de velocidade.'
        ''
        'Objetivo: fazer a fábrica de fundição básica.'
    ); item = 'mekanism:basic_smelting_factory'; p = 'mekanism:basic_control_circuit'; n = 2 }
    @{ t = 'Paxel de ósmio'; depois = 'O que é o Mekanism'; opcional = $true; sub = 'Mekanism Tools'; d = @(
        'O &epaxel&r junta picareta, machado e pá. Há armaduras e ferramentas para cada metal do Mekanism.'
        ''
        'Objetivo: fazer 1 paxel de ósmio.'
    ); item = 'mekanismtools:osmium_paxel' }
) }
