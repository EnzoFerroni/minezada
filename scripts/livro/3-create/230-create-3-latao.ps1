@{ t = 'Create 3: latão'; g = 'Create'; era = 4; icone = 'create:brass_ingot'; sub = 'Ligas aquecidas e automação avançada'; m = @(
    @{ t = 'Latão e precisão'; id = 'Create 3: era do latão > Latão e precisão'; depois = ''; sub = 'Comece por aqui'; d = @(
        'Nesta etapa você mistura materiais em uma &ebacia&r, aquece tudo com &equeimadores de blaze&r e produz &elatão&r. Esse metal libera os &edeployers&r, o &ebraço mecânico&r e a automação avançada.'
        ''
        'Você vai precisar de zinco, visto no capítulo &aCreate 1: giro&r, e de ir ao Nether buscar um &eblaze&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 4 }
    @{ t = 'Bacia'; id = 'Create 3: era do latão > Bacia'; item = 'create:basin'; depois = 'Latão e precisão'; d = @(
        'A &ebacia&r guarda ingredientes para o misturador e a prensa trabalharem. Ela recebe e solta itens pelos lados e por cima.'
        ''
        'Com uma &eprensa em cima da bacia&r, você compacta 9 itens em um bloco e libera receitas novas no JEI.'
        ''
        'Objetivo: fazer uma bacia.'
    ) }
    @{ t = 'Misturador'; id = 'Create 3: era do latão > Misturador'; item = 'create:mechanical_mixer'; depois = 'Bacia'; d = @(
        'O &emisturador&r fica &edois blocos acima da bacia&r, deixando um bloco de espaço livre entre os dois. Ao girar, ele mistura os ingredientes que estão dentro da bacia.'
        ''
        'Aperte &eW&r sobre o item no inventário para ver o posicionamento no Ponder.'
        ''
        'Objetivo: fazer um misturador.'
    ) }
    @{ t = 'Quartzo rosa'; id = 'Create 3: era do latão > Quartzo rosa'; item = 'create:polished_rose_quartz'; q = 4; depois = 'Bacia'; d = @(
        'O &equartzo rosa&r precisa ser polido com uma &elixa&r. Segure o quartzo na segunda mão com &eF&r ou jogue no chão, olhe para ele e segure o botão direito com a &elixa&r.'
        ''
        'Junto com chapa de ferro, ele forma o &etubo de elétrons&r, a peça eletrônica do Create. Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: 4 quartzos rosa polidos.'
    ) }
    @{ t = 'Queimador de blaze'; id = 'Create 3: era do latão > Queimador de blaze'; marco = $true; item = 'create:blaze_burner'; depois = 'Misturador'; sub = 'Calor para a bacia'; d = @(
        'Faça primeiro um &equeimador vazio&r, que ainda não tem fogo. Vá até uma fortaleza no &cNether&r e clique com ele em um &eblaze&r para prendê-lo dentro.'
        ''
        'Colocado embaixo da bacia, o queimador aquece as receitas quando é alimentado com &ecarvão&r ou &emadeira&r.'
        ''
        'Objetivo: ter um queimador de blaze.'
    ); p = 'minecraft:coal'; n = 8 }
    @{ t = 'Latão'; id = 'Create 3: era do latão > Latão'; marco = $true; item = 'create:brass_ingot'; q = 16; depois = 'Queimador de blaze'; sub = 'O metal da automação'; d = @(
        'Coloque &ecobre&r e &ezinco&r na bacia com um queimador aceso embaixo e ligue o misturador para produzir lingotes de &elatão&r. Esse metal serve de base para várias máquinas avançadas.'
        ''
        'Aperte &eR&r sobre o lingote para conferir a receita exata no JEI.'
        ''
        'Objetivo: 16 lingotes de latão.'
    ); p = 'create:brass_ingot'; n = 8 }
    @{ t = 'Revestimento de latão'; id = 'Create 3: era do latão > Revestimento de latão'; item = 'create:brass_casing'; q = 4; depois = 'Latão'; d = @(
        'O &erevestimento de latão&r funciona como a carcaça das máquinas mais avançadas do Create, usadas para filtrar, montar e controlar itens com precisão.'
        ''
        'Ele é feito do mesmo jeito que o revestimento de andesito, mas aplicando &elatão&r no processo.'
        ''
        'Objetivo: 4 revestimentos de latão.'
    ) }
    @{ t = 'Cofre'; id = 'Create 3: era do latão > Cofre'; opcional = $true; item = 'create:item_vault'; q = 4; depois = 'Revestimento de latão'; d = @(
        'O &ecofre&r armazena uma grande quantidade de itens em um único lugar. Você pode colocar vários blocos juntos para formar um cofre maior.'
        ''
        'Funis e braços mecânicos tiram e colocam itens nele automaticamente para facilitar seu estoque.'
        ''
        'Objetivo: 4 cofres.'
    ) }
    @{ t = 'Funil de latão'; id = 'Create 3: era do latão > Funil de latão'; item = 'create:brass_funnel'; q = 2; depois = 'Revestimento de latão'; d = @(
        'O &efunil de latão&r conta com um &efiltro&r para você escolher exatamente qual item pode passar e em qual quantidade.'
        ''
        'Na mesma linha existe a &ecalha inteligente&r, uma calha com filtro que também controla quantos itens descem por vez.'
        ''
        'Objetivo: 2 funis de latão.'
    ) }
    @{ t = 'Túnel de latão'; id = 'Create 3: era do latão > Túnel de latão'; opcional = $true; item = 'create:brass_tunnel'; q = 2; depois = 'Funil de latão'; d = @(
        'O &etúnel de latão&r fica em cima da esteira e serve para dividir os itens que passam por ela entre várias saídas diferentes.'
        ''
        'Ele também aceita &efiltro&r para mandar cada tipo de item para o caminho certo da sua linha.'
        ''
        'Objetivo: 2 túneis de latão.'
    ) }
    @{ t = 'Lançador'; id = 'Create 3: era do latão > Lançador'; opcional = $true; item = 'create:weighted_ejector'; depois = 'Funil de latão'; d = @(
        'O &elançador&r arremessa itens, ou até você mesmo, pelo ar na direção de um bloco escolhido como alvo.'
        ''
        'Antes de colocar o bloco no chão, segure o &elançador&r na mão e clique no destino desejado.'
        ''
        'Objetivo: fazer um lançador.'
    ) }
    @{ t = 'Deployer'; id = 'Create 3: era do latão > Deployer'; item = 'create:deployer'; depois = 'Quartzo rosa'; d = @(
        'O &edeployer&r age como uma mão mecânica: ele usa o item que segura no bloco à frente, imitando um jogador.'
        ''
        'Ele consegue colocar blocos, usar ferramentas e até atacar. Precisa de &elatão&r para ser feito e é a base da montagem automática.'
        ''
        'Objetivo: fazer um deployer.'
    ); p = 'create:golden_sheet'; n = 2 }
    @{ t = 'Mecanismo de precisão'; id = 'Create 3: era do latão > Mecanismo de precisão'; marco = $true; item = 'create:precision_mechanism'; q = 2; depois = 'Deployer'; sub = 'Montagem em sequência'; d = @(
        'Esta peça nasce de uma &emontagem em sequência&r: a esteira passa uma chapa de ouro por três deployers, repetindo o ciclo 5 vezes, sem prensa.'
        ''
        'Aperte &eR&r no item para ver as etapas no JEI. Algumas peças saem quebradas: é normal, basta reciclar.'
        ''
        'Objetivo: 2 mecanismos de precisão.'
    ); p = 'create:precision_mechanism'; n = 2 }
    @{ t = 'Braço mecânico'; id = 'Create 3: era do latão > Braço mecânico'; marco = $true; item = 'create:mechanical_arm'; sacola = 'epica'; depois = 'Mecanismo de precisão'; sub = 'Pega e entrega itens'; d = @(
        'O &ebraço mecânico&r pega e move itens entre baús, bacias, esteiras e máquinas de forma automática.'
        ''
        'Com o braço na mão, clique antes de posicioná-lo para marcar os pontos de entrada em azul e de saída em laranja.'
        ''
        'Objetivo: fazer um braço mecânico.'
    ); p = 'create:brass_ingot'; n = 4 }
    @{ t = 'Crafter mecânico'; id = 'Create 3: era do latão > Crafter mecânico'; item = 'create:mechanical_crafter'; q = 9; depois = 'Latão'; d = @(
        'Vários &ecrafters mecânicos&r colocados lado a lado conseguem montar receitas grandes sozinhos, além das grades comuns da bancada.'
        ''
        'Use a &echave inglesa&r para virar as setas e guiar os itens.'
        ''
        'Objetivo: 9 crafters mecânicos.'
    ) }
    @{ t = 'Britadores'; id = 'Create 3: era do latão > Britadores'; marco = $true; item = 'create:crushing_wheel'; q = 2; depois = 'Crafter mecânico'; sub = 'Mais minério por minério'; d = @(
        'Junte 21 &ecrafters mecânicos&r em 5x5 para fazer duas &erodas trituradoras&r (aperte &eR&r no item). Posicione uma de frente para a outra girando para dentro e jogue minério por cima.'
        ''
        'Lave o minério moído com ventilador e água para ganhar pepitas extras.'
        ''
        'Objetivo: 2 rodas trituradoras.'
    ); p = 'minecraft:raw_iron'; n = 8 }
    @{ t = 'Superaquecido'; id = 'Create 3: era do latão > Superaquecido'; opcional = $true; item = 'create:blaze_cake'; depois = 'Queimador de blaze'; d = @(
        'Com &ebolo de blaze&r, o queimador fica &csuperaquecido&r para receitas difíceis. Ele não usa creme de magma: a base é compactada na bacia e enchida com lava no bico (&aCreate 4: vapor&r).'
        ''
        'Aperte &eR&r no item para conferir a receita completa no JEI.'
        ''
        'Objetivo: ter um bolo de blaze.'
    ) }
    @{ t = 'Recursos sem minerar'; id = 'Create: addons > Recursos sem minerar'; opcional = $true; mod = @('create-ultimate-factory'); depois = ''; sub = 'Ultimate Factory'; d = @(
        'O &eUltimate Factory&r adiciona receitas às máquinas do Create: no &emisturador&r, 1 netherrack, 1 sílex e lava fazem &eRedstone&r; 2 carvões e 1 pó de blaze viram 3 &ePólvoras&r.'
        ''
        'Na &eprensa&r sobre bacia aquecida, 9 blocos de carvão e lava têm 30% de chance de virar 1 &eDiamante&r. Aperte &eU&r em uma máquina no JEI para ver outras.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:netherrack'; n = 16 }
    @{ t = 'Montar a fundição'; depois = 'Braço mecânico'; d = @(
        'Ponha o &equeimador de blaze&r (&eW&r no item) no chão, a &ebacia&r (&eW&r no item) em cima dele e o &emisturador&r (&eW&r no item) dois blocos acima da bacia.'
        ''
        'Ao lado e um bloco abaixo da bacia, coloque um &edepósito&r (&eW&r no item) ou baú para receber a saída automática.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Ligar o braço'; depois = 'Montar a fundição'; d = @(
        'Com o &ebraço mecânico&r (&eW&r no item) na mão, clique em um baú de combustível para entrada azul e no &equeimador de blaze&r para saída laranja antes de colocar o braço no chão.'
        ''
        'Ligue o giro no braço e no &emisturador&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Testar a liga'; depois = 'Ligar o braço'; marco = $true; sub = 'Projeto de latão'; item = 'create:brass_ingot'; q = 8; d = @(
        'Ponha carvão no baú de entrada para o braço alimentar o &equeimador de blaze&r e coloque cobre e zinco na &ebacia&r.'
        ''
        'Aperte &eR&r no lingote para conferir a proporção e recolha o &elatão&r na saída.'
        ''
        'Objetivo: 8 lingotes de latão.'
    ); p = 'create:brass_ingot'; n = 4 }
) }
