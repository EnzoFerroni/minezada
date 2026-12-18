@{ t = 'Create 6: viagens'; g = 'Create'; era = 4; icone = 'create:track_station'; sub = 'Trens, tubos rápidos e veículos que voam com o Create'; m = @(
    @{ t = 'Linhas de trem'; id = 'Create 5: trens > Linhas de trem'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'Com o Create você faz trens de verdade, com trilhos que fazem curvas, estações com nome e vagões montados do seu jeito.'
        ''
        'É a melhor forma de ligar duas bases distantes e mandar o trem sozinho entre as estações.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:iron_sheet'; n = 4 }
    @{ t = 'Trilhos'; id = 'Create 5: trens > Trilhos'; item = 'create:track'; motivoQ = 'a receita rende muitos trilhos de uma vez'; q = 32; depois = 'Linhas de trem'; d = @(
        'Os &etrilhos do Create&r fazem curvas grandes e subidas suaves para ligar diferentes pontos do mundo.'
        ''
        'Para construir o caminho, clique em um ponto e depois no outro para a curva aparecer.'
        ''
        'Objetivo: 32 trilhos.'
    ); p = 'create:track'; n = 32 }
    @{ t = 'Revestimento de trem'; id = 'Create 5: trens > Revestimento de trem'; item = 'create:railway_casing'; q = 4; depois = 'Trilhos'; d = @(
        'O &erevestimento de trem&r é feito aplicando &echapa resistente&r em um &erevestimento de latão&r.'
        ''
        'A &echapa resistente&r vem de montagem sequenciada e não do ventilador, então aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 4 revestimentos de trem.'
    ) }
    @{ t = 'Estação'; id = 'Create 5: trens > Estação'; item = 'create:track_station'; depois = 'Revestimento de trem'; d = @(
        'A &eestação&r fica ao lado do trilho e marca onde o trem para e onde ele é montado.'
        ''
        'Clique nela para dar um nome, porque nomes diferentes deixam cada parada bem fácil de achar.'
        ''
        'Objetivo: fazer uma estação.'
    ); p = 'create:railway_casing'; n = 2 }
    @{ t = 'Controles'; id = 'Create 5: trens > Controles'; item = 'create:controls'; depois = 'Estação'; d = @(
        'Os &econtroles&r funcionam como o volante do trem e sem eles o trem não anda pelos trilhos.'
        ''
        'Depois de montar o trem, clique neles com o botão direito para dirigir usando &eW A S D&r.'
        ''
        'Objetivo: fazer os controles.'
    ) }
    @{ t = 'Montar um trem'; id = 'Create 5: trens > Montar um trem'; marco = $true; depois = 'Controles'; sub = 'Seu primeiro trem'; d = @(
        'Na &eestação&r, clique em &eMontar&r e clique nos trilhos destacados com o &erevestimento de trem&r para criar o &etruque&r, as rodas do vagão.'
        ''
        'Construa os blocos em cima, cole tudo com &esuper cola&r, ponha os &econtroles&r e clique em &eMontar&r de novo para ver o trem andar.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:sturdy_sheet'; n = 2 }
    @{ t = 'Horário'; id = 'Create 5: trens > Horário'; marco = $true; item = 'create:schedule'; sacola = 'epica'; depois = 'Montar um trem'; sub = 'Trem automático'; d = @(
        'Com um &ehorário&r na mão, clique em quem está nos &econtroles&r, que pode até ser uma criatura sentada.'
        ''
        'Assim o trem passa a andar sozinho seguindo a lista de estações que você configurou.'
        ''
        'Objetivo: fazer um horário.'
    ); p = 'create:track'; n = 16 }
    @{ t = 'Sinais'; id = 'Create 5: trens > Sinais'; item = 'create:track_signal'; q = 2; depois = 'Montar um trem'; d = @(
        'Os &esinais&r de trilho dividem a linha em partes separadas para organizar a passagem dos trens.'
        ''
        'Com eles, dois trens nunca ficam na mesma parte do trilho ao mesmo tempo, evitando batidas.'
        ''
        'Objetivo: 2 sinais de trilho.'
    ) }
    @{ t = 'Navegador'; id = 'Create: trens extras > Navegador'; item = 'createrailwaysnavigator:navigator'; depois = 'Horário'; d = @(
        'O &enavegador&r encontra a melhor rota de trem entre duas estações usando os horários da sua linha.'
        ''
        'Ele precisa de uma rede de trilhos e estações já pronta para calcular os caminhos.'
        ''
        'Objetivo: fazer o navegador.'
    ); p = 'create:brass_ingot'; n = 4 }
    @{ t = 'Painel avançado'; id = 'Create: trens extras > Painel avançado'; opcional = $true; item = 'createrailwaysnavigator:advanced_display'; depois = 'Navegador'; d = @(
        'Monte um painel de partidas melhor que o comum para mostrar informações dos trens e das estações.'
        ''
        'Ligue o painel a uma &eestação&r usando um &elink de display&r e clique nele com a &echave inglesa&r para configurar.'
        ''
        'Objetivo: fazer o painel avançado.'
    ) }
    @{ t = 'Terminal no trem'; id = 'Create: trens extras > Terminal no trem'; opcional = $true; mod = @('create-contraption-terminals'); depois = 'Navegador'; d = @(
        'O terminal do &eTom''s Storage&r também funciona dentro de trens e de outras máquinas que andam.'
        ''
        'Coloque e use um terminal dentro de um trem em movimento para testar esse recurso.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Plataforma de metrô'; id = 'Create: trens extras > Plataforma de metrô'; opcional = $true; item = 'bellsandwhistles:station_platform'; depois = 'Navegador'; d = @(
        'Aqui você encontra peças feitas para deixar seus trens e suas estações muito mais bonitos.'
        ''
        'Para começar a montar o visual da sua parada nos trilhos, faça uma &eplataforma de estação&r.'
        ''
        'Objetivo: fazer 1 plataforma de estação.'
    ); p = 'create:andesite_alloy'; n = 4 }
    @{ t = 'Limpa-trilhos'; id = 'Create: trens extras > Limpa-trilhos'; opcional = $true; item = 'bellsandwhistles:metal_pilot'; depois = 'Plataforma de metrô'; d = @(
        'O &elimpa-trilhos&r é a peça que fica na parte da frente da locomotiva para completar o visual do trem.'
        ''
        'Ele faz parte das peças pensadas para deixar seus trens e suas estações ainda mais bonitos.'
        ''
        'Objetivo: fazer 1 limpa-trilhos de metal.'
    ) }
    @{ t = 'Hypertube'; id = 'Create: viagem e motores > Hypertube'; marco = $true; item = 'create_hypertube:hypertube'; depois = ''; sub = 'Create: Hypertubes'; d = @(
        'O &ehypertube&r é um tubo de viagem que transporta jogadores em alta velocidade entre dois pontos.'
        ''
        'Coloque um tubo, clique nele com o botão direito segurando outro tubo e coloque o segundo para ligar os dois. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer 1 hypertube.'
    ); p = 'create:brass_ingot'; n = 2 }
    @{ t = 'Entrada do tubo'; id = 'Create: viagem e motores > Entrada do tubo'; item = 'create_hypertube:hypertube_entrance'; depois = 'Hypertube'; d = @(
        'A &eentrada&r é o ponto por onde você entra no tubo para começar a viagem.'
        ''
        'Ela precisa girar a pelo menos &e16 RPM&r para funcionar, e quanto mais rápido gira, mais rápida é a viagem.'
        ''
        'Objetivo: fazer 1 entrada de hypertube.'
    ) }
    @{ t = 'Acelerador'; id = 'Create: viagem e motores > Acelerador'; opcional = $true; item = 'create_hypertube:hypertube_accelerator'; depois = 'Entrada do tubo'; d = @(
        'O &eacelerador&r é colocado na linha do tubo para aumentar a velocidade de quem passa por dentro.'
        ''
        'Se precisar diminuir a velocidade, clique nele com o botão direito para trocar para o modo freio.'
        ''
        'Objetivo: fazer 1 acelerador de hypertube.'
    ) }
    @{ t = 'Dirigíveis'; id = 'Create: Aeronautics > Dirigíveis'; marco = $true; mod = @('create-aeronautics'); depois = ''; sub = 'Create Aeronautics'; d = @(
        'Com o &eAeronautics&r, as construções feitas no Create podem voar como dirigíveis, aviões, barcos e carros.'
        ''
        'Você monta o veículo com blocos comuns do mod e ele passa a andar sozinho do jeito do Create.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:white_sail'; n = 4 }
    @{ t = 'Primeiro veículo'; id = 'Create: Aeronautics > Primeiro veículo'; mod = @('create-aeronautics'); depois = 'Dirigíveis'; d = @(
        'Monte um veículo pequeno seguindo o &ePonder&r para testar como tudo funciona na prática.'
        ''
        'Depois de montar o primeiro veículo, faça o teste em campo aberto, bem longe de construções.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Montar a ferrovia'; depois = 'Horário'; d = @(
        'Estenda &etrilhos&r (&eW&r no item) ligando dois pontos da base sem curvas fechadas demais.'
        ''
        'Coloque uma &eestação&r (&eW&r no item) perto do trilho em cada ponta, com nomes diferentes e observando a seta de direção de entrada.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Ligar o trem'; depois = 'Montar a ferrovia'; d = @(
        'Em uma &eestação&r, entre no modo de montagem, aplique &erevestimento de trem&r no trilho, cole os blocos com &esuper cola&r (&eW&r no item) e coloque os &econtroles&r (&eW&r no item).'
        ''
        'Ponha uma criatura sentada ou queimador de blaze na frente dos controles e confirme a montagem.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Testar a linha'; depois = 'Ligar o trem'; marco = $true; sub = 'Projeto ferroviário'; item = 'create:track_station'; q = 2; d = @(
        'Configure o &ehorário&r (&eW&r no item) com as duas estações e entregue ao maquinista nos &econtroles&r.'
        ''
        'Acompanhe o trem viajando sozinho entre os dois pontos para confirmar as &e2 estações&r ativas na linha.'
        ''
        'Objetivo: 2 estações de trem.'
    ); p = 'create:track'; n = 16 }
) }
