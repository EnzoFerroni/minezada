@{ t = 'Bichos e XP'; g = 'Era do Diamante'; era = 3; icone = 'create_enchantment_industry:experience_hatch'; sub = 'Animais, monstros e XP líquido em uma fábrica só'; m = @(
    @{ t = 'O projeto'; marco = $true; sub = 'Leia antes'; mod = @('easy-mob-farm', 'create-enchantment-industry'); d = @(
        'Aqui você monta &eum galpão com duas alas&r: a dos animais (carne assada, couro e leite) e a dos monstros (pólvora e &bXP líquido&r).'
        ''
        'Separe uns 16 por 10 blocos perto de giro (&aCreate 2: fábrica&r). O básico está em &aBichos em bloco&r, &aMochila e baús&r e &aCreate 4: vapor&r.'
        ''
        'Tudo obrigatório funciona sem ir ao Nether. Clique em &aConcluir&r.'
    ); p = 'minecraft:hopper'; n = 4 }
    @{ t = 'Lista de materiais'; depois = 'O projeto'; mod = @('easy-mob-farm', 'sophisticated-storage'); d = @(
        'Ala dos animais: 1 modelo nível 2, 1 &eFazenda de Animais de Planície&r, 1 baú do Sophisticated Storage com &eMódulo de Funil&r e 1 &eVentilador&r com fogueira.'
        ''
        'Ala dos monstros e XP: 1 &eJaula de Contenção de Ferro&r, 1 fazenda de caverna nível 2, 1 baú com funil, 2 &eTanques de Fluido&r, 1 &eRalo&r, 1 &eBico&r, 1 &eBomba&r, canos, &eBacia&r e &ePrensa&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Fazendas nível 2'; depois = 'Lista de materiais'; marco = $true; sub = 'Ala dos animais'; d = @(
        'O nível 0 leva &e300 s&r (5 minutos) por ciclo; o nível 1 cai para &e272,7 s&r; o nível 2 baixa para &e250 s&r (24 ticks/s), sem nada do Nether.'
        ''
        'Use um modelo na fazenda de animais e outro na de monstros (&aBichos em bloco&r). Aperte &eR&r no item.'
        ''
        'Objetivo: 2 modelos de fazenda de mobs (nível 2).'
    ); item = 'easy_mob_farm:tier2_mob_farm_template'; q = 2; p = 'minecraft:gold_ingot'; n = 8 }
    @{ t = 'Puxar para o baú'; depois = 'Fazendas nível 2'; d = @(
        'Cada fazenda começa com &e6 espaços&r de saída e pausa se encher. Ponha um baú (&aMochila e baús&r) embaixo de cada uma com o &eMódulo de Funil&r puxando de cima.'
        ''
        'Na ala dos animais, tire a carne do baú por uma esteira, passe na frente de um &eVentilador&r com fogueira (&aCreate 2: fábrica&r) para assar sem carvão e termine em outro baú. Aperte &eR&r no item.'
        ''
        'Objetivo: 2 módulos de funil.'
    ); item = 'sophisticatedstorage:hopper_upgrade'; q = 2 }
    @{ t = 'Teste dos animais'; depois = 'Puxar para o baú'; d = @(
        'Capture uma vaca com a rede de &aBichos em bloco&r e coloque o cartão na &eFazenda de Animais de Planície&r nível 2.'
        ''
        'Deixe a linha rodar sozinha até o baú juntar &e16 bifes assados&r, com o couro chegando junto sem travar a saída.'
        ''
        'Objetivo: 16 bifes assados.'
    ); item = 'minecraft:cooked_beef'; q = 16 }
    @{ t = 'Ordenha automática'; depois = 'Teste dos animais'; opcional = $true; d = @(
        'O &eExtrator de Leite&r vai em um dos 4 espaços de melhoria da fazenda de vacas e não usa quartzo.'
        ''
        'Com ele, cada ciclo ganha &e50%&r de chance de gerar uma &eGarrafa de Leite&r junto com o couro e a carne. Aperte &eR&r no item.'
        ''
        'Objetivo: fazer o Extrator de Leite.'
    ); item = 'easy_mob_farm:milk_extractor_enhancement' }
    @{ t = 'Colmeia em bloco'; depois = 'Teste dos animais'; opcional = $true; d = @(
        'Amplie a ala dos animais com a &eFazenda de Colmeia de Abelhas&r e um cartão de abelha.'
        ''
        'Sem abelha solta e sem picada: junte o &eExtrator de Mel&r (&e10%&r de chance de mel) ou a &eEstrutura Coletora de Mel&r (&e25%&r de favo). Aperte &eR&r no item.'
        ''
        'Objetivo: fazer a Fazenda de Colmeia de Abelhas.'
    ); item = 'easy_mob_farm:bee_hive_farm' }
    @{ t = 'Jaula para monstros'; depois = 'Lista de materiais'; marco = $true; sub = 'Ala dos monstros'; d = @(
        'A &eRede de Captura Duradoura&r só pega até 1,4 de altura: zumbi, esqueleto e creeper não entram.'
        ''
        'A &eJaula de Contenção de Ferro&r (&e32 usos&r) pega até 2,0 por 1,5. Baixe a vida do monstro para &e25% ou menos&r e clique direito. Matar monstros também tem &e10%&r de chance de soltar cartão.'
        ''
        'Objetivo: fazer a Jaula de Contenção de Ferro.'
    ); item = 'easy_mob_farm:ironbound_containment_cage'; p = 'minecraft:iron_ingot'; n = 8 }
    @{ t = 'Teste dos monstros'; depois = 'Jaula para monstros'; d = @(
        'Ponha um cartão de &ecreeper&r na &eFazenda de Caverna de Monstros da Planície&r nível 2 (&aBichos em bloco&r), sobre o segundo baú com &eMódulo de Funil&r.'
        ''
        'Espere juntar &e16 pólvoras&r: elas provam a ala e alimentam o enxofre em &aLinha de minério&r. Os 6 frascos de prêmio abrem o banco de &bXP líquido&r.'
        ''
        'Objetivo: 16 pólvoras.'
    ); item = 'minecraft:gunpowder'; q = 16; p = 'minecraft:experience_bottle'; n = 6 }
    @{ t = 'Tanque de XP líquido'; depois = 'Teste dos monstros'; marco = $true; sub = 'Banco de XP'; d = @(
        'Empilhe 2 &eTanques de Fluido&r (&b8.000 mB&r por bloco) ligados por cano e bomba a um &eRalo&r (&aCreate 4: vapor&r). Encaixe a &eEscotilha de Fluido&r na lateral.'
        ''
        'Drene 3 frascos de XP (&b10 mB&r cada) no ralo, ou desencante arcos de esqueleto no &eEsmeril Mecânico&r sobre o ralo. Aperte &eR&r no item.'
        ''
        'Objetivo: fazer a Escotilha de Fluido.'
    ); item = 'create_dragons_plus:fluid_hatch'; p = 'create:copper_casing'; n = 2 }
    @{ t = 'Bloco de experiência'; depois = 'Tanque de XP líquido'; d = @(
        'Bombeie &b27 mB de XP líquido&r para uma &eBacia&r (&aCreate 3: latão&r) embaixo da &ePrensa&r (&aCreate 2: fábrica&r), sem fogo.'
        ''
        'Ela compacta o líquido em &e1 Bloco de Experiência&r (igual a 9 pepitas de &e3 XP&r cada). Aperte &eR&r no item.'
        ''
        'Objetivo: fazer 1 Bloco de Experiência.'
    ); item = 'create:experience_block' }
    @{ t = 'Lanterna de XP'; depois = 'Bloco de experiência'; opcional = $true; d = @(
        'Também abate monstros na mão ou em um gerador de masmorra? A &eLanterna de Experiência&r puxa orbes de XP em um raio de &e10 blocos&r e guarda até &b1.000 mB&r.'
        ''
        'Ligue a lanterna por cano e bomba ao tanque principal. Pede esponja de monumento oceânico; aperte &eR&r no item.'
        ''
        'Objetivo: fazer a Lanterna de Experiência.'
    ); item = 'create_enchantment_industry:experience_lantern' }
    @{ t = 'Escotilha de XP'; depois = 'Bloco de experiência'; d = @(
        'Clique com o botão direito segurando o &eBloco de Experiência&r na &eEscotilha de Fluido&r colocada para virar &eEscotilha de Experiência&r. Recolha com a &echave inglesa&r para contar e recoloque no tanque.'
        ''
        'Clique direito guarda seu XP (&e1 ponto = 1 mB&r); &eShift&r + clique direito saca de volta. Aperte &eW&r no item.'
        ''
        'Objetivo: ter a Escotilha de Experiência.'
    ); item = 'create_enchantment_industry:experience_hatch' }
    @{ t = 'Teste do XP'; depois = 'Escotilha de XP'; marco = $true; sacola = 'epica'; sub = 'Fim do projeto'; d = @(
        'Ligue um &eBico&r (&aCreate 4: vapor&r) saindo do tanque sobre um depósito com &eGarrafas de Vidro&r. Cada &b10 mB&r de &bXP líquido&r enche 1 frasco (&b160 mB&r para 16).'
        ''
        'Deposite seu XP pela escotilha e engarrafe &e16 frascos&r. No Nether, o &eAprimoramento de Experiência&r (&aBichos em bloco&r) gera frascos na farm (chance 1 em 5).'
        ''
        'Objetivo: 16 frascos de encantamento.'
    ); item = 'minecraft:experience_bottle'; q = 16; p = 'minecraft:lapis_lazuli'; n = 16 }
    @{ t = '> Encantar com XP'; link = 'Create 4: vapor > Encantar com máquinas'; depois = 'Escotilha de XP' }
    @{ t = '> Descartar o lixo'; link = 'Sistema de baús > Descartar excesso'; depois = 'Teste dos monstros' }
) }
