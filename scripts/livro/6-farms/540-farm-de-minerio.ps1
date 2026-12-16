@{ t = 'Farm de minério'; id = 'Linha de minério'; g = 'Farms'; era = 3; icone = 'mekanism:crystal_iron'; sub = 'Uma linha só, do Create ao 5x do Mekanism'; m = @(
    @{ t = 'O projeto'; id = 'Linha de minério > O projeto'; marco = $true; sub = 'Leia antes'; mod = 'mekanism'; d = @(
        'Aqui você monta &euma linha só&r e vai aumentando: cada etapa põe máquinas novas &eantes&r das antigas e nada é jogado fora.'
        ''
        'Lingotes por bloco de minério: fornalha &e1&r, Create &e1,75&r, Mekanism &e2, 3, 4 e 5&r.'
        ''
        'Separe um espaço de uns 20 por 10 blocos perto de &bágua&r. O que cada máquina faz está em &aMekanism 2: 5x&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 8 }
    @{ t = 'Bloco ou minério bruto'; id = 'Linha de minério > Bloco ou minério bruto'; depois = 'O projeto'; mod = 'mekanism'; d = @(
        'O bloco inteiro (&eToque Suave&r) rende mais que &eum&r minério bruto. Mas com &eFortuna III&r cada bloco solta em média 2,2 brutos.'
        ''
        'A conta por bloco, com Fortuna III: &e2,9&r lingotes no 2x, &e4,4&r no 3x, &e5,9&r no 4x e &e7,3&r no 5x.'
        ''
        'Com Fortuna III, quebre e processe o bruto. Sem Fortuna, guarde o bloco com Toque Suave. Clique em &aConcluir&r.'
    ) }
    @{ t = 'Rodas moedoras'; id = 'Linha de minério > Rodas moedoras'; depois = 'O projeto'; marco = $true; sub = 'Etapa Create'; d = @(
        'Ponha duas &erodas moedoras&r lado a lado, com um bloco de espaço no meio, girando &euma contra a outra&r. O minério cai por cima e sai esmagado por baixo.'
        ''
        'Cada minério de ferro vira 1 ferro esmagado e tem 75% de chance de mais um. O de ardósia abissal rende 2, e 25% de chance de mais um.'
        ''
        'Elas pedem latão, do Nether. Sem ele, siga direto para a &eEnergia da linha&r.'
        ''
        'Aperte &eW&r no item para ver a montagem. Objetivo: 2 rodas moedoras.'
    ); opcional = $true; item = 'create:crushing_wheel'; q = 2; p = 'create:belt_connector'; n = 4 }
    @{ t = 'Lavar o esmagado'; id = 'Linha de minério > Lavar o esmagado'; depois = 'Rodas moedoras'; d = @(
        'Um &eventilador revestido&r soprando através da &bágua&r lava o que passa na frente dele.'
        ''
        'Cada ferro esmagado vira &e9 pepitas&r (1 lingote) e tem 75% de chance de soltar &eredstone&r, que você vai usar nos circuitos do Mekanism.'
        ''
        'Objetivo: fazer o ventilador revestido.'
    ); opcional = $true; item = 'create:encased_fan'; p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Energia da linha'; id = 'Linha de minério > Energia da linha'; depois = 'O projeto'; d = @(
        'Daqui em diante tudo usa &benergia&r. Ponha um &ecubo de energia&r entre o gerador e a linha: ele guarda energia quando as máquinas param e segura os picos.'
        ''
        'Como gerar está em &aMekanism 1: base&r.'
        ''
        'Objetivo: fazer o cubo de energia básico.'
    ); item = 'mekanism:basic_energy_cube' }
    @{ t = 'Linha 2x'; id = 'Linha de minério > Linha 2x'; depois = 'Energia da linha'; marco = $true; sub = 'O fim da linha vem primeiro'; d = @(
        'Monte em fila: &ebaú&r, &ecâmara de enriquecimento&r, &efundição energizada&r, &ebaú&r. Essas duas máquinas são o fim da linha em todos os níveis.'
        ''
        'A câmara faz 2 pós por bloco, ou 4 pós a cada 3 brutos. A fundição faz 1 lingote por pó.'
        ''
        'Objetivo: fazer a fundição energizada.'
    ); item = 'mekanism:energized_smelter'; p = 'mekanism:basic_logistical_transporter'; n = 8 }
    @{ t = 'Lados e ejeção'; id = 'Linha de minério > Lados e ejeção'; depois = 'Linha 2x'; d = @(
        'Abra a máquina e clique na aba &eConfiguração das laterais&r. Escolha o lado da saída e ligue &eEjetar automaticamente&r: ela passa o item sozinha para a vizinha.'
        ''
        'O &econfigurador&r faz o mesmo clicando direto no bloco. Faça isso em toda máquina da linha.'
        ''
        'Objetivo: fazer o configurador.'
    ); item = 'mekanism:configurator' }
    @{ t = 'Teste do 2x'; id = 'Linha de minério > Teste do 2x'; depois = 'Lados e ejeção'; d = @(
        'Hora de medir. Ponha &e8 blocos de minério de ferro&r no baú da entrada e não toque em mais nada.'
        ''
        'Devem sair &e16 lingotes&r no baú do fim. Saiu menos? Veja qual máquina ficou com item parado: é o lado dela que está errado.'
        ''
        'Objetivo: 16 lingotes de ferro.'
    ); item = 'minecraft:iron_ingot'; q = 16; p = 'mekanism:basic_pressurized_tube'; n = 8 }
    @{ t = 'Oxigênio sem parar'; id = 'Linha de minério > Oxigênio sem parar'; depois = 'Teste do 2x'; d = @(
        'O próximo nível usa &boxigênio&r o tempo todo. Um &etanque químico&r entre o separador eletrolítico e a linha guarda uma reserva.'
        ''
        'O separador faz 2 de &bhidrogênio&r para 1 de oxigênio. Não jogue o hidrogênio fora: ponha outro tanque nele, porque o 4x vai precisar.'
        ''
        'Objetivo: 2 tanques químicos básicos.'
    ); item = 'mekanism:basic_chemical_tank'; q = 2 }
    @{ t = 'Linha 3x'; id = 'Linha de minério > Linha 3x'; depois = 'Oxigênio sem parar'; marco = $true; sub = 'Mais duas máquinas na frente'; d = @(
        'Na frente da câmara de enriquecimento, ponha a &ecâmara de purificação&r e depois o &etriturador&r.'
        ''
        'O caminho do minério: purificação, triturador, enriquecimento, fundição. O baú da entrada agora alimenta a purificação, que também recebe o tubo de &boxigênio&r.'
        ''
        'Objetivo: fazer o triturador.'
    ); item = 'mekanism:crusher'; p = 'mekanism:alloy_infused'; n = 4 }
    @{ t = 'Teste do 3x'; id = 'Linha de minério > Teste do 3x'; depois = 'Linha 3x'; d = @(
        'Ponha &e5 blocos de minério&r na entrada. Cada um vira 3 pedaços, e cada pedaço vira 1 lingote no fim: devem sair &e15 lingotes&r.'
        ''
        'Se a purificação parar no meio, faltou &boxigênio&r: olhe o tanque.'
        ''
        'Confira o baú e clique em &aConcluir&r.'
    ); mod = 'mekanism' }
    @{ t = 'Torre de salmoura'; id = 'Linha de minério > Torre de salmoura'; depois = 'Teste do 3x'; d = @(
        'O 4x precisa de &bcloro&r, que vem da &bsalmoura&r. A &eplanta de evaporação térmica&r tem base de 4 por 4 e de 3 a 18 blocos de altura.'
        ''
        'Entra &bágua&r por uma válvula e sai salmoura por outra: 10 de água fazem 1 de salmoura. Quanto mais quente, mais rápido.'
        ''
        'Objetivo: fazer o controlador de evaporação térmica.'
    ); item = 'mekanism:thermal_evaporation_controller'; p = 'mekanism:thermal_evaporation_valve'; n = 2 }
    @{ t = 'Linha 4x'; id = 'Linha de minério > Linha 4x'; depois = 'Torre de salmoura'; marco = $true; sub = 'Cloreto de hidrogênio'; d = @(
        'Um segundo &eseparador&r tira &bcloro&r da salmoura. O &einfusor químico&r junta ele com o hidrogênio que você guardou: sai &bcloreto de hidrogênio&r.'
        ''
        'Esse gás entra na &ecâmara de injeção química&r, que fica na frente da purificação e passa a receber o minério.'
        ''
        'Teste: 4 blocos de minério dão 16 lingotes. Objetivo: fazer a câmara de injeção química.'
    ); item = 'mekanism:chemical_injection_chamber'; p = 'minecraft:gunpowder'; n = 8 }
    @{ t = 'Enxofre'; id = 'Linha de minério > Enxofre'; depois = 'Linha 4x'; d = @(
        'O 5x usa &bácido sulfúrico&r, e ele começa no &epó de enxofre&r. A mesma câmara de injeção faz: &epólvora&r com &bcloreto de hidrogênio&r vira enxofre, um por um.'
        ''
        'Cada pó rende 100 mB de ácido no fim. Uma farm de creeper perto da linha resolve.'
        ''
        'Objetivo: 8 pós de enxofre.'
    ); item = 'mekanism:dust_sulfur'; q = 8 }
    @{ t = 'Ácido sulfúrico'; id = 'Linha de minério > Ácido sulfúrico'; depois = 'Enxofre'; d = @(
        'São três passos. O &eoxidador químico&r transforma o enxofre em gás. Um &einfusor&r junta esse gás com &boxigênio&r. Outro infusor junta o resultado com &bvapor de água&r.'
        ''
        'O vapor de água sai do &econdensentrador rotativo&r, com água dentro. Cada gás novo aparece no JEI: aperte &eR&r nele.'
        ''
        'Objetivo: fazer o oxidador químico.'
    ); item = 'mekanism:chemical_oxidizer' }
    @{ t = 'Linha 5x'; id = 'Linha de minério > Linha 5x'; depois = 'Ácido sulfúrico'; marco = $true; sacola = 'epica'; sub = 'O fim do projeto'; d = @(
        'Na frente de tudo entram três máquinas: &edissolução&r (minério e ácido), &elavadora&r (muita &bágua&r) e &ecristalizador&r. Os cristais entram na câmara de injeção e seguem a linha.'
        ''
        'Cada bloco gasta 5.000 mB (5 baldes) de água na lavadora e vira 5 cristais.'
        ''
        'Teste: 4 blocos dão 20 lingotes. Objetivo: fazer a lavadora química.'
    ); item = 'mekanism:chemical_washer'; p = 'mekanism:upgrade_speed'; n = 2 }
    @{ t = 'Mais velocidade'; id = 'Linha de minério > Mais velocidade'; depois = 'Teste do 2x'; opcional = $true; d = @(
        'A &emelhoria de velocidade&r entra na aba &eMelhorias&r da máquina. Cabem até 8 em cada uma.'
        ''
        'Comece pela máquina mais lenta, a que sempre tem item esperando. O gasto de &benergia&r sobe junto, então olhe o cubo de energia.'
        ''
        'Objetivo: fazer uma melhoria de velocidade.'
    ); item = 'mekanism:upgrade_speed' }
    @{ t = 'Fábrica de fundição'; id = 'Linha de minério > Fábrica de fundição'; depois = 'Teste do 2x'; opcional = $true; d = @(
        'No 5x, uma fundição só não dá conta. A &efábrica&r é a mesma máquina com vários espaços trabalhando ao mesmo tempo.'
        ''
        'Use o &einstalador de nível&r na fundição que já está na linha: ela vira fábrica sem sair do lugar.'
        ''
        'Objetivo: fazer a fábrica de fundição básica.'
    ); item = 'mekanism:basic_smelting_factory' }
    @{ t = 'Separar por filtro'; id = 'Linha de minério > Separar por filtro'; depois = 'Teste do 3x'; opcional = $true; d = @(
        'Quer jogar tudo da mina em um baú só? O &eseparador logístico&r encosta no baú e só puxa o que está no filtro, como os minérios.'
        ''
        'Pedra e terra ficam para trás e não entopem a linha.'
        ''
        'Objetivo: fazer o separador logístico.'
    ); item = 'mekanism:logistical_sorter' }
    @{ t = '> Minério sem fim'; link = 'Create 5: energia > Perfuratriz'; depois = 'Rodas moedoras' }
) }
