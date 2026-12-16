@{ t = 'Multiblocos'; g = 'Mekanism'; era = 4; icone = 'mekanism:dynamic_valve'; sub = 'Monte a usina inteira do Mekanism, do tanque ao reator'; m = @(
    @{ t = 'O projeto'; marco = $true; sub = 'Leia antes'; mod = 'mekanism'; d = @(
        'Aqui você monta a usina inteira em cinco estruturas ligadas: &etanque&r, &ecaldeira&r, &eturbina&r, &ematriz&r e &ereator&r.'
        ''
        'Regra de todo multibloco: as &earestas&r usam sempre carcaça; o meio das faces aceita válvulas, portas ou vidro. Quando fecha certo, solta partículas vermelhas.'
        ''
        'Segure &eW&r em qualquer peça para ver o Ponder e &eR&r para ver a receita. Separe um terreno plano de 20 por 20 blocos.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'mekanism:ingot_steel'; n = 16 }
    @{ t = 'Vidro estrutural'; depois = 'O projeto'; opcional = $true; d = @(
        'O &evidro estrutural&r substitui a carcaça no &emeio das faces&r do tanque, da caldeira, da turbina e da matriz, mas &cnunca nas arestas&r.'
        ''
        'Ele deixa você conferir a &bágua&r, o rotor girando e as células por dentro. No reator, use vidro próprio depois.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 16 vidros estruturais.'
    ); item = 'mekanism:structural_glass'; q = 16 }
    @{ t = 'Tanque dinâmico'; depois = 'O projeto'; marco = $true; sub = 'Reserva de água'; d = @(
        '{image:mekanism:textures/block/dynamic_tank.png width:32 height:32 align:center}'
        ''
        'O &etanque dinâmico&r é um cubo oco de &e3x3x3 até 18x18x18&r. Cada bloco guarda &b350 baldes&r: um 3x3x3 guarda &b9.450 baldes&r de água.'
        ''
        'Lista do 3x3x3: &e20 tanques&r nas arestas, &e2 válvulas&r e &e4 vidros&r nas faces. Ligue uma bomba elétrica (ver &aMekanism 2: 5x&r) e confira os 9.450 baldes na tela.'
        ''
        'Objetivo: 2 válvulas dinâmicas.'
    ); item = 'mekanism:dynamic_valve'; q = 2; p = 'mekanism:dynamic_tank'; n = 8 }
    @{ t = 'Caldeira termoelétrica'; depois = 'Tanque dinâmico'; marco = $true; sub = 'Vapor sem radiação'; d = @(
        '{image:mekanism:textures/block/boiler_casing.png width:32 height:32 align:center}'
        ''
        'A &ecaldeira&r ferve &bágua&r em &bvapor&r sem risco nuclear. Mede de &e3x4x3 até 18x18x18&r. Para 3x4x3: &e24 carcaças&r nas arestas (ver &aMekanism 4: fusão&r), &e2 válvulas&r e &e8 vidros&r.'
        ''
        'Com o &econfigurador&r (ver &aMekanism 1: base&r), dê &eShift&r + clique direito: uma válvula em &eEntrada&r e outra em &eSaída de vapor&r.'
        ''
        'Objetivo: 2 válvulas da caldeira.'
    ); item = 'mekanism:boiler_valve'; q = 2; p = 'mekanism:boiler_casing'; n = 8 }
    @{ t = 'Núcleo da caldeira'; depois = 'Caldeira termoelétrica'; d = @(
        'Monte o interior da 3x4x3 de baixo para cima: ponha o &eelemento de superaquecimento&r no fundo interno e feche a camada acima com &edispersor de pressão&r.'
        ''
        'Se usar vários elementos, eles precisam se tocar. Feche o teto, ligue a &bágua&r do tanque na entrada e veja as partículas vermelhas.'
        ''
        'Objetivo: fazer 1 elemento de superaquecimento.'
    ); item = 'mekanism:superheating_element'; p = 'mekanism:pressure_disperser'; n = 1 }
    @{ t = 'Calor elétrico'; depois = 'Núcleo da caldeira'; opcional = $true; d = @(
        'Para testar a caldeira antes do reator, ligue um &eaquecedor resistivo&r com &econdutor termodinâmico&r em uma terceira válvula, no lugar de um vidro.'
        ''
        'Ajuste o consumo de &benergia&r na tela do aquecedor até a caldeira ferver e encher a barra de &bvapor&r.'
        ''
        'Objetivo: fazer o aquecedor resistivo.'
    ); item = 'mekanism:resistive_heater'; p = 'mekanism:basic_thermodynamic_conductor'; n = 8 }
    @{ t = 'Turbina industrial'; depois = 'Núcleo da caldeira'; marco = $true; sub = 'Base ímpar, 5x5x5'; d = @(
        '{image:mekanismgenerators:textures/block/turbine_casing.png width:32 height:32 align:center}'
        ''
        'A &eturbina&r usa base quadrada &eímpar&r, de &e5x5x5 até 17x18x17&r. Para 5x5x5: &e44 carcaças&r nas arestas, &e44 carcaças ou vidros&r nas faces, &e2 válvulas&r, &e8 ventiladores&r, &e1 rotor&r, &e2 pás&r, &e1 complexo&r, &e8 dispersores&r e &e1 bobina&r.'
        ''
        'Ponha o &erotor&r no centro do chão interno e dê clique direito com &e2 pás&r (ver &aMekanism 4: fusão&r). Cada rotor leva até 2 pás.'
        ''
        'Objetivo: fazer 1 rotor de turbina.'
    ); item = 'mekanismgenerators:turbine_rotor'; p = 'mekanism:pressure_disperser'; n = 8 }
    @{ t = 'Complexo rotacional'; depois = 'Turbina industrial'; d = @(
        'Na camada acima do rotor, ponha o &ecomplexo rotacional&r no centro e cerque ele com &e8 dispersores de pressão&r, fechando a camada inteira.'
        ''
        'Em cima do complexo, coloque &e1 bobina eletromagnética&r (cada bobina cobre até &e4 pás&r). Condensadores saturantes ao lado devolvem até &b64.000 mB/t&r de água cada.'
        ''
        'Objetivo: fazer o complexo rotacional.'
    ); item = 'mekanismgenerators:rotational_complex'; p = 'mekanismgenerators:turbine_valve'; n = 2 }
    @{ t = 'Ventiladores da turbina'; depois = 'Complexo rotacional'; d = @(
        'Feche a turbina 5x5x5 com as &e2 válvulas&r nas paredes (entra &bvapor&r em uma, sai &benergia&r na outra) e &eventiladores&r da camada do complexo para cima.'
        ''
        'Cada ventilador libera &b32.000 mB/t&r de vapor. Meta medida: abra a tela da turbina com vapor entrando e veja a produção de &benergia&r subir.'
        ''
        'Objetivo: 8 ventiladores de turbina.'
    ); item = 'mekanismgenerators:turbine_vent'; q = 8 }
    @{ t = 'Matriz de indução'; depois = 'Ventiladores da turbina'; marco = $true; sub = 'Bateria da usina'; d = @(
        '{image:mekanism:textures/block/induction_casing.png width:32 height:32 align:center}'
        ''
        'A &ematriz de indução&r vai de &e3x3x3 até 18x18x18&r, mas use &e3x4x3&r para caber 1 célula e 1 provedor dentro.'
        ''
        'Lista do 3x4x3: &e24 carcaças&r nas arestas, &e2 portas&r, &e8 vidros&r e &e1 célula&r (ver &aMekanism 3: elite&r). Com o &econfigurador&r, deixe uma porta em &eEntrada&r e outra em &eSaída&r.'
        ''
        'Objetivo: 2 portas de indução.'
    ); item = 'mekanism:induction_port'; q = 2; p = 'mekanism:induction_casing'; n = 8 }
    @{ t = 'Provedor de indução'; depois = 'Matriz de indução'; d = @(
        'Sem o &eprovedor de indução&r, a matriz não recebe nem entrega &benergia&r. Ponha ele junto da célula dentro da 3x4x3 e feche a estrutura.'
        ''
        'Ligue a saída da turbina na porta de &eEntrada&r. Meta medida: confira na tela os &b3,2 GFE&r de capacidade e &b102,4 kFE/t&r de transferência.'
        ''
        'Objetivo: fazer 1 provedor de indução básico.'
    ); item = 'mekanism:basic_induction_provider' }
    @{ t = 'Reator de fissão'; depois = 'Provedor de indução'; marco = $true; sub = 'Perigo de explosão'; d = @(
        '{image:mekanismgenerators:textures/block/fission_reactor_casing.png width:32 height:32 align:center}'
        ''
        'O &ereator de fissão&r substitui a caldeira para gerar muito &bvapor&r. Mede de &e3x4x3 até 18x18x18&r: use &e24 carcaças&r, &e4 portas&r, &e2 adaptadores lógicos&r e &e4 vidros&r.'
        ''
        '&cPerigo: acima de 1.200 K ele toma dano e a 100% explode com radiação.&r Configure 2 portas como &eEntrada&r, 1 como &eSaída de refrigerante&r e 1 como &eSaída de resíduo&r.'
        ''
        'Objetivo: 4 portas do reator de fissão.'
    ); item = 'mekanismgenerators:fission_reactor_port'; q = 4; p = 'mekanismgenerators:fission_reactor_casing'; n = 8 }
    @{ t = 'Vidro do reator'; depois = 'Reator de fissão'; opcional = $true; d = @(
        'O reator não aceita vidro comum e usa &evidro do reator&r no meio das paredes, nunca nas arestas.'
        ''
        'Ele mantém a blindagem e deixa você enxergar as colunas de combustível por dentro. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 8 vidros do reator.'
    ); item = 'mekanismgenerators:reactor_glass'; q = 8 }
    @{ t = 'Hastes de controle'; depois = 'Reator de fissão'; d = @(
        'Dentro do 3x4x3, ponha o &econjunto de combustível&r embaixo e a &emontagem de hastes de controle&r logo em cima (ver &aMekanism 4: fusão&r).'
        ''
        'Em reatores maiores, monte em xadrez: colunas encostadas esquentam mais. &cAntes de ligar, monte o corte automático com 2 adaptadores lógicos.&r'
        ''
        'Objetivo: fazer 1 montagem de hastes de controle.'
    ); item = 'mekanismgenerators:control_rod_assembly' }
    @{ t = 'Contador Geiger'; depois = 'Hastes de controle'; opcional = $true; d = @(
        'O &econtador Geiger&r mede a &cradiação&r ao seu redor. Clique direito com ele na mão para checar se o reator ou algum tubo vazou.'
        ''
        '&cNunca quebre um tubo ou barril com resíduo dentro:&r a radiação vaza na área inteira.'
        ''
        'Objetivo: fazer 1 contador Geiger.'
    ); item = 'mekanism:geiger_counter' }
    @{ t = 'Resíduo e partida'; depois = 'Hastes de controle'; marco = $true; sacola = 'epica'; sub = 'Fim do projeto'; d = @(
        'Ligue a saída de resíduo em &ebarris de resíduos radioativos&r: cada barril guarda &b512.000 mB&r e dissipa &b1 mB por segundo&r.'
        ''
        'Encha o reator de &bágua&r do tanque (20.000 mB/t por 1 mB/t de queima), ponha o &bcombustível físsil&r na segunda porta de &eEntrada&r, ligue o vapor na turbina e dê partida na taxa padrão de &e0,1 mB/t&r.'
        ''
        'Meta medida: temperatura firme abaixo de &e1.200 K&r e dano em &a0%&r.'
        ''
        'Objetivo: 4 barris de resíduos radioativos.'
    ); item = 'mekanism:radioactive_waste_barrel'; q = 4; p = 'mekanism:advanced_pressurized_tube'; n = 8 }
    @{ t = 'Prévia no JEI'; mod = @('just-enough-mekanism-multiblocks'); depois = 'O projeto'; d = @(
        'O &eJust Enough Mekanism Multiblocks&r mostra no &eJEI&r o formato dos multiblocos antes de você construir.'
        ''
        'Passe o mouse sobre a carcaça ou o bloco da estrutura no &eJEI&r (tanque, caldeira, turbina, matriz ou reator) e aperte &eR&r para abrir a prévia.'
        ''
        'Confira o desenho antes de posicionar as peças deste capítulo. Clique em &aConcluir&r.'
    ) }
) }
