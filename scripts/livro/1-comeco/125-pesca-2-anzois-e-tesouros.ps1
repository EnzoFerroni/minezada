@{ t = 'Pesca 2: anzóis e tesouros'; g = 'Começo'; icone = 'aquaculture:neptunium_fishing_rod'; sub = 'Varas melhores, anzóis, peixes por bioma, tesouros e netúnio'; m = @(
    @{ t = 'Pesca para quem já pesca'; depois = 'Cozinha e fazenda 3: vinho, sushi e pesca > Vara de pescador'; marco = $true; p = 'minecraft:diamond'; n = 2; sub = 'Aquaculture'; mod = 'aquaculture'; d = @(
        'Aqui você melhora a pesca do &eAquaculture&r: varas de outros materiais, &eanzóis&r que mudam como a vara se comporta, tesouros e o metal &enetúnio&r.'
        ''
        'Cada anzol faz uma coisa. Você troca de anzol conforme o que quer pescar.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Vara de diamante'; depois = 'Pesca para quem já pesca'; d = @(
        'A &eVara de Pesca Dourada&r e a &eVara de Pesca de Diamante&r usam o mesmo desenho da de ferro. Só muda o material.'
        ''
        'Receita da &eVara de Pesca de Diamante&r: 2 diamantes, 1 graveto e 2 linhas (aperte &eR&r no item). Para a dourada, troque os diamantes por lingotes de ouro.'
        ''
        'Objetivo: fazer 1 Vara de Pesca de Diamante.'
    ); item = 'aquaculture:diamond_fishing_rod' }
    @{ t = 'Linha e boia'; depois = 'Vara de diamante'; p = 'minecraft:iron_nugget'; n = 4; d = @(
        'A &eLinha de Pesca&r é uma peça da vara e tem receita própria.'
        ''
        'Receita: 4 linhas (o fio da aranha) em cruz em volta de 1 lingote de ferro. Aperte &eR&r para ver o desenho.'
        ''
        'Objetivo: fazer 1 Linha de Pesca.'
    ); item = 'aquaculture:fishing_line' }
    @{ t = 'Bóia de pesca'; depois = 'Linha e boia'; d = @(
        'A &eBóia de Pesca&r é a outra peça da vara.'
        ''
        'Receita: 2 bolas de argila e 1 concha de náutilo, em coluna. Aperte &eR&r para ver o desenho.'
        ''
        'Objetivo: fazer 1 Bóia de Pesca.'
    ); item = 'aquaculture:bobber' }
    @{ t = 'Anzol de ferro'; depois = 'Linha e boia'; marco = $true; sub = 'Anzóis'; p = 'minecraft:gold_nugget'; n = 8; d = @(
        'O &eAnzol&r é a peça que muda o jeito de pescar. O de ferro é o mais simples e vira a base de quase todos os outros.'
        ''
        'Receita: 4 pepitas de ferro em formato de anzol (aperte &eR&r para ver). Ele tem &e20%&r de chance de não gastar durabilidade.'
        ''
        'Objetivo: fazer 1 Anzol de Ferro.'
    ); item = 'aquaculture:iron_hook' }
    @{ t = 'Anzol de ouro'; depois = 'Anzol de ferro'; d = @(
        'O &eAnzol de Ouro&r aumenta a sua &esorte&r na pesca.'
        ''
        'Receita: 1 Anzol de Ferro no meio e 4 pepitas de ouro em volta.'
        ''
        'Objetivo: fazer 1 Anzol de Ouro.'
    ); item = 'aquaculture:gold_hook' }
    @{ t = 'Anzol de diamante'; depois = 'Anzol de ouro'; d = @(
        'O &eAnzol de Diamante&r tem &e50%&r de chance de não gastar durabilidade. Dura muito mais que o de ferro.'
        ''
        'Receita: 1 Anzol de Ferro no meio e 4 diamantes em volta.'
        ''
        'Objetivo: fazer 1 Anzol de Diamante.'
    ); item = 'aquaculture:diamond_hook' }
    @{ t = 'Anzol leve'; depois = 'Anzol de diamante'; p = 'minecraft:iron_nugget'; n = 8; d = @(
        'O &eAnzol Leve&r faz a linha ir mais longe.'
        ''
        'Receita: 1 Anzol de Ferro no meio e 4 penas em volta.'
        ''
        'Objetivo: fazer 1 Anzol Leve.'
    ); item = 'aquaculture:light_hook' }
    @{ t = 'Anzol pesado'; depois = 'Anzol leve'; opcional = $true; d = @(
        'O &eAnzol Pesado&r faz o contrário do leve: a linha vai menos longe. Serve quando o peixe está perto.'
        ''
        'Receita: 1 Anzol de Ferro no meio e 4 pepitas de ferro em volta.'
        ''
        'Objetivo: fazer 1 Anzol Pesado.'
    ); item = 'aquaculture:heavy_hook' }
    @{ t = 'Anzol duplo'; depois = 'Anzol pesado'; p = 'minecraft:redstone'; n = 4; d = @(
        'O &eAnzol Duplo&r dá chance de pescar &eduas coisas&r de uma vez.'
        ''
        'Receita: 2 Anzóis de Ferro juntos, em qualquer lugar da bancada de trabalho.'
        ''
        'Objetivo: fazer 1 Anzol Duplo.'
    ); item = 'aquaculture:double_hook' }
    @{ t = 'Anzol de redstone'; depois = 'Anzol duplo'; d = @(
        'O &eAnzol de Redstone&r aumenta o tempo que você tem para puxar o peixe depois que ele fisga.'
        ''
        'Receita: 1 Anzol de Ferro e 4 pós de redstone em volta.'
        ''
        'Objetivo: fazer 1 Anzol de Redstone.'
    ); item = 'aquaculture:redstone_hook' }
    @{ t = 'Anzol musical'; depois = 'Anzol de redstone'; opcional = $true; d = @(
        'O &eAnzol Musical&r toca um &ealarme&r quando um peixe chega perto. Bom para pescar de olho em outra coisa.'
        ''
        'Receita: 1 Anzol de Ferro e 1 bloco musical, juntos.'
        ''
        'Objetivo: fazer 1 Anzol Musical.'
    ); item = 'aquaculture:note_hook' }
    @{ t = 'Estrela do Nether'; depois = 'Anzol de redstone'; opcional = $true; sacola = 'epica'; d = @(
        'O &eAnzol da Estrela do Nether&r é o mais forte: &e50%&r de chance de não gastar durabilidade e mais sorte.'
        ''
        'Receita: 1 Anzol de Diamante e 1 estrela do Nether, juntos.'
        ''
        'O mod tem ainda anzóis de obsidiana, quartzo, pedra luminosa e areia das almas. Aperte &eR&r em cada um no JEI para ver como fazer.'
        ''
        'Objetivo: fazer 1 Anzol da Estrela do Nether.'
    ); item = 'aquaculture:nether_star_hook' }
    @{ t = 'Peixes por bioma'; depois = 'Anzol de redstone'; marco = $true; p = 'minecraft:bowl'; n = 1; sub = 'Peixes'; d = @(
        'Os peixes do &eAquaculture&r mudam de lugar para lugar.'
        ''
        '&eOceano e praia frios&r: Bacalhau-do-Atlântico, Tautoga, Linguado-do-Pacífico e Truta-Arco-Íris.'
        ''
        '&eOceano e praia&r: Atum, Água-viva.'
        ''
        '&eSelva&r: Piranha e Pirarucu.'
        ''
        '&eRio&r: Truta-Arco-Íris, em rio que não seja quente.'
        ''
        'Cuidado com a piranha: ela vive em bando.'
        ''
        'Objetivo: pescar 1 Atum.'
    ); item = 'aquaculture:tuna' }
    @{ t = 'Sopa de tartaruga'; depois = 'Peixes por bioma'; opcional = $true; d = @(
        'Existem três tartarugas no mod: &eTartaruga-de-Caixa&r (pântano), &eTartaruga-da-Amazônia&r (selva) e &eTartaruga-Estrelada&r (Floresta do Crepúsculo). Qualquer uma serve na receita.'
        ''
        'Receita da &eSopa de Tartaruga&r: 1 tartaruga, 1 balde de água e 1 tigela, juntos (aperte &eR&r).'
        ''
        'Objetivo: fazer 1 Sopa de Tartaruga.'
    ); item = 'aquaculture:turtle_soup' }
    @{ t = 'Caixa e cofre'; depois = 'Sopa de tartaruga'; d = @(
        'Pescando, às vezes sai &eCaixa&r, &eCofre&r ou &eMensagem na Garrafa&r no lugar de um peixe. Abra para ver o que tem dentro.'
        ''
        '&eCaixa&r: coisas simples (pedra, terra, tábuas, couro, carvão). &eCofre&r: coisas melhores (lingotes de ferro e ouro, maçã dourada, redstone, livro, bússola, relógio, quartzo).'
        ''
        'Objetivo: pescar 1 Cofre.'
    ); item = 'aquaculture:lockbox' }
    @{ t = 'Baú do tesouro'; depois = 'Caixa e cofre'; opcional = $true; d = @(
        'O &eBaú do Tesouro&r é o mais raro dos três. Pode ter lingotes de ferro e ouro, &ediamante&r e &eesmeralda&r.'
        ''
        'Aumentar a sorte da pesca (anzol de ouro, por exemplo) ajuda a ter mais chance.'
        ''
        'Objetivo: pescar 1 Baú do Tesouro.'
    ); item = 'aquaculture:treasure_chest' }
    @{ t = 'Recompensa de Netuno'; depois = 'Caixa e cofre'; d = @(
        'A &eRecompensa de Netuno&r pode aparecer na pesca. Dentro vêm peças de &enetúnio&r: barra, ferramentas, armadura, vara, faca de corte e arco.'
        ''
        'As &eBarras de Netúnio&r também se fazem com 9 pepitas na bancada de trabalho.'
        ''
        'Objetivo: pescar 1 Recompensa de Netuno.'
    ); item = 'aquaculture:neptunes_bounty' }
    @{ t = 'Vara de netúnio'; depois = 'Recompensa de Netuno'; d = @(
        'A &eVara de Pesca de Netúnio&r tem a habilidade &eMelodia de Netuno&r: a chance de fisgar peixes aumenta.'
        ''
        'Receita: 2 Barras de Netúnio, 1 graveto e 2 linhas, no mesmo desenho das outras varas.'
        ''
        'Objetivo: fazer 1 Vara de Pesca de Netúnio.'
    ); item = 'aquaculture:neptunium_fishing_rod' }
    @{ t = 'Ferramentas de netúnio'; depois = 'Vara de netúnio'; d = @(
        'Cada peça de netúnio ganha uma habilidade. Você lê todas no texto do item.'
        ''
        '&ePicareta e pá&r: a mineração não fica lenta debaixo da água. &eEspada e machado&r: mais dano em inimigos dentro da água. &eEnxada&r: a terra arada fica úmida. &eArco&r: a flecha atravessa a água sem perder rumo. &eFaca de corte&r: mais filés por peixe.'
        ''
        'Objetivo: fazer 1 Picareta de Netúnio.'
    ); item = 'aquaculture:neptunium_pickaxe' }
    @{ t = 'Armadura de Netuno'; depois = 'Ferramentas de netúnio'; marco = $true; sacola = 'epica'; sub = 'Fim do mod'; d = @(
        'A armadura de netúnio é feita para o mar.'
        ''
        '&eCapacete&r: melhora a visão debaixo da água. &ePeitoral&r: deixa respirar debaixo da água. &eCalças&r: ficam extremamente leves debaixo da água. &eBotas&r: nadam mais rápido.'
        ''
        'Receita do peitoral: 8 Barras de Netúnio no formato de peitoral (aperte &eR&r).'
        ''
        'Objetivo: fazer 1 Peitoral de Netúnio.'
    ); item = 'aquaculture:neptunium_chestplate' }
) }
