@{ t = 'Pesca'; g = 'Dia a dia'; era = 1; icone = 'minecraft:fishing_rod'; sub = 'Varas, anzóis, peixes por bioma e tesouros de netúnio.'; m = @(
    @{ t = 'Vara de ferro'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Vara de pescador'; marco = $true; item = 'aquaculture:iron_fishing_rod'; depois = ''; sub = 'Aquaculture'; d = @(
        'O &eAquaculture&r tem peixes novos, varas melhores, &eanzóis&r que você troca conforme o que quer pescar, tesouros e o metal &enetúnio&r.'
        ''
        'Receita da &eVara de Pesca de Ferro&r: 2 barras de ferro, 1 graveto e 2 linhas (aperte &eR&r para ver o desenho).'
        ''
        'Objetivo: fazer 1 Vara de Pesca de Ferro.'
    ) }
    @{ t = 'Fazenda de minhocas'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Minhoca'; opcional = $true; item = 'aquaculture:worm_farm'; depois = 'Vara de ferro'; d = @(
        'A &eMinhoca&r é uma isca. A &eFazenda de Minhocas&r produz minhocas para você pescar.'
        ''
        'Para fazer, use cercas, terra e tábuas (aperte &eR&r para ver a receita).'
        ''
        'Objetivo: fazer 1 Fazenda de Minhocas.'
    ) }
    @{ t = 'Caixa de pesca'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Caixa de pesca'; opcional = $true; item = 'aquaculture:tackle_box'; depois = 'Vara de ferro'; d = @(
        'A &eCaixa de apetrechos de pesca&r guarda iscas, &eanzóis&r e linhas para você trocar na vara quando precisar.'
        ''
        'Receita: barras de ferro, 1 bloco de ferro, 1 baú e 2 tinturas verdes (aperte &eR&r para ver o desenho).'
        ''
        'Objetivo: fazer 1 Caixa de apetrechos de pesca.'
    ) }
    @{ t = 'Filé de peixe'; id = 'Cozinha e fazenda 3: vinho, sushi e pesca > Filé de peixe'; opcional = $true; item = 'aquaculture:fish_fillet_raw'; q = 4; depois = 'Vara de ferro'; d = @(
        'Para fazer &eFilé de Peixe Cru&r, crie uma &efaca de filé&r (de madeira, pedra, ferro ou outros materiais) e junte com um peixe na mesa de trabalho.'
        ''
        'Aperte &eR&r em cima do &eFilé de Peixe Cru&r para ver como fazer.'
        ''
        'Objetivo: 4 Filés de Peixe Cru.'
    ) }
    @{ t = 'Vara de diamante'; id = 'Pesca 2: anzóis e tesouros > Vara de diamante'; opcional = $true; item = 'aquaculture:diamond_fishing_rod'; depois = 'Vara de ferro'; d = @(
        'A &eVara de Pesca Dourada&r e a &eVara de Pesca de Diamante&r usam o mesmo desenho da vara de ferro, mudando só o material.'
        ''
        'Receita da &eVara de Pesca de Diamante&r: 2 diamantes, 1 graveto e 2 linhas (aperte &eR&r no item). A dourada troca os diamantes por lingotes de ouro.'
        ''
        'Objetivo: fazer 1 Vara de Pesca de Diamante.'
    ) }
    @{ t = 'Linha e boia'; id = 'Pesca 2: anzóis e tesouros > Linha e boia'; item = 'aquaculture:fishing_line'; depois = 'Vara de ferro'; d = @(
        'A &eLinha de Pesca&r e a &eBóia de Pesca&r são peças da vara com receitas próprias.'
        ''
        '&eLinha de Pesca&r: 4 linhas de aranha em cruz em volta de 1 lingote de ferro. &eBóia de Pesca&r: 2 bolas de argila e 1 concha de náutilo em coluna (aperte &eR&r para ver).'
        ''
        'Objetivo: fazer 1 Linha de Pesca.'
    ); p = 'minecraft:iron_nugget'; n = 4 }
    @{ t = 'Anzol de ferro'; id = 'Pesca 2: anzóis e tesouros > Anzol de ferro'; marco = $true; item = 'aquaculture:iron_hook'; depois = 'Linha e boia'; sub = 'Anzóis'; d = @(
        'O &eAnzol&r muda o jeito de pescar, e o de ferro serve de base para quase todos os outros.'
        ''
        'Receita: 4 pepitas de ferro em formato de anzol (aperte &eR&r para ver). Ele tem &e20%&r de chance de não gastar durabilidade.'
        ''
        'Objetivo: fazer 1 Anzol de Ferro.'
    ); p = 'minecraft:gold_nugget'; n = 8 }
    @{ t = 'Anzol de redstone'; id = 'Pesca 2: anzóis e tesouros > Anzol de redstone'; item = 'aquaculture:redstone_hook'; depois = 'Anzol de ferro'; d = @(
        'O &eAnzol de Redstone&r aumenta o tempo que você tem para puxar o peixe depois que ele fisga.'
        ''
        'Receita: 1 &eAnzol de Ferro&r com 4 pós de redstone em volta.'
        ''
        'Objetivo: fazer 1 Anzol de Redstone.'
    ) }
    @{ t = 'Anzol de diamante'; id = 'Pesca 2: anzóis e tesouros > Anzol de diamante'; opcional = $true; item = 'aquaculture:diamond_hook'; depois = 'Anzol de ferro'; d = @(
        'O &eAnzol de Diamante&r dura muito mais que o de ferro, pois tem &e50%&r de chance de não gastar durabilidade.'
        ''
        'Receita: 1 &eAnzol de Ferro&r no meio e 4 diamantes em volta.'
        ''
        'Objetivo: fazer 1 Anzol de Diamante.'
    ) }
    @{ t = 'Peixes por bioma'; id = 'Pesca 2: anzóis e tesouros > Peixes por bioma'; marco = $true; item = 'aquaculture:tuna'; depois = 'Anzol de redstone'; sub = 'Peixes'; d = @(
        'Os peixes mudam por bioma: &eoceano e praia frios&r (Bacalhau-do-Atlântico, Tautoga, Linguado-do-Pacífico, Truta-Arco-Íris), &eoceano e praia&r (Atum, Água-viva), &eselva&r (Piranha, Pirarucu) e &erio&r não quente (Truta-Arco-Íris).'
        ''
        '&cCuidado com a piranha: ela vive em bando.&r'
        ''
        'Objetivo: pescar 1 Atum.'
    ); p = 'minecraft:bowl'; n = 1 }
    @{ t = 'Caixa e cofre'; id = 'Pesca 2: anzóis e tesouros > Caixa e cofre'; item = 'aquaculture:lockbox'; depois = 'Peixes por bioma'; d = @(
        'Pescando, podem sair &eCaixa&r, &eCofre&r, &eMensagem na Garrafa&r ou o raro &eBaú do Tesouro&r; abra para ver o que há dentro.'
        ''
        '&eCaixa&r traz pedra, terra, tábuas, couro e carvão. &eCofre&r traz ferro, ouro, maçã dourada, redstone, livro, bússola, relógio e quartzo. &eBaú do Tesouro&r pode trazer ferro, ouro, &ediamante&r e &eesmeralda&r; sorte ajuda.'
        ''
        'Objetivo: pescar 1 Cofre.'
    ) }
    @{ t = 'Recompensa de Netuno'; id = 'Pesca 2: anzóis e tesouros > Recompensa de Netuno'; item = 'aquaculture:neptunes_bounty'; depois = 'Caixa e cofre'; d = @(
        'A &eRecompensa de Netuno&r pode vir na pesca trazendo peças de &enetúnio&r: barra, ferramentas, armadura, vara, faca de corte e arco.'
        ''
        'Você também faz &eBarras de Netúnio&r juntando 9 pepitas na bancada de trabalho.'
        ''
        'Objetivo: pescar 1 Recompensa de Netuno.'
    ) }
    @{ t = 'Vara de netúnio'; id = 'Pesca 2: anzóis e tesouros > Vara de netúnio'; item = 'aquaculture:neptunium_fishing_rod'; depois = 'Recompensa de Netuno'; d = @(
        'A &eVara de Pesca de Netúnio&r tem a habilidade &eMelodia de Netuno&r, que aumenta a chance de fisgar peixes.'
        ''
        'Receita: 2 &eBarras de Netúnio&r, 1 graveto e 2 linhas, no mesmo desenho das outras varas.'
        ''
        'Objetivo: fazer 1 Vara de Pesca de Netúnio.'
    ) }
    @{ t = 'Ferramentas de netúnio'; id = 'Pesca 2: anzóis e tesouros > Ferramentas de netúnio'; item = 'aquaculture:neptunium_pickaxe'; depois = 'Vara de netúnio'; d = @(
        'As peças de &enetúnio&r têm habilidades descritas no item: &epicareta e pá&r não ficam lentas na água; &eespada e machado&r dão mais dano na água.'
        ''
        'A &eenxada&r mantém a terra arada úmida, o &earco&r atira reto na água e a &efaca de corte&r rende mais filés por peixe.'
        ''
        'Objetivo: fazer 1 Picareta de Netúnio.'
    ) }
    @{ t = 'Anzol do Nether'; id = 'Pesca 2: anzóis e tesouros > Estrela do Nether'; opcional = $true; item = 'aquaculture:nether_star_hook'; sacola = 'epica'; depois = 'Anzol de diamante'; d = @(
        'O &eAnzol da Estrela do Nether&r é o mais forte: dá mais sorte e tem &e50%&r de chance de não gastar durabilidade.'
        ''
        'Receita: 1 &eAnzol de Diamante&r e 1 estrela do Nether. Há ainda anzóis de obsidiana, quartzo, pedra luminosa e areia das almas (aperte &eR&r no JEI).'
        ''
        'Objetivo: fazer 1 Anzol da Estrela do Nether.'
    ) }
    @{ t = 'Armadura de Netuno'; id = 'Pesca 2: anzóis e tesouros > Armadura de Netuno'; marco = $true; item = 'aquaculture:neptunium_chestplate'; sacola = 'epica'; depois = 'Ferramentas de netúnio'; sub = 'Fim do mod'; d = @(
        'A armadura de &enetúnio&r foi feita para o mar: &ecapacete&r melhora a visão na água, &epeitoral&r deixa respirar, &ecalças&r ficam leves e &ebotas&r nadam mais rápido.'
        ''
        'Receita do peitoral: 8 &eBarras de Netúnio&r no formato de peitoral (aperte &eR&r).'
        ''
        'Objetivo: fazer 1 Peitoral de Netúnio.'
    ) }
    @{ t = 'Vara de ouro'; item = 'aquaculture:gold_fishing_rod'; depois = 'Vara de ferro'; d = @(
        'A &eVara de Pesca Dourada&r é outra opção de vara do mod, feita com ouro em vez de ferro.'
        ''
        'Aperte &eR&r na &eVara de Pesca Dourada&r para conferir a receita na mesa de trabalho.'
        ''
        'Objetivo: fazer 1 Vara de Pesca Dourada.'
    ) }
    @{ t = 'Bóia de pesca'; item = 'aquaculture:bobber'; depois = 'Linha e boia'; d = @(
        'A &eBóia de Pesca&r é outra peça para montar na sua vara, junto da linha, do anzol e da isca.'
        ''
        'Aperte &eR&r em cima da &eBóia de Pesca&r para ver os itens necessários.'
        ''
        'Objetivo: fazer 1 Bóia de Pesca.'
    ) }
    @{ t = 'Equipar na caixa'; opcional = $true; depois = 'Caixa de pesca'; d = @(
        'Coloque a &eCaixa de apetrechos de pesca&r no chão e clique com o botão direito para abrir.'
        ''
        'Nela você equipa &eLinha de Pesca&r, &eBóia de Pesca&r, um &eAnzol&r e iscas como a &eMinhoca&r direto na sua vara.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Anzol de ouro'; item = 'aquaculture:gold_hook'; depois = 'Anzol de ferro'; d = @(
        'O &eAnzol de Ouro&r aumenta a sorte na pescaria.'
        ''
        'Aperte &eR&r no &eAnzol de Ouro&r para ver a receita.'
        ''
        'Objetivo: fazer 1 Anzol de Ouro.'
    ) }
    @{ t = 'Anzol leve e pesado'; item = 'aquaculture:light_hook'; depois = 'Anzol de ferro'; d = @(
        'O &eAnzol Leve&r lança a linha mais longe na água. Já o &eAnzol Pesado&r lança mais perto, para pescar em pontos curtos.'
        ''
        'Aperte &eR&r em qualquer um deles no JEI para ver como fazer.'
        ''
        'Objetivo: fazer 1 Anzol Leve.'
    ) }
    @{ t = 'Anzol duplo e musical'; item = 'aquaculture:double_hook'; depois = 'Anzol de ferro'; d = @(
        'O &eAnzol Duplo&r dá chance de pescar duas coisas de uma vez, e o &eAnzol Musical&r toca um aviso quando um peixe se aproxima.'
        ''
        'Aperte &eR&r no &eAnzol Duplo&r para ver a receita.'
        ''
        'Objetivo: fazer 1 Anzol Duplo.'
    ) }
    @{ t = 'Tesouros pescados'; opcional = $true; item = 'aquaculture:treasure_chest'; depois = 'Caixa e cofre'; d = @(
        'O &eBaú do Tesouro&r é o achado mais raro da pescaria. Use um anzol que dá sorte, como o de ouro, para ajudar.'
        ''
        'Abra o &eBaú do Tesouro&r para pegar os prêmios, que incluem ferro, ouro, &ediamante&r e &eesmeralda&r.'
        ''
        'Objetivo: pescar 1 Baú do Tesouro.'
    ) }
    @{ t = 'Outras peças de netúnio'; opcional = $true; item = 'aquaculture:neptunium_bow'; depois = 'Ferramentas de netúnio'; d = @(
        'Com barras de netúnio você também faz &eArco de Netúnio&r, &eEspada de Netúnio&r, &eMachado de Netúnio&r, &ePá de Netúnio&r, &eEnxada de Netúnio&r e &eFaca de Corte de Netúnio&r.'
        ''
        'O arco atira bem debaixo d''água, e as &eBotas de Netúnio&r fazem você nadar mais rápido. Aperte &eR&r na peça que quiser fazer.'
        ''
        'Objetivo: fazer 1 Arco de Netúnio.'
    ) }
) }
