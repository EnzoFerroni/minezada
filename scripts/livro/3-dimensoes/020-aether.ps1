@{ t = 'Aether'; g = 'Dimensões'; icone = 'aether:ambrosium_shard'; sub = 'Ilhas no céu, três masmorras e um chefe final'; m = @(
    @{ t = 'O que é o Aether'; marco = $true; sub = 'Comece por aqui'; d = @(
        '{image:aether:textures/item/materials/zanite_gemstone.png width:32 height:32 align:center}'
        'O &eAether&r é um mundo de &eilhas flutuantes&r sobre as nuvens, com bichos mansos, ferramentas e armaduras próprias e três masmorras com chefes.'
        ''
        'Aqui tudo está no alto. Os minérios têm nomes novos: &eAmbrósio&r, &eZanita&r e &eGravitita&r.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Chegar no Aether'; depois = 'O que é o Aether'; d = @(
        'Faça uma moldura de &eglowstone&r no formato do portal do Nether e jogue um &ebalde de água&r dentro dela. O portal acende e leva você ao Aether.'
        ''
        '&cCuidado:&r as ilhas flutuam sobre o vazio. Ande agachado (&eShift&r) perto das bordas para não cair.'
        ''
        'Objetivo: entrar no Aether.'
    ); dim = 'aether:the_aether' }
    @{ t = 'Livro do saber'; depois = 'Chegar no Aether'; opcional = $true; sub = 'Tutorial do mod'; d = @(
        '{image:aether:textures/item/miscellaneous/book_of_lore.png width:32 height:32 align:center}'
        'O &eLivro de Lore&r descreve cada item e bloco do Aether em detalhe. Use o livro para ler sobre o que você achar.'
        ''
        'Para fazer outro: aperte &eR&r no livro no JEI.'
        ''
        'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
    ); p = 'aether:book_of_lore' }
    @{ t = 'Ferramentas do céu'; depois = 'Chegar no Aether'; d = @(
        'As ferramentas do Aether são feitas de &eskyroot&r (a madeira do céu) e de &ePedra Sagrada&r (a pedra do céu).'
        ''
        'A &ePicareta de Skyroot&r &edobra&r o que cai da Pedra Sagrada e do Minério de Ambrósio. A &ePicareta de Pedra Sagrada&r minera Zanita e solta Fragmentos de Ambrósio de vez em quando.'
        ''
        'Aperte &eR&r na picareta no JEI para ver o que ela leva.'
        ''
        'Objetivo: fazer a Picareta de Pedra Sagrada.'
    ); item = 'aether:holystone_pickaxe' }
    @{ t = 'Ambrosium'; depois = 'Ferramentas do céu'; d = @(
        '{image:aether:textures/item/materials/ambrosium_shard.png width:32 height:32 align:center}'
        'O &eFragmento de Ambrósio&r vem do &eMinério de Ambrósio&r, o minério mais comum do Aether. Quebre com a picareta de skyroot para dobrar o que cai.'
        ''
        'É o &acarvão&r do Aether: serve de combustível no Altar e na Incubadora. Comido, &acura&r um pouco de vida.'
        ''
        'Objetivo: 8 Fragmentos de Ambrósio.'
    ); item = 'aether:ambrosium_shard'; q = 8 }
    @{ t = 'Zanite'; depois = 'Ferramentas do céu'; d = @(
        'A &eGema de Zanita&r é o ferro do Aether: vira ferramentas e armadura. Ela cai do &eMinério de Zanita&r, que é incomum e quebra com ferramenta de pedra.'
        ''
        'A Picareta de Zanita fica &amais rápida&r quanto mais gasta, mas volta a ficar lenta depois de consertada.'
        ''
        'Objetivo: 3 Gemas de Zanita.'
    ); item = 'aether:zanite_gemstone'; q = 3 }
    @{ t = 'Altar'; depois = @('Ambrosium', 'Zanite'); marco = $true; sub = 'Encantar e consertar'; d = @(
        'O &eAltar&r encanta itens e conserta armaduras. Ele funciona com Fragmentos de Ambrósio como combustível.'
        ''
        'Aperte &eR&r no Altar no JEI para ver o que ele leva.'
        ''
        'Objetivo: fazer o altar.'
    ); item = 'aether:altar' }
    @{ t = 'Gravitite'; depois = 'Altar'; d = @(
        'O &eMinério de Gravitita&r é o minério mais raro do Aether e &esobe&r quando não tem nada em cima dele.'
        ''
        'Ponha o minério no Altar, com Ambrósio de combustível, para fazer a &eGravitita Encantada&r. Dela saem as ferramentas e armaduras de Gravitita.'
        ''
        'Objetivo: 1 Gravitita Encantada.'
    ); item = 'aether:enchanted_gravitite' }
    @{ t = 'Gelo nos acessórios'; depois = 'Altar'; opcional = $true; d = @(
        'O &eCongelador&r usa &ePedra de Gelo&r como combustível e congela itens como aernuvens e baldes de água.'
        ''
        'Quem usa o &eAnel de Gelo&r ou o &ePingente de Gelo&r congela a água e a lava onde pisa. Aperte &eR&r no anel no JEI para ver como se faz.'
        ''
        'Objetivo: fazer um acessório de gelo.'
    ); conquista = 'aether:ice_accessory' }
    @{ t = 'Bichos do céu'; depois = 'Ferramentas do céu'; marco = $true; sub = 'Mansos e perigosos'; d = @(
        'As &emoas&r são aves grandes do Aether. Elas pulam várias vezes no ar e, com uma &esela&r, viram &amontaria&r.'
        ''
        'Quanto mais pulos a moa dá, mais rara ela é: a azul dá 3, a branca 4 e a preta 8.'
        ''
        'Objetivo: olhar uma moa.'
    ); olhaBicho = 'aether:moa' }
    @{ t = 'Ovo de moa'; depois = 'Bichos do céu'; d = @(
        'As moas botam &eovos&r: azul, branco e preto.'
        ''
        'Ponha o ovo na &eIncubadora&r, que usa &eTocha de Ambrósio&r de combustível. Demora um pouco. Aperte &eR&r na Incubadora no JEI para ver o que ela leva.'
        ''
        'O filhote come &ePétala de Aechor&r, a pétala da Planta Aechor. Depois ponha uma &esela&r nele para montar.'
        ''
        'Objetivo: incubar uma moa.'
    ); conquista = 'aether:incubate_moa' }
    @{ t = 'Voar de moa preta'; depois = 'Ovo de moa'; opcional = $true; d = @(
        'A &emoa preta&r é a mais rara e a que dá mais pulos no ar (8).'
        ''
        'Você precisa do &eOvo de Moa Preto&r, que é raro. Incube como o ovo comum e monte nela com uma sela.'
        ''
        'Objetivo: montar em uma moa preta.'
    ); conquista = 'aether:black_moa' }
    @{ t = 'Porco voador'; depois = 'Bichos do céu'; opcional = $true; d = @(
        'O &ePhyg&r é um porco com asas. Coloque uma &esela&r nele com o botão direito e monte.'
        ''
        'Objetivo: montar em um phyg.'
    ); conquista = 'aether:mount_phyg' }
    @{ t = 'Cockatrice'; depois = 'Bichos do céu'; d = @(
        '&cPerigo:&r a &eCocatriz&r é uma ave hostil do Aether e atira em você. Olhe de longe, atrás de um bloco, e só chegue perto com escudo e armadura.'
        ''
        'Objetivo: olhar uma cocatriz.'
    ); olhaBicho = 'aether:cockatrice' }
    @{ t = 'Nuvem azul'; depois = 'Bichos do céu'; opcional = $true; d = @(
        'A &eAernuvem Azul&r é uma nuvem azul pálida perto do chão. Ela é muito elástica e ajuda a alcançar lugares altos.'
        ''
        'Objetivo: olhar uma Aernuvem Azul.'
    ); observa = 'aether:blue_aercloud' }
    @{ t = 'Vila do Aether'; depois = 'Bichos do céu'; opcional = $true; sub = 'Aether Villages'; d = @(
        'O addon Aether Villages põe uma &ecidadela&r grande, com moradores e baús, nas ilhas do Aether.'
        ''
        'Objetivo: achar a cidadela do Aether.'
    ); estrutura = 'aether_villages:olympic_citadel' }
    @{ t = 'Masmorra de bronze'; depois = 'Gravitite'; marco = $true; sub = 'Primeira masmorra'; d = @(
        'A &eMasmorra de Bronze&r é a primeira do Aether. O chefe é o &eSlider&r.'
        ''
        '&cCuidado:&r as salas têm armadilhas. Leve armadura boa, comida e uma picareta.'
        ''
        'Objetivo: entrar na masmorra de bronze.'
    ); estrutura = 'aether:bronze_dungeon' }
    @{ t = 'Slider'; depois = 'Masmorra de bronze'; forma = 'diamond'; d = @(
        'O &eSlider&r é um bloco gigante que desliza pela sala. Se você bater com o item errado, o jogo avisa: troque de ferramenta.'
        ''
        'Saia do caminho quando ele avançar. Ele solta a &eChave de Bronze&r. Use a chave no &eBaú do Tesouro&r da masmorra.'
        ''
        'Objetivo: derrotar o Slider.'
    ); mata = 'aether:slider' }
    @{ t = 'Martelo dos deuses'; depois = 'Slider'; opcional = $true; d = @(
        'O &eMartelo de Kingbdogz&r pode ser achado na Masmorra de Bronze. Ele atira projéteis pesados nos bichos.'
        ''
        'Objetivo: ter o martelo.'
    ); item = 'aether:hammer_of_kingbdogz' }
    @{ t = 'Masmorra de prata'; depois = 'Slider'; marco = $true; sub = 'A Rainha Valquíria'; d = @(
        'A &eMasmorra de Prata&r fica depois da de bronze. Antes, pegue a &eLança de Valquíria&r na Masmorra de Bronze.'
        ''
        'Vá com armadura boa e escudo. O desafio é longo: leve comida e poções de cura.'
        ''
        'Objetivo: entrar na masmorra de prata.'
    ); estrutura = 'aether:silver_dungeon' }
    @{ t = 'Rainha Valquíria'; depois = 'Masmorra de prata'; forma = 'diamond'; d = @(
        'No fim da masmorra espera a &eRainha Valquíria&r. Quando ela cair, deixa a &eChave de Prata&r, que abre o Baú do Tesouro.'
        ''
        'A masmorra tem a &ePedra de Regeneração&r, que cura quem a usa, e equipamento de Valquíria.'
        ''
        'Objetivo: derrotar a Rainha Valquíria.'
    ); mata = 'aether:valkyrie_queen' }
    @{ t = 'Masmorra de ouro'; depois = 'Rainha Valquíria'; marco = $true; sub = 'O chefe final do Aether'; d = @(
        'A &eMasmorra de Ouro&r é a última do Aether. O chefe é o &eEspírito do Sol&r.'
        ''
        '&cCuidado:&r leve armadura boa, comida e poções. Esta é a masmorra mais difícil.'
        ''
        'Objetivo: entrar na masmorra de ouro.'
    ); estrutura = 'aether:gold_dungeon' }
    @{ t = 'Espírito do Sol'; depois = 'Masmorra de ouro'; forma = 'diamond'; d = @(
        'O &eEspírito do Sol&r é o chefe final do Aether e atira cristais de fogo e de gelo. Ele só leva dano quando está &acongelado&r: o jogo avisa na tela quando for a hora de bater.'
        ''
        'Ele solta a &eChave de Ouro&r e o &eAltar do Sol&r, que controla a hora do dia. Na masmorra há peças da Armadura de Fênix.'
        ''
        'Objetivo: derrotar o Espírito do Sol.'
    ); mata = 'aether:sun_spirit' }
    @{ t = 'Dormir no céu'; depois = 'Espírito do Sol'; d = @(
        'Enquanto o Espírito do Sol vive, o Aether fica em dia eterno. Depois da luta, a noite volta.'
        ''
        'A &eCama de Skyroot&r (lã e tábuas de skyroot; aperte &eR&r no item no JEI) só pula a noite se você dormir de noite. De dia, ela só marca o seu ponto de volta. Não dá para dormir com monstro por perto.'
        ''
        'Objetivo: dormir no Aether.'
    ); conquista = 'aether:aether_sleep' }
    @{ t = 'Armadura de fênix'; depois = 'Espírito do Sol'; opcional = $true; d = @(
        'A &eArmadura de Fênix&r vem da Masmorra de Ouro. Com o conjunto completo, você fica &aresistente ao fogo&r e nada na lava.'
        ''
        '&cCuidado:&r ficar na água por tempo suficiente transforma a armadura em obsidiana.'
        ''
        'Objetivo: conseguir a armadura de fênix.'
    ); conquista = 'aether:phoenix_armor' }
    @{ t = 'Armadura de Moa'; depois = 'Ovo de moa'; opcional = $true; sub = 'Protect Your Moa'; d = @(
        'O addon &eProtect Your Moa&r deixa a sua moa usar armadura. Ela vai de couro até Gravitita.'
        ''
        'Aperte &eR&r na armadura no JEI para ver o que ela leva.'
        ''
        'Objetivo: fazer 1 Armadura de Ferro para Moas.'
    ); item = 'aether_protect_your_moa:iron_moa_armor' }
    @{ t = 'Moa de gravitita'; depois = 'Armadura de Moa'; opcional = $true; sub = 'Protect Your Moa'; d = @(
        'A &eArmadura de Gravitita para Moas&r protege e ainda &eaumenta os pulos&r que a moa consegue dar.'
        ''
        'Objetivo: fazer 1 Armadura de Gravitita para Moas.'
    ); item = 'aether_protect_your_moa:gravitite_moa_armor' }
    @{ t = 'Luvas do crepúsculo'; depois = 'Altar'; opcional = $true; sub = 'Umbral Skies'; d = @(
        'O addon &eUmbral Skies&r liga o Aether à &eTwilight Forest&r. Ele cria luvas, acessórios das armaduras da Twilight Forest.'
        ''
        'Aperte &eR&r nas Luvas de Madeira de Ferro no JEI para ver o que elas levam.'
        ''
        'Objetivo: fazer 1 par de Luvas de Madeira de Ferro.'
    ); item = 'umbral_skies:ironwood_gloves' }
    @{ t = 'Luvas de Steeleaf'; depois = 'Luvas do crepúsculo'; opcional = $true; sub = 'Umbral Skies'; d = @(
        'As &eLuvas de Folha de Aço&r são o acessório do conjunto de Steeleaf, outra armadura da Twilight Forest.'
        ''
        'Objetivo: fazer 1 par de Luvas de Folha de Aço.'
    ); item = 'umbral_skies:steeleaf_gloves' }
    @{ t = 'Troféu do Slider'; depois = 'Slider'; opcional = $true; sub = 'Umbral Skies'; d = @(
        'O &eUmbral Skies&r cria troféus de enfeite dos chefes do Aether. O &eTroféu do Slider&r é o do Slider.'
        ''
        'Aperte &eR&r ou &eU&r no troféu no JEI para ver como conseguir.'
        ''
        'Objetivo: ter 1 Troféu do Slider.'
    ); item = 'umbral_skies:slider_trophy' }
) }
