@{ t = 'Mekanism 4: geradores'; g = 'Tecnologia'; icone = 'mekanismgenerators:wind_generator'; sub = 'Energia do calor à turbina'; m = @(
    @{ t = 'Geradores do Mekanism'; marco = $true; sub = 'Comece por aqui'; mod = 'mekanism'; d = @(
        'O &eMekanism Generators&r traz geradores de &benergia&r para as máquinas do Mekanism. Cada um serve para um momento do jogo: do carvão no começo até a turbina e os reatores no fim.'
        ''
        'Neste capítulo você vê os geradores e a turbina. Os reatores têm capítulo próprio, o &aMekanism 5: reatores&r.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'minecraft:copper_ingot'; n = 4 }
    @{ t = 'Gerador de calor'; depois = 'Geradores do Mekanism'; sub = 'Primeira energia'; d = @(
        'O &egerador de calor&r queima combustível sólido, como carvão, e também funciona com &elava&r. É a primeira fonte de &benergia&r do Mekanism.'
        ''
        'Ligue com um cabo universal na máquina.'
        ''
        'Objetivo: fazer o gerador de calor.'
    ); item = 'mekanismgenerators:heat_generator' }
    @{ t = 'Gerador solar'; depois = 'Gerador de calor'; d = @(
        'O &egerador solar&r faz &benergia&r de dia, sem gastar nada. Precisa de céu aberto em cima.'
        ''
        'Objetivo: fazer o gerador solar.'
    ); item = 'mekanismgenerators:solar_generator' }
    @{ t = 'Solar avançado'; depois = 'Gerador solar'; opcional = $true; d = @(
        'O &egerador solar avançado&r ocupa mais espaço e faz bem mais &benergia&r.'
        ''
        'Objetivo: fazer o gerador solar avançado.'
    ); item = 'mekanismgenerators:advanced_solar_generator' }
    @{ t = 'Gerador eólico'; depois = 'Gerador de calor'; d = @(
        'O &egerador eólico&r gira com o vento: quanto mais alto, mais &benergia&r. Precisa de espaço livre em volta.'
        ''
        'Objetivo: fazer o gerador eólico.'
    ); item = 'mekanismgenerators:wind_generator' }
    @{ t = 'Gerador a biocombustível'; depois = 'Gerador de calor'; opcional = $true; d = @(
        'O &egerador a biocombustível&r queima &ebiocombustível&r, que sai de plantas.'
        ''
        'Objetivo: fazer o gerador a biocombustível.'
    ); item = 'mekanismgenerators:bio_generator' }
    @{ t = 'Gerador a gás'; depois = 'Gerador de calor'; marco = $true; sub = 'Hidrogênio ou etileno'; d = @(
        'O &egerador a gás&r queima &bhidrogênio&r (do separador eletrolítico) ou &betileno&r, que rende muito mais.'
        ''
        'Cuidado: separar a água gasta mais &benergia&r do que o hidrogênio devolve. Para fazer &betileno&r, use a &ecâmara de reação pressurizada&r (aperte &eR&r no etileno).'
        ''
        'Objetivo: fazer o gerador a gás.'
    ); item = 'mekanismgenerators:gas_burning_generator'; p = 'mekanism:ingot_steel'; n = 4 }
    @{ t = 'Caldeira'; depois = 'Gerador a gás'; d = @(
        'A &ecaldeira&r esquenta &bágua&r e faz &bvapor&r para a turbina. Ela usa carcaça, válvula, elementos de superaquecimento e uma camada fechada de &edispersor de pressão&r (aperte &eR&r nos blocos).'
        ''
        'Para aquecer a água, ligue um &eaquecedor resistivo&r com &econdutor termodinâmico&r em uma válvula da caldeira junto com a &bágua&r.'
        ''
        'Objetivo: fazer a carcaça da caldeira.'
    ); item = 'mekanism:boiler_casing' }
    @{ t = 'Turbina industrial'; depois = 'Caldeira'; marco = $true; sub = 'Vapor vira energia'; d = @(
        '{image:mekanismgenerators:textures/block/turbine_casing.png width:32 height:32 align:center}'
        'A &eturbina industrial&r é uma estrutura grande de blocos que gira com &bvapor&r e faz muita &benergia&r.'
        ''
        'Ela se monta peça por peça: as próximas missões mostram cada uma. Aperte &eR&r no bloco para abrir a receita.'
        ''
        'Objetivo: fazer a carcaça da turbina.'
    ); item = 'mekanismgenerators:turbine_casing'; p = 'mekanism:ingot_steel'; n = 4 }
    @{ t = 'Pás da turbina'; depois = 'Turbina industrial'; d = @(
        'As &epás&r ficam penduradas no rotor e é nelas que o vapor empurra. Mais pás, mais &benergia&r.'
        ''
        'Objetivo: 4 pás da turbina.'
    ); item = 'mekanismgenerators:turbine_blade'; q = 4 }
    @{ t = 'Rotor da turbina'; depois = 'Pás da turbina'; d = @(
        'O &erotor&r é o eixo que sobe no meio da turbina e segura as pás.'
        ''
        'Objetivo: 2 rotores da turbina.'
    ); item = 'mekanismgenerators:turbine_rotor'; q = 2 }
    @{ t = 'Complexo rotacional'; depois = 'Rotor da turbina'; d = @(
        'O &ecomplexo rotacional&r prende as pás no rotor, no meio da turbina.'
        ''
        'Objetivo: fazer o complexo rotacional.'
    ); item = 'mekanismgenerators:rotational_complex' }
    @{ t = 'Bobina eletromagnética'; depois = 'Complexo rotacional'; d = @(
        'A &ebobina eletromagnética&r transforma o giro em &benergia&r. Fica ao redor do rotor.'
        ''
        'Objetivo: 4 bobinas eletromagnéticas.'
    ); item = 'mekanismgenerators:electromagnetic_coil'; q = 4 }
    @{ t = 'Válvula da turbina'; depois = 'Bobina eletromagnética'; d = @(
        'A &eválvula&r deixa o &bvapor&r entrar na turbina e a &benergia&r sair para o cabo.'
        ''
        'Objetivo: fazer a válvula da turbina.'
    ); item = 'mekanismgenerators:turbine_valve' }
    @{ t = 'Respiro da turbina'; depois = 'Válvula da turbina'; d = @(
        'O &erespiro&r solta o vapor que já foi usado. Sem ele a turbina não esvazia.'
        ''
        'Objetivo: fazer o respiro da turbina.'
    ); item = 'mekanismgenerators:turbine_vent' }
    @{ t = 'Condensador saturante'; depois = 'Respiro da turbina'; d = @(
        'O &econdensador saturante&r vira o vapor usado de novo em &bágua&r, para voltar à caldeira.'
        ''
        'Objetivo: fazer o condensador saturante.'
    ); item = 'mekanismgenerators:saturating_condenser' }
    @{ t = '> Reatores'; link = 'Mekanism 5: reatores > Energia nuclear'; depois = 'Condensador saturante' }
) }
