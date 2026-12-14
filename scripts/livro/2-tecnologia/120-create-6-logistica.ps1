@{ t = 'Create 6: logística'; g = 'Tecnologia'; icone = 'create:packager'; sub = 'Pacotes, estoque e entregas'; m = @(
    @{ t = 'Logística'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Aqui o Create vira uma central de entregas: itens viajam em &epacotes&r, o estoque fica à vista e o jogo pede o que falta, sozinho.'
        ''
        'Você precisa de uma boa rede de baús, esteiras e braços (capítulo &aCreate 3&r).'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Ligação de redstone'; depois = 'Logística'; marco = $true; sub = 'Sinal sem fio'; d = @(
        'A &eligação de redstone&r manda sinal sem fio. Ponha dois itens nas casas dela: só ligações com os mesmos itens conversam.'
        ''
        'Objetivo: 2 ligações de redstone.'
    ); item = 'create:redstone_link'; q = 2 }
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
    ); item = 'create:packager' }
    @{ t = 'Reempacotador'; depois = 'Empacotador'; opcional = $true; d = @(
        'O &ereempacotador&r junta pacotes que chegam aos pedaços em um só, antes de entregar.'
        ''
        'Objetivo: fazer um reempacotador.'
    ); item = 'create:repackager' }
    @{ t = 'Sapo-porto'; depois = 'Empacotador'; d = @(
        'O &esapo-porto&r pega e entrega pacotes pelas &ecorrentes transportadoras&r, mesmo longe.'
        ''
        'Objetivo: fazer um sapo-porto.'
    ); item = 'create:package_frogport' }
    @{ t = 'Corrente transportadora'; depois = 'Sapo-porto'; d = @(
        'Ligue duas engrenagens com a corrente: pacotes viajam pendurados nela. Dá para ligar vários pontos em rede.'
        ''
        'Objetivo: 2 correntes transportadoras.'
    ); item = 'create:chain_conveyor'; q = 2 }
    @{ t = 'Link de estoque'; depois = 'Empacotador'; d = @(
        'O &elink de estoque&r junta os baús e máquinas ao redor em uma rede de estoque. Ponha um em cada baú que você quer enxergar.'
        ''
        'Objetivo: 2 links de estoque.'
    ); item = 'create:stock_link'; q = 2 }
    @{ t = 'Painel de estoque'; depois = 'Link de estoque'; marco = $true; sub = 'Todo o armazém na tela'; d = @(
        '{image:create:textures/block/stock_ticker.png width:32 height:32 align:center}'
        'O &epainel de estoque&r (botão direito) mostra tudo da rede e &apede itens&r: eles chegam empacotados até você.'
        ''
        'Objetivo: fazer um painel de estoque.'
    ); item = 'create:stock_ticker' }
    @{ t = 'Medidor de fábrica'; depois = 'Painel de estoque'; opcional = $true; d = @(
        'O &emedidor de fábrica&r pede ingredientes sozinho quando falta algo e manda produzir. Uma fábrica que se gerencia.'
        ''
        'Objetivo: fazer um medidor de fábrica.'
    ); item = 'create:factory_gauge' }
) }
