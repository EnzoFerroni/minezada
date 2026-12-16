@{ t = 'Mekanism 1: base'; g = 'Era do Diamante'; era = 3; icone = 'mekanism:metallurgic_infuser'; sub = 'Primeiras máquinas, cabos e geradores de energia'; m = @(
    @{ t = 'Sobre o Mekanism'; id = 'Mekanism 1: começo > O que é o Mekanism'; marco = $true; mod = 'mekanism'; depois = ''; sub = 'Comece por aqui'; d = @(
        'O &eMekanism&r é um mod de máquinas elétricas que rende mais lingotes por minério, usa gases e fluidos e chega até teletransporte e armadura de ficção científica.'
        ''
        'Tudo funciona com &benergia&r. Com o mouse sobre qualquer item, aperte &eR&r para ver a receita e &eU&r para ver onde ele é usado.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 4 }
    @{ t = 'Ósmio'; id = 'Mekanism 1: começo > Ósmio'; item = 'mekanism:ingot_osmium'; q = 8; depois = 'Sobre o Mekanism'; d = @(
        'O &eósmio&r é o principal metal do Mekanism. O &eminério de ósmio&r aparece em cavernas como pedra com pintas azuladas.'
        ''
        'Quebre o minério com picareta de ferro ou melhor e derreta o minério bruto na fornalha comum.'
        ''
        'Objetivo: 8 lingotes de ósmio.'
    ) }
    @{ t = 'Paxel de ósmio'; id = 'Mekanism 1: começo > Paxel de ósmio'; opcional = $true; item = 'mekanismtools:osmium_paxel'; depois = 'Ósmio'; sub = 'Mekanism Tools'; d = @(
        'O &epaxel&r junta picareta, machado e pá em uma só ferramenta.'
        ''
        'Também existem armaduras e ferramentas para cada metal do Mekanism. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer 1 paxel de ósmio.'
    ) }
    @{ t = 'Infusor metalúrgico'; id = 'Mekanism 1: começo > Infusor metalúrgico'; marco = $true; item = 'mekanism:metallurgic_infuser'; depois = 'Ósmio'; sub = 'Misturar materiais'; d = @(
        'O &einfusor metalúrgico&r junta um item com um material colocado ao lado, como &ecarvão&r ou &eredstone&r. É com ele que você faz o &eaço&r.'
        ''
        'Como os cabos vêm depois do aço, coloque &eredstone&r no espaço de &benergia&r da máquina ou ligue direto em uma fonte de energia.'
        ''
        'Objetivo: fazer o infusor metalúrgico.'
    ); p = 'minecraft:coal'; n = 8 }
    @{ t = 'Lingote de aço'; id = 'Mekanism 1: começo > Aço'; item = 'mekanism:ingot_steel'; q = 8; depois = 'Infusor metalúrgico'; d = @(
        'Ponha um lingote de ferro no infusor e &ecarvão&r no espaço de material para obter &eferro enriquecido&r. Passe ele com mais &ecarvão&r para virar &epó de aço&r.'
        ''
        'Leve o &epó de aço&r para a fornalha comum para fazer o &elingote de aço&r, o metal das máquinas.'
        ''
        'Objetivo: 8 lingotes de aço.'
    ) }
    @{ t = 'Cabo universal'; id = 'Mekanism 1: começo > Cabo universal'; marco = $true; item = 'mekanism:basic_universal_cable'; q = 8; depois = 'Lingote de aço'; sub = 'Energia nos fios'; d = @(
        'Toda máquina do Mekanism precisa de &benergia&r. O &ecabo universal&r leva essa energia de onde ela é produzida até onde ela é gasta.'
        ''
        'Sem energia, a barra vermelha ao lado da máquina fica vazia e nada acontece.'
        ''
        'Objetivo: 8 cabos universais.'
    ); p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Gerador de calor'; id = 'Mekanism 4: geradores > Gerador de calor'; marco = $true; item = 'mekanismgenerators:heat_generator'; depois = 'Cabo universal'; sub = 'Primeira energia'; d = @(
        'Os geradores do Mekanism fornecem &benergia&r para as máquinas em cada etapa do jogo, do carvão no começo até a turbina e os reatores.'
        ''
        'O &egerador de calor&r é a primeira fonte de &benergia&r. Ele queima combustível sólido, como carvão, e também funciona com &elava&r. Ligue com um &ecabo universal&r.'
        ''
        'Objetivo: fazer o gerador de calor.'
    ) }
    @{ t = 'Gerador solar'; id = 'Mekanism 4: geradores > Gerador solar'; item = 'mekanismgenerators:solar_generator'; depois = 'Gerador de calor'; d = @(
        'O &egerador solar&r produz &benergia&r durante o dia sem gastar combustível, mas precisa de céu aberto logo acima dele.'
        ''
        'Depois, se quiser mais potência, o &egerador solar avançado&r ocupa mais espaço e gera bem mais &benergia&r.'
        ''
        'Objetivo: fazer o gerador solar.'
    ) }
    @{ t = 'Gerador eólico'; id = 'Mekanism 4: geradores > Gerador eólico'; item = 'mekanismgenerators:wind_generator'; depois = 'Gerador de calor'; d = @(
        'O &egerador eólico&r gira com o vento para gerar &benergia&r sem precisar de combustível.'
        ''
        'Quanto mais alto você colocar o gerador, mais &benergia&r ele produz. Ele também precisa de espaço livre em volta.'
        ''
        'Objetivo: fazer o gerador eólico.'
    ) }
    @{ t = 'Gerador a biocombustível'; id = 'Mekanism 4: geradores > Gerador a biocombustível'; opcional = $true; item = 'mekanismgenerators:bio_generator'; depois = 'Gerador de calor'; d = @(
        'O &egerador a biocombustível&r gera &benergia&r queimando &ebiocombustível&r, um material que sai de plantas.'
        ''
        'Aperte &eR&r no gerador e no &ebiocombustível&r para ver como fazer cada um no JEI.'
        ''
        'Objetivo: fazer o gerador a biocombustível.'
    ) }
    @{ t = 'Revestimento de aço'; id = 'Mekanism 1: começo > Revestimento de aço'; marco = $true; item = 'mekanism:steel_casing'; depois = 'Lingote de aço'; sub = 'Base das máquinas'; d = @(
        '{image:mekanism:textures/block/steel_casing.png width:32 height:32 align:center}'
        ''
        'O &erevestimento de aço&r é a peça central e a base de quase todas as máquinas do Mekanism.'
        ''
        'Aperte &eR&r nele para conferir os ingredientes da receita antes de montar suas próximas máquinas.'
        ''
        'Objetivo: fazer o revestimento de aço.'
    ); p = 'mekanism:ingot_steel'; n = 8 }
    @{ t = 'Cubo de energia'; id = 'Mekanism 1: começo > Cubo de energia'; item = 'mekanism:basic_energy_cube'; depois = 'Revestimento de aço'; d = @(
        'O &ecubo de energia&r funciona como uma bateria grande que guarda &benergia&r para sua base. Máquinas e cabos puxam dele quando falta.'
        ''
        'Mais para a frente ele também pode subir de nível usando instaladores.'
        ''
        'Objetivo: fazer um cubo de energia.'
    ) }
    @{ t = 'Configurador'; id = 'Mekanism 1: começo > Configurador'; item = 'mekanism:configurator'; depois = 'Revestimento de aço'; d = @(
        'O &econfigurador&r escolhe, lado por lado, o que entra e o que sai de cada máquina.'
        ''
        'Clique direito mostra o lado atual, &eShift&r + clique direito muda o lado e &eShift&r + scroll troca o modo da ferramenta.'
        ''
        'Objetivo: fazer um configurador.'
    ) }
    @{ t = 'Circuito básico'; id = 'Mekanism 1: começo > Circuito básico'; item = 'mekanism:basic_control_circuit'; q = 4; depois = 'Revestimento de aço'; d = @(
        'O &ecircuito de controle básico&r entra em muitas receitas do Mekanism, desde máquinas até melhorias.'
        ''
        'Ele é feito no &einfusor metalúrgico&r. Aperte &eR&r no item para ver a receita completa.'
        ''
        'Objetivo: 4 circuitos básicos.'
    ) }
    @{ t = 'Fornalha elétrica'; id = 'Mekanism 1: começo > Fornalha elétrica'; item = 'mekanism:energized_smelter'; depois = 'Circuito básico'; d = @(
        'A &efornalha energizada&r cozinha itens sem usar carvão, apenas com &benergia&r, e trabalha mais rápido que a fornalha comum.'
        ''
        'Ligue um cabo nela, coloque o item em cima e veja o resultado sair.'
        ''
        'Objetivo: fazer a fornalha energizada.'
    ) }
    @{ t = 'Triturador'; id = 'Mekanism 1: começo > Triturador'; opcional = $true; item = 'mekanism:crusher'; depois = 'Fornalha elétrica'; d = @(
        'O &etriturador&r mói lingotes e minérios em pó, além de quebrar pedra em cascalho.'
        ''
        'Os próximos capítulos usam bastante essa máquina, então vale deixá-la pronta com &benergia&r ligada.'
        ''
        'Objetivo: fazer o triturador.'
    ) }
    @{ t = 'Melhorias'; id = 'Mekanism 1: começo > Melhorias'; opcional = $true; item = 'mekanism:upgrade_speed'; depois = 'Triturador'; d = @(
        'As &emelhorias&r de velocidade e de &benergia&r vão na aba de melhorias da máquina e deixam ela mais rápida.'
        ''
        'Para fazer a de velocidade, moa ósmio no &etriturador&r para conseguir &epó de ósmio&r e aperte &eR&r no item.'
        ''
        'Objetivo: fazer uma melhoria de velocidade.'
    ) }
    @{ t = 'Fábrica de fundição'; id = 'Mekanism 1: começo > Fábrica'; opcional = $true; item = 'mekanism:basic_smelting_factory'; depois = 'Melhorias'; sub = 'Várias de uma vez'; d = @(
        'O &einstalador de nível básico&r sobe uma máquina comum para o nível de &efábrica&r quando você clica com ele na máquina.'
        ''
        'A &efábrica de fundição&r processa vários itens ao mesmo tempo e fica ainda melhor com melhorias de velocidade.'
        ''
        'Objetivo: fazer a fábrica de fundição básica.'
    ); p = 'mekanism:basic_control_circuit'; n = 2 }
) }
