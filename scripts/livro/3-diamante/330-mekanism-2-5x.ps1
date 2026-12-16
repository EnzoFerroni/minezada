@{ t = 'Mekanism 2: 5x'; g = 'Era do Diamante'; era = 3; icone = 'mekanism:enrichment_chamber'; sub = 'Multiplique cada minério em até cinco lingotes'; m = @(
    @{ t = 'Por que processar minério'; id = 'Mekanism 2: processar minério > Por que processar minério'; marco = $true; mod = 'mekanism'; depois = ''; sub = 'Leia antes'; d = @(
        'Na fornalha, &eum minério vira um lingote&r. Com as máquinas do Mekanism, o mesmo minério rende &e2, 3, 4 e até 5 lingotes&r.'
        ''
        'Cada nível usa uma máquina nova ligada na anterior, sem jogar nada fora. Com &eFortuna III&r, processe o minério bruto, que rende mais. Sem Fortuna, guarde o bloco com &eToque Suave&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Nível 1: dobrar'; id = 'Mekanism 2: processar minério > Nível 1: dobrar'; marco = $true; item = 'mekanism:enrichment_chamber'; depois = 'Por que processar minério'; sub = '2 lingotes por minério'; d = @(
        '{image:mekanism:textures/block/enrichment_chamber/front.png width:48 height:48 align:center}'
        ''
        'A &ecâmara de enriquecimento&r esmaga um &ebloco de minério&r em &e2 pós&r. Se usar &eferro bruto&r, coloque de &e3 em 3&r para virar 4 pós.'
        ''
        'Ponha o minério na esquerda e pegue o pó na direita. Na fornalha, cada pó vira um lingote.'
        ''
        'Objetivo: fazer a câmara de enriquecimento.'
    ); p = 'mekanism:basic_universal_cable'; n = 8 }
    @{ t = 'Água e bomba'; id = 'Mekanism 2: processar minério > Água e bomba'; item = 'mekanism:electric_pump'; depois = 'Nível 1: dobrar'; d = @(
        'Os próximos níveis usam &bgás&r, que começa na &bágua&r. A &ebomba elétrica&r precisa de &benergia&r e, em cima de uma piscina 3x3 de fontes, puxa água sem acabar.'
        ''
        'Leve a água ao separador com &ecanos mecânicos&r (aperte &eR&r no item).'
        ''
        'Objetivo: fazer a bomba elétrica.'
    ) }
    @{ t = 'Oxigênio'; id = 'Mekanism 2: processar minério > Oxigênio'; item = 'mekanism:electrolytic_separator'; depois = 'Água e bomba'; d = @(
        'O &eseparador eletrolítico&r quebra &bágua&r em &bhidrogênio&r de um lado e &boxigênio&r do outro. Se o &bhidrogênio&r encher, ele trava: na tela dele, mude para &eDespejar Excesso&r.'
        ''
        'Gás anda em &etubos pressurizados&r, não em cabos. Use o configurador para ver a cor de cada saída.'
        ''
        'Objetivo: fazer o separador eletrolítico.'
    ); p = 'mekanism:basic_pressurized_tube'; n = 16 }
    @{ t = 'Nível 2: triplicar'; id = 'Mekanism 2: processar minério > Nível 2: triplicar'; marco = $true; item = 'mekanism:purification_chamber'; depois = 'Oxigênio'; sub = '3 lingotes por minério'; d = @(
        '{image:mekanism:textures/block/purification_chamber/front.png width:48 height:48 align:center}'
        ''
        'Ligue o tubo de &boxigênio&r na &ecâmara de purificação&r e ponha minério para fazer &etrês pedaços&r (clumps) por minério.'
        ''
        'O &etriturador&r transforma os pedaços em &epó sujo&r. A câmara de enriquecimento limpa o pó sujo para a fornalha fazer lingotes.'
        ''
        'Objetivo: fazer a câmara de purificação.'
    ); p = 'minecraft:raw_iron'; n = 8 }
    @{ t = 'Linha automática'; id = 'Mekanism 2: processar minério > Linha automática'; opcional = $true; item = 'mekanism:basic_logistical_transporter'; q = 16; depois = 'Nível 2: triplicar'; d = @(
        'Em vez de carregar itens na mão, o &etransportador logístico&r leva tudo de uma máquina para a outra.'
        ''
        'Na aba de lados da máquina (ou com o configurador), escolha que lado recebe e que lado entrega.'
        ''
        'Objetivo: 16 transportadores logísticos.'
    ) }
    @{ t = 'Infusor químico'; id = 'Mekanism 2: processar minério > Infusor químico'; item = 'mekanism:chemical_infuser'; depois = 'Nível 2: triplicar'; d = @(
        'O &einfusor químico&r mistura dois gases em um terceiro.'
        ''
        'Com &bhidrogênio&r e &bcloro&r, ele produz o &bcloreto de hidrogênio&r que o próximo nível pede.'
        ''
        'Objetivo: fazer o infusor químico.'
    ) }
    @{ t = 'Nível 3: quadruplicar'; id = 'Mekanism 2: processar minério > Nível 3: quadruplicar'; marco = $true; item = 'mekanism:chemical_injection_chamber'; depois = 'Infusor químico'; sub = '4 lingotes por minério'; d = @(
        '{image:mekanism:textures/block/chemical_injection_chamber/front.png width:48 height:48 align:center}'
        ''
        'Ligue o &bcloreto de hidrogênio&r na &ecâmara de injeção química&r e ponha minério para fazer &equatro fragmentos&r que seguem para a purificação.'
        ''
        'Para fazer &bcloro&r, monte a &ePlanta de Evaporação Térmica&r (aperte &eR&r nos blocos), gere &bsalmoura&r e passe no &eseparador eletrolítico&r.'
        ''
        'Objetivo: fazer a câmara de injeção química.'
    ); p = 'minecraft:raw_iron'; n = 8 }
    @{ t = 'Nível 4: quintuplicar'; id = 'Mekanism 2: processar minério > Nível 4: quintuplicar'; marco = $true; opcional = $true; item = 'mekanism:chemical_crystallizer'; depois = 'Nível 3: quadruplicar'; sub = '5 lingotes por minério'; d = @(
        '{image:mekanism:textures/item/crystal_iron.png width:32 height:32 align:center}'
        ''
        'O último nível usa &bácido sulfúrico&r, muita &benergia&r, &ecâmara de dissolução química&r, &elavador químico&r e &ecristalizador químico&r: cinco cristais por minério.'
        ''
        'Cada cristal ainda passa por &ecâmara de injeção química&r, &ecâmara de purificação&r, &etriturador&r e &ecâmara de enriquecimento&r até a &efornalha&r. Veja a cadeia no JEI.'
        ''
        'Objetivo: fazer o cristalizador químico.'
    ); p = 'minecraft:raw_iron'; n = 8 }
) }
