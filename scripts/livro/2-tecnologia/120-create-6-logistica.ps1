@{ t = 'Create 6: logística'; g = 'Tecnologia'; icone = 'create:packager'; sub = 'Pacotes, estoque e entregas'; m = @(
    @{ t = 'Logística'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Aqui o Create vira uma central de entregas: itens viajam em &epacotes&r, o estoque fica à vista e o jogo pede o que falta, sozinho.'
        ''
        'Você precisa de uma boa rede de baús, esteiras e braços (capítulo &aCreate 3&r).'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'create:transmitter'; n = 2 }
    @{ t = 'Ligação de redstone'; depois = 'Logística'; marco = $true; sub = 'Sinal sem fio'; d = @(
        'A &eligação de redstone&r manda sinal sem fio. Ponha dois itens nas casas dela: só ligações com os mesmos itens conversam.'
        ''
        'Objetivo: 2 ligações de redstone.'
    ); item = 'create:redstone_link'; q = 2; p = 'create:cardboard'; n = 8 }
    @{ t = 'Painel e link'; depois = 'Ligação de redstone'; d = @(
        'O &elink de display&r lê uma máquina, baú ou trem e escreve no &epainel&r, em placas ou em tubos nixie.'
        ''
        'Mostre o estoque do armazém ou o horário do trem.'
        ''
        'Objetivo: fazer um link de display.'
    ); item = 'create:display_link'; p = 'create:display_board'; n = 6 }
    @{ t = 'Prancheta'; depois = 'Ligação de redstone'; opcional = $true; d = @(
        'Anote listas na &eprancheta&r. Clique em uma máquina para copiar a configuração dela e em outra para colar.'
        ''
        'Objetivo: fazer uma prancheta.'
    ); item = 'create:clipboard' }
    @{ t = 'Empacotador'; depois = 'Ligação de redstone'; marco = $true; sub = 'Itens em caixas'; d = @(
        '{image:create:textures/block/packager_frame.png width:32 height:32 align:center}'
        'O &eempacotador&r encostado em um baú põe os itens em &epacotes de papelão&r. Um pacote com &eendereço&r vai sozinho pelas esteiras e é aberto no lugar certo.'
        ''
        'Aperte &eW&r no item para ver o Ponder.'
        ''
        'Objetivo: fazer um empacotador.'
    ); item = 'create:packager'; p = 'create:cardboard'; n = 8 }
    @{ t = 'Reempacotador'; depois = 'Empacotador'; opcional = $true; d = @(
        'O &ereempacotador&r junta pacotes que chegam aos pedaços em um só, antes de entregar.'
        ''
        'Objetivo: fazer um reempacotador.'
    ); item = 'create:repackager' }
    @{ t = 'Corrente transportadora'; depois = 'Empacotador'; d = @(
        'Coloque dois blocos de &ecorrente transportadora&r e clique nos dois segurando uma &ecorrente&r de ferro para ligar um ao outro.'
        ''
        'Pacotes do &esapo-porto&r viajam pendurados nela entre vários pontos da rede.'
        ''
        'Objetivo: 2 correntes transportadoras.'
    ); item = 'create:chain_conveyor'; q = 2 }
    @{ t = 'Sapo-porto'; depois = 'Corrente transportadora'; d = @(
        'O &esapo-porto&r pega e entrega pacotes pelas &ecorrentes transportadoras&r, mesmo longe.'
        ''
        'Antes de colocar o sapo-porto em um baú ou empacotador, clique com ele em uma &ecorrente transportadora&r e dê um endereço.'
        ''
        'Objetivo: fazer um sapo-porto.'
    ); item = 'create:package_frogport' }
    @{ t = 'Link de estoque'; depois = 'Empacotador'; d = @(
        'O &elink de estoque&r só enxerga um inventário quando fica preso em um &eempacotador&r ligado ao baú.'
        ''
        'Antes de pôr o segundo link no mundo, clique com ele no primeiro para unir os dois na mesma rede.'
        ''
        'Objetivo: 2 links de estoque.'
    ); item = 'create:stock_link'; q = 2 }
    @{ t = 'Painel de estoque'; sacola = 'epica'; depois = 'Link de estoque'; marco = $true; sub = 'Todo o armazém na tela'; d = @(
        '{image:create:textures/block/stock_ticker.png width:32 height:32 align:center}'
        ''
        'Clique com o &epainel de estoque&r em um &elink de estoque&r antes de pôr no chão. Depois coloque um mob sentado ou um &equeimador de blaze&r na frente dele como atendente.'
        ''
        'Clique com o botão direito no atendente para &apedir itens&r, que chegam empacotados pelas esteiras ou correntes.'
        ''
        'Objetivo: fazer um painel de estoque.'
    ); item = 'create:stock_ticker'; p = 'create:precision_mechanism'; n = 1 }
    @{ t = 'Medidor de fábrica'; depois = 'Painel de estoque'; opcional = $true; d = @(
        'O &emedidor de fábrica&r pede ingredientes sozinho quando falta algo e manda produzir. Uma fábrica que se gerencia.'
        ''
        'Objetivo: fazer um medidor de fábrica.'
    ); item = 'create:factory_gauge' }
) }
