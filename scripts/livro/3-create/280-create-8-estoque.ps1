@{ t = 'Create 8: estoque'; g = 'Create'; era = 4; icone = 'create:packager'; sub = 'Logística com pacotes, estoque à vista e peças extras'; m = @(
    @{ t = 'Logística'; id = 'Create 6: logística > Logística'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'Aqui o Create vira uma central de entregas: itens viajam em &epacotes&r, o estoque fica à vista e o jogo pede o que falta, sozinho.'
        ''
        'Você precisa de uma boa rede de baús, esteiras e braços do capítulo &eCreate 3&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:transmitter'; n = 2 }
    @{ t = 'Ligação de redstone'; id = 'Create 6: logística > Ligação de redstone'; item = 'create:redstone_link'; q = 2; depois = 'Logística'; d = @(
        'A &eligação de redstone&r manda sinal sem fio. Ponha dois itens nas casas dela: apenas as ligações que usam os mesmos itens conversam entre si.'
        ''
        'Objetivo: 2 ligações de redstone.'
    ); p = 'create:cardboard'; n = 8 }
    @{ t = 'Painel e link'; id = 'Create 6: logística > Painel e link'; opcional = $true; item = 'create:display_link'; depois = 'Ligação de redstone'; d = @(
        'O &elink de display&r lê uma máquina, um baú ou um trem e escreve as informações no &epainel&r, em placas ou em tubos nixie.'
        ''
        'Use para mostrar o estoque do armazém ou o horário do trem.'
        ''
        'Objetivo: fazer um link de display.'
    ); p = 'create:display_board'; n = 6 }
    @{ t = 'Empacotador'; id = 'Create 6: logística > Empacotador'; marco = $true; item = 'create:packager'; depois = 'Ligação de redstone'; sub = 'Itens em caixas'; d = @(
        '{image:create:textures/block/packager_frame.png width:32 height:32 align:center}'
        ''
        'O &eempacotador&r encostado em um baú coloca os itens dentro de &epacotes de papelão&r. Um pacote com &eendereço&r viaja sozinho pelas esteiras e abre no lugar certo.'
        ''
        'Aperte &eW&r no item para ver o Ponder.'
        ''
        'Objetivo: fazer um empacotador.'
    ); p = 'create:cardboard'; n = 8 }
    @{ t = 'Reempacotador'; id = 'Create 6: logística > Reempacotador'; opcional = $true; item = 'create:repackager'; depois = 'Empacotador'; d = @(
        'Quando os pedidos chegam divididos, o &ereempacotador&r organiza e junta os pacotes que chegam aos pedaços em um pacote só antes de entregar.'
        ''
        'Objetivo: fazer um reempacotador.'
    ) }
    @{ t = 'Corrente transportadora'; id = 'Create 6: logística > Corrente transportadora'; item = 'create:chain_conveyor'; q = 2; depois = 'Empacotador'; d = @(
        'Coloque dois blocos de &ecorrente transportadora&r e clique nos dois segurando uma &ecorrente&r de ferro para ligar um ao outro.'
        ''
        'Pacotes do &esapo-porto&r viajam pendurados nela entre vários pontos da sua rede.'
        ''
        'Objetivo: 2 correntes transportadoras.'
    ) }
    @{ t = 'Sapo-porto'; id = 'Create 6: logística > Sapo-porto'; item = 'create:package_frogport'; depois = 'Corrente transportadora'; d = @(
        'O &esapo-porto&r pega e entrega pacotes pelas &ecorrentes transportadoras&r, mesmo longe.'
        ''
        'Antes de colocar o sapo-porto em um baú ou &eempacotador&r, clique com ele em uma &ecorrente transportadora&r e dê um &eendereço&r.'
        ''
        'Objetivo: fazer um sapo-porto.'
    ) }
    @{ t = 'Link de estoque'; id = 'Create 6: logística > Link de estoque'; item = 'create:stock_link'; q = 2; depois = 'Empacotador'; d = @(
        'O &elink de estoque&r só enxerga um inventário quando fica preso em um &eempacotador&r ligado ao baú.'
        ''
        'Antes de pôr o segundo link no mundo, clique com ele no primeiro para unir os dois na mesma rede.'
        ''
        'Objetivo: 2 links de estoque.'
    ) }
    @{ t = 'Painel de estoque'; id = 'Create 6: logística > Painel de estoque'; marco = $true; item = 'create:stock_ticker'; sacola = 'epica'; depois = 'Link de estoque'; sub = 'Todo o armazém na tela'; d = @(
        '{image:create:textures/block/stock_ticker.png width:32 height:32 align:center}'
        ''
        'Clique com o &epainel de estoque&r em um &elink de estoque&r antes de pôr no chão. Depois coloque um mob sentado ou um &equeimador de blaze&r na frente dele como atendente.'
        ''
        'Clique com o botão direito no atendente para pedir itens, que chegam empacotados pelas esteiras ou correntes.'
        ''
        'Objetivo: fazer um painel de estoque.'
    ); p = 'create:precision_mechanism'; n = 1 }
    @{ t = 'Medidor de fábrica'; id = 'Create 6: logística > Medidor de fábrica'; opcional = $true; item = 'create:factory_gauge'; depois = 'Painel de estoque'; d = @(
        'O &emedidor de fábrica&r pede ingredientes sozinho quando falta alguma coisa e manda produzir o que precisa, formando uma fábrica que se gerencia.'
        ''
        'Objetivo: fazer um medidor de fábrica.'
    ) }
    @{ t = 'Bateria cinética'; id = 'Create: Connected > Bateria cinética'; marco = $true; item = 'create_connected:kinetic_battery'; depois = ''; sub = 'Guardar giro'; d = @(
        'O &eCreate Connected&r traz peças que faltam no Create. A &ebateria cinética&r carrega quando recebe giro sem redstone e solta esse giro ao receber sinal de redstone.'
        ''
        'Aperte &eW&r no item para ver no Ponder e &eR&r para ver a receita.'
        ''
        'Objetivo: fazer a bateria cinética.'
    ); p = 'create:andesite_alloy'; n = 4 }
    @{ t = 'Embreagem de sobrecarga'; id = 'Create: Connected > Embreagem de sobrecarga'; item = 'create_connected:overstress_clutch'; depois = 'Bateria cinética'; d = @(
        'A &eembreagem de sobrecarga&r protege a rede porque ela desliga quando a força passa do limite.'
        ''
        'Depois de aliviar a rede, clique nela com a &echave inglesa&r ou mande um pulso de redstone para religar.'
        ''
        'Objetivo: fazer a embreagem de sobrecarga.'
    ) }
    @{ t = 'Caixa de 6 lados'; id = 'Create: Connected > Caixa de 6 lados'; opcional = $true; item = 'create_connected:six_way_gearbox'; depois = 'Bateria cinética'; d = @(
        'A &ecaixa de engrenagens de 6 lados&r é outra peça do &eCreate Connected&r e leva o giro recebido para todas as direções ao mesmo tempo.'
        ''
        'Objetivo: fazer a caixa de 6 lados.'
    ) }
    @{ t = 'Guardar muito'; id = 'Create: Connected > Guardar muito'; marco = $true; item = 'create_connected:item_silo'; depois = 'Bateria cinética'; sub = 'Silo e vaso'; d = @(
        'O &esilo&r guarda muitos itens empilhando na vertical. Já o &evaso de fluido&r guarda líquidos em grande quantidade na horizontal.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o silo de itens.'
    ); p = 'create:copper_sheet'; n = 4 }
    @{ t = 'Controle sem fio'; id = 'Create: Connected > Controle sem fio'; depois = 'Guardar muito'; d = @(
        'Para ter uma &ealavanca ligada&r sem fio, faça o &etransmissor ligado&r, aperte &eR&r nele no JEI e clique com o botão direito em uma alavanca ou botão no mundo.'
        ''
        'Coloque dois itens nos encaixes para combinar a frequência com a &eligação de redstone&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:transmitter'; n = 1 }
    @{ t = 'Montar os pontos'; depois = 'Painel de estoque'; item = 'create:package_frogport'; q = 2; d = @(
        'Prenda o &eempacotador&r (&eW&r no item) e o &elink de estoque&r (&eW&r no item) em um baú com itens.'
        ''
        'Ligue duas &ecorrentes transportadoras&r (&eW&r no item) com uma corrente de ferro e ponha 2 &esapos-porto&r (&eW&r no item): um sobre o empacotador e outro sobre um baú vazio de destino.'
        ''
        'Objetivo: 2 sapos-porto.'
    ) }
    @{ t = 'Ligar os endereços'; depois = 'Montar os pontos'; d = @(
        'Dê um nome diferente em cada &esapo-porto&r e gire uma &ecorrente transportadora&r com seu eixo.'
        ''
        'Ligue o &epainel de estoque&r (&eW&r no item) ao &elink de estoque&r com um &equeimador de blaze&r (&eW&r no item) ou criatura sentada na frente.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Testar a entrega'; depois = 'Ligar os endereços'; marco = $true; sub = 'Projeto de entregas'; d = @(
        'Peça um item pelo &epainel de estoque&r escrevendo o endereço do &esapo-porto&r de destino.'
        ''
        'Veja o pacote atravessar a corrente e pegue ele fechado no baú de destino (sem empacotador embaixo) para comprovar a entrega.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:cardboard'; n = 8 }
) }
