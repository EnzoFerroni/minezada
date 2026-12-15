@{ t = 'Mekanism 2: processar minério'; g = 'Tecnologia'; icone = 'mekanism:enrichment_chamber'; sub = 'De 1 para até 5 lingotes por minério'; m = @(
    @{ t = 'Por que processar minério'; marco = $true; sub = 'Leia antes'; mod = 'mekanism'; d = @(
        'Na fornalha, &eum minério vira um lingote&r. Com as máquinas do Mekanism, o mesmo minério rende &e2, 3, 4 e até 5 lingotes&r.'
        ''
        'Cada nível usa uma máquina nova mais a do nível anterior. Você não joga nada fora: só acrescenta peças na linha.'
        ''
        'Dica: com &eFortuna III&r, quebre o minério e processe o bruto, que rende mais. Sem Fortuna, guarde o bloco com &eToque Suave&r.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Energia ligada'; depois = 'Por que processar minério'; d = @(
        'Sem &benergia&r, nenhuma máquina do Mekanism trabalha. Ligue um gerador (capítulo &aMekanism 4: geradores&r) ou o alternador do Create na máquina com &ecabos universais&r.'
        ''
        'Objetivo: ter 8 cabos universais.'
    ); item = 'mekanism:basic_universal_cable'; q = 8 }
    @{ t = 'Nível 1: dobrar'; depois = 'Energia ligada'; marco = $true; sub = '2 lingotes por minério'; d = @(
        '{image:mekanism:textures/block/enrichment_chamber/front.png width:48 height:48 align:center}'
        'A &ecâmara de enriquecimento&r esmaga um minério em &edois pós&r.'
        ''
        'Ponha o minério no espaço da esquerda. O pó sai na direita. Leve o pó para a fornalha: cada pó vira um lingote.'
        ''
        'Objetivo: fazer a câmara de enriquecimento.'
    ); item = 'mekanism:enrichment_chamber'; p = 'mekanism:basic_universal_cable'; n = 8 }
    @{ t = 'Pó de ferro'; depois = 'Nível 1: dobrar'; d = @(
        'Teste a câmara: cada &ebloco de minério&r vira &e2 pós&r, mas se usar &eferro bruto&r coloque de &e3 em 3&r para virar 4 pós.'
        ''
        'Objetivo: 16 pós de ferro.'
    ); item = 'mekanism:dust_iron'; q = 16 }
    @{ t = 'Leitor sísmico'; depois = 'Pó de ferro'; opcional = $true; d = @(
        'O &evibrador sísmico&r junto com o &eleitor sísmico&r mostra os minérios debaixo da terra, até o fundo. Bom para achar ferro e ósmio.'
        ''
        'Objetivo: fazer o leitor sísmico.'
    ); item = 'mekanism:seismic_reader' }
    @{ t = 'Água e bomba'; depois = 'Pó de ferro'; d = @(
        'Os próximos níveis usam &bgás&r. O primeiro gás vem da &bágua&r.'
        ''
        'A &ebomba elétrica&r precisa de &benergia&r e, em cima de uma piscina 3x3 de fontes, puxa água sem acabar.'
        ''
        'Leve a água ao separador usando &ecanos mecânicos&r (aperte &eR&r no item).'
        ''
        'Objetivo: fazer a bomba elétrica.'
    ); item = 'mekanism:electric_pump' }
    @{ t = 'Oxigênio'; depois = 'Água e bomba'; d = @(
        'O &eseparador eletrolítico&r quebra &bágua&r em &bhidrogênio&r (sai de um lado) e &boxigênio&r (sai do outro).'
        ''
        'Se o &bhidrogênio&r encher sem uso, a máquina trava: abra a tela dela e mude o hidrogênio para &eDespejar Excesso&r.'
        ''
        'Gás anda em &etubos pressurizados&r, não em cabos. Use o configurador para ver a cor de cada saída.'
        ''
        'Objetivo: fazer o separador eletrolítico.'
    ); item = 'mekanism:electrolytic_separator'; p = 'mekanism:basic_pressurized_tube'; n = 16 }
    @{ t = 'Nível 2: triplicar'; depois = 'Oxigênio'; marco = $true; sub = '3 lingotes por minério'; d = @(
        '{image:mekanism:textures/block/purification_chamber/front.png width:48 height:48 align:center}'
        'A &ecâmara de purificação&r usa &boxigênio&r e transforma um minério em &etrês pedaços&r (clumps).'
        ''
        'Os pedaços vão para o triturador (viram pó sujo) e depois para a câmara de enriquecimento (viram pó). O pó na fornalha vira lingote.'
        ''
        'Objetivo: fazer a câmara de purificação.'
    ); item = 'mekanism:purification_chamber'; p = 'minecraft:raw_iron'; n = 8 }
    @{ t = 'Pedaços de ferro'; depois = 'Nível 2: triplicar'; d = @(
        'Ligue o tubo de oxigênio na câmara de purificação e ponha minério de ferro.'
        ''
        'Objetivo: 12 pedaços de ferro.'
    ); item = 'mekanism:clump_iron'; q = 12 }
    @{ t = 'Pó sujo'; depois = 'Pedaços de ferro'; d = @(
        'O &etriturador&r transforma os pedaços em &epó sujo&r. Depois a câmara de enriquecimento limpa o pó sujo.'
        ''
        'Objetivo: 12 pós sujos de ferro.'
    ); item = 'mekanism:dirty_dust_iron'; q = 12 }
    @{ t = 'Linha automática'; depois = 'Nível 2: triplicar'; d = @(
        'Em vez de carregar itens na mão, o &etransportador logístico&r leva de uma máquina para a outra.'
        ''
        'Na aba de lados da máquina (ou com o configurador), escolha que lado recebe e que lado entrega.'
        ''
        'Objetivo: 16 transportadores logísticos.'
    ); item = 'mekanism:basic_logistical_transporter'; q = 16 }
    @{ t = 'Infusor químico'; depois = 'Pó sujo'; d = @(
        'O &einfusor químico&r mistura dois gases em um terceiro. Com &bhidrogênio&r e &bcloro&r ele faz o &bcloreto de hidrogênio&r, que o próximo nível pede.'
        ''
        'Objetivo: fazer o infusor químico.'
    ); item = 'mekanism:chemical_infuser' }
    @{ t = 'Nível 3: quadruplicar'; depois = 'Infusor químico'; marco = $true; sub = '4 lingotes por minério'; d = @(
        '{image:mekanism:textures/block/chemical_injection_chamber/front.png width:48 height:48 align:center}'
        ''
        'A &ecâmara de injeção química&r usa &bcloreto de hidrogênio&r e faz &equatro fragmentos&r por minério. Os fragmentos seguem para a purificação e o resto da linha.'
        ''
        'Para fazer &bcloro&r, monte a estrutura &ePlanta de Evaporação Térmica&r (aperte &eR&r nos blocos) para gerar &bsalmoura&r e passe no &eseparador eletrolítico&r.'
        ''
        'Objetivo: fazer a câmara de injeção química.'
    ); item = 'mekanism:chemical_injection_chamber'; p = 'minecraft:raw_iron'; n = 8 }
    @{ t = 'Fragmentos de ferro'; depois = 'Nível 3: quadruplicar'; d = @(
        'Ponha minério de ferro na câmara de injeção e ligue o gás. Saem &efragmentos&r em vez de pedaços.'
        ''
        'Objetivo: 16 fragmentos de ferro.'
    ); item = 'mekanism:shard_iron'; q = 16 }
    @{ t = 'Nível 4: quintuplicar'; depois = 'Fragmentos de ferro'; marco = $true; opcional = $true; sub = '5 lingotes por minério'; d = @(
        '{image:mekanism:textures/item/crystal_iron.png width:32 height:32 align:center}'
        'O último nível dissolve o minério em ácido: &ecâmara de dissolução química&r, &elavador químico&r e &ecristalizador químico&r. Cinco cristais por minério.'
        ''
        'Precisa de &bácido sulfúrico&r e muita &benergia&r. É projeto de base grande: veja a cadeia no JEI.'
        ''
        'Objetivo: fazer o cristalizador químico.'
    ); item = 'mekanism:chemical_crystallizer'; p = 'minecraft:raw_iron'; n = 8 }
    @{ t = 'Cristais de ferro'; depois = 'Nível 4: quintuplicar'; opcional = $true; d = @(
        'O cristal não vai direto para a fornalha: ele ainda passa por toda a linha (&ecâmara de injeção química&r, &ecâmara de purificação&r, &etriturador&r e &ecâmara de enriquecimento&r) antes da &efornalha&r para virar lingote.'
        ''
        'É o melhor rendimento do Mekanism.'
        ''
        'Objetivo: 20 cristais de ferro.'
    ); item = 'mekanism:crystal_iron'; q = 20; motivoQ = 'a linha faz cristais sozinha' }
    @{ t = 'Fábrica de enriquecimento'; depois = 'Linha automática'; opcional = $true; d = @(
        'O &einstalador de nível&r transforma a câmara em &efábrica&r: vários minérios ao mesmo tempo.'
        ''
        'Objetivo: fazer a fábrica de enriquecimento básica.'
    ); item = 'mekanism:basic_enriching_factory' }
) }
