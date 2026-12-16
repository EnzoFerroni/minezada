@{ t = 'Guardar energia'; id = 'Casa de força'; g = 'Farms'; era = 4; icone = 'mekanism:advanced_energy_cube'; sub = 'Do alternador do Create aos geradores do Mekanism, guardar e distribuir'; m = @(
    @{ t = 'O projeto'; id = 'Casa de força > O projeto'; marco = $true; sub = 'Leia antes'; mod = @('createaddition', 'mekanism'); d = @(
        'Aqui você monta uma casa de força para a base inteira: gerar, guardar e distribuir &benergia&r em um só lugar.'
        ''
        'Geração em &bFE/t&r: alternador &e360&r, solar avançado &e120&r, eólico no alto &e192&r e etileno &e11.280&r contínuos por linha.'
        ''
        'Separe uma sala de uns 15 por 15 blocos perto de &bágua&r. Todos os mods usam &bFE&r, então o Create alimenta o Mekanism direto. Clique em &aConcluir&r.'
    ); p = 'minecraft:copper_ingot'; n = 16 }
    @{ t = 'Lista de material'; id = 'Casa de força > Lista de material'; depois = 'O projeto'; mod = @('createaddition', 'mekanism'); d = @(
        'Etapa 1: 1 alternador (&aCreate 5: energia&r), giro de &e16.384 SU&r a &e256 RPM&r (&aCreate 4: vapor&r), conectores e carretéis (&aCreate 5: energia&r) e cabos (&aMekanism 1: base&r).'
        ''
        'Etapas 2 e 3: cubo avançado, bomba e separador (&aMekanism 2: 5x&r), triturador, câmara de reação e gerador a gás (&aMekanism 4: fusão&r).'
        ''
        'A bateria gigante da base, a &ematriz de indução&r, fica em &aMultiblocos&r. Aperte &eR&r nos itens e clique em &aConcluir&r.'
    ) }
    @{ t = 'Ponte do Create'; id = 'Casa de força > Ponte do Create'; depois = 'Lista de material'; marco = $true; sub = 'Etapa 1: alternador'; d = @(
        'Ligue o &ealternador&r (&aCreate 5: energia&r) em um motor a vapor (&aCreate 4: vapor&r) a &e256 RPM&r. Com &e16.384 SU&r, ele gera &e360 FE/t&r.'
        ''
        'Use o &ecarretel de cobre&r entre conectores pequenos (até &e1.000 FE/t&r e &e16 blocos&r) ou encoste o &ecabo universal&r direto no alternador.'
        ''
        'Objetivo: 4 carretéis de cobre.'
    ); item = 'createaddition:copper_spool'; q = 4; p = 'mekanism:basic_universal_cable'; n = 8 }
    @{ t = 'Conector grande'; id = 'Casa de força > Conector grande'; depois = 'Ponte do Create'; opcional = $true; d = @(
        'Ligou vários alternadores ou montou o &eacumulador&r (&aCreate 5: energia&r)? O conector pequeno trava em &e1.000 FE/t&r.'
        ''
        'O &econector grande&r leva até &e5.000 FE/t&r por até &e32 blocos&r usando carretel de ouro ou de eletro.'
        ''
        'Objetivo: 4 conectores grandes.'
    ); item = 'createaddition:large_connector'; q = 4 }
    @{ t = 'Chave de redstone'; id = 'Casa de força > Chave de redstone'; depois = 'Ponte do Create'; opcional = $true; d = @(
        'O &erelé de redstone&r fica no meio do fio e só libera a &benergia&r quando recebe sinal de redstone.'
        ''
        'Com uma alavanca na parede da casa de força, você desliga uma sala inteira sem quebrar fios.'
        ''
        'Objetivo: fazer o relé de redstone.'
    ); item = 'createaddition:redstone_relay' }
    @{ t = 'Medir a rede'; id = 'Casa de força > Medir a rede'; depois = 'Ponte do Create'; d = @(
        'Clique com o &eleitor de rede&r em qualquer &ecabo universal&r para ver a taxa de transferência, a reserva e o quanto falta.'
        ''
        'Meta da etapa 1: ligar o alternador nos cabos e confirmar &e360 FE/t&r entrando a 256 RPM.'
        ''
        'Objetivo: fazer o leitor de rede.'
    ); item = 'mekanism:network_reader'; p = 'mekanism:energy_tablet'; n = 1 }
    @{ t = 'Bateria de entrada'; id = 'Casa de força > Bateria de entrada'; depois = 'Medir a rede'; marco = $true; sub = 'Etapa 2: guardar'; d = @(
        'Ponha o &ecubo de energia avançado&r entre os geradores e a base: ele guarda &e6,4 MFE&r e entrega até &e6.400 FE/t&r (4x o básico de &aMekanism 1: base&r).'
        ''
        'Na aba de lados, deixe a entrada virada para os geradores e a saída virada para os cabos da base.'
        ''
        'Objetivo: fazer o cubo de energia avançado.'
    ); item = 'mekanism:advanced_energy_cube'; p = 'mekanism:advanced_universal_cable'; n = 8 }
    @{ t = 'Energia no telhado'; id = 'Casa de força > Energia no telhado'; depois = 'Bateria de entrada'; opcional = $true; d = @(
        'No teto da casa de força, cada &egerador solar avançado&r gera &e120 FE/t&r de dia (6x o solar de &aMekanism 1: base&r), sem combustível.'
        ''
        'Para gerar à noite também, suba uma torre com &egeradores eólicos&r: no topo do mundo chegam a &e192 FE/t&r cada.'
        ''
        'Objetivo: 2 geradores solares avançados.'
    ); item = 'mekanismgenerators:advanced_solar_generator'; q = 2 }
    @{ t = 'Biocombustível'; id = 'Casa de força > Biocombustível'; depois = 'Bateria de entrada'; marco = $true; sub = 'Etapa 3: usina a gás'; d = @(
        'O salto da casa de força é queimar &betileno&r no &egerador a gás&r (&aMekanism 4: fusão&r). A linha começa no &ebiocombustível&r.'
        ''
        'Passe plantas, legumes ou sementes no &etriturador&r (&aMekanism 1: base&r). Um canteiro perto da sala abastece a usina sem parar.'
        ''
        'Objetivo: 16 biocombustíveis.'
    ); item = 'mekanism:bio_fuel'; q = 16; p = 'mekanism:basic_mechanical_pipe'; n = 8 }
    @{ t = 'Fábrica de etileno'; id = 'Casa de força > Fábrica de etileno'; depois = 'Biocombustível'; d = @(
        'Monte em fila: &ebomba elétrica&r com &bágua&r (&aMekanism 2: 5x&r) alimentando o &eseparador eletrolítico&r e a &ecâmara de reação pressurizada&r. No separador, deixe o &boxigênio&r em &eDespejar Excesso&r.'
        ''
        'Com &e10 mB&r de água, &e100 mB&r de &bhidrogênio&r e &e2 biocombustíveis&r, a cada 5 segundos saem &e100 mB&r de &betileno&r e &e1 substrato&r.'
        ''
        'Objetivo: fazer a câmara de reação pressurizada.'
    ); item = 'mekanism:pressurized_reaction_chamber'; p = 'mekanism:basic_pressurized_tube'; n = 8 }
    @{ t = 'Teste da usina'; id = 'Casa de força > Teste da usina'; depois = 'Fábrica de etileno'; d = @(
        'Ligue o tubo de &betileno&r direto no &egerador a gás&r (&aMekanism 4: fusão&r) e ejete o &esubstrato&r para um baú, senão a câmara trava.'
        ''
        'Meta medida: &e1 mB/t&r de etileno gera &e11.280 FE/t&r contínuos (pico de &e72.192 FE/t&r cheio). Os substratos provam a linha rodando.'
        ''
        'Objetivo: 8 substratos.'
    ); item = 'mekanism:substrate'; q = 8; p = 'mekanism:upgrade_energy'; n = 2 }
    @{ t = 'Cabo principal'; id = 'Casa de força > Cabo principal'; depois = 'Teste da usina'; marco = $true; sacola = 'epica'; sub = 'O fim do projeto'; d = @(
        'O cabo básico passa &e3.200 FE/t&r por bloco e gargala o gerador a gás. Troque o tronco pelo &ecabo universal avançado&r (&e51.200 FE/t&r por bloco).'
        ''
        'Quanto mais cabos ligados juntos, maior o fluxo da rede. Confira a passagem com o &eleitor de rede&r.'
        ''
        'Objetivo: 16 cabos universais avançados.'
    ); item = 'mekanism:advanced_universal_cable'; q = 16; p = 'mekanism:alloy_infused'; n = 4 }
    @{ t = 'Carregador no chão'; id = 'Casa de força > Carregador no chão'; depois = 'Cabo principal'; opcional = $true; d = @(
        'Ligue o &ecarregador&r em um cabo no chão da entrada da casa de força. Pise em cima para carregar ferramentas elétricas e armadura.'
        ''
        'Ele carrega qualquer item que use &bFE&r, inclusive de outros mods.'
        ''
        'Objetivo: fazer o carregador.'
    ); item = 'mekanism:chargepad' }
    @{ t = 'Energia sem fio'; id = 'Casa de força > Energia sem fio'; depois = 'Cabo principal'; opcional = $true; d = @(
        'Para mandar &benergia&r longe ou para outra dimensão sem esticar cabos, ponha um &eentreleportador quântico&r na usina e outro no destino.'
        ''
        'Use a mesma &efrequência&r nos dois (buffer de &e102,4 MFE&r). Ele também transfere itens, fluidos e gases.'
        ''
        'Objetivo: fazer o entreleportador quântico.'
    ); item = 'mekanism:quantum_entangloporter' }
    @{ t = '> Bateria gigante'; link = 'Multiblocos > Matriz de indução'; depois = 'Cabo principal' }
) }
