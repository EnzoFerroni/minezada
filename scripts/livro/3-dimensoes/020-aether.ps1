@{ t = 'Aether'; g = 'Dimensões'; icone = 'aether:ambrosium_shard'; sub = 'Ilhas no céu, três masmorras e um chefe final'; m = @(
    @{ t = 'O que é o Aether'; marco = $true; sub = 'Comece por aqui'; d = @(
        '{image:aether:textures/item/materials/zanite_gemstone.png width:32 height:32 align:center}'
        'O &eAether&r é um mundo de &eilhas flutuantes&r sobre as nuvens, com bichos mansos, ferramentas e armaduras próprias e três masmorras com chefes.'
        ''
        'Aqui tudo está no alto. Os minérios têm nomes novos: ambrosium, zanite e gravitite.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Chegar no Aether'; depois = 'O que é o Aether'; d = @(
        'Faça uma moldura de &eglowstone&r no formato do portal do Nether e jogue um &ebalde de água&r dentro dela.'
        ''
        '&cCuidado:&r cair da beira de uma ilha leva de volta ao mundo normal, de bem alto. Ande agachado (&eShift&r) perto das bordas.'
        ''
        'Objetivo: entrar no Aether.'
    ); dim = 'aether:the_aether' }
    @{ t = 'Livro do saber'; depois = 'Chegar no Aether'; opcional = $true; sub = 'Tutorial do mod'; d = @(
        '{image:aether:textures/item/miscellaneous/book_of_lore.png width:32 height:32 align:center}'
        'O &eBook of Lore&r explica cada item e bloco do Aether em detalhe. Segure o livro e clique com o botão direito para abrir, depois escolha um item para ler sobre ele.'
        ''
        'Para fazer outro: aperte &eR&r no livro no JEI.'
        ''
        'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
    ); p = 'aether:book_of_lore' }
    @{ t = 'Ferramentas do céu'; depois = 'Chegar no Aether'; d = @(
        'Ferramentas normais rendem pouco aqui. Faça as do Aether: primeiro as de &eskyroot&r (a madeira do céu) e depois as de &eholystone&r (a pedra do céu).'
        ''
        'A Skyroot Pickaxe &edobra&r o que cai de holystone e de ambrosium. A Holystone Pickaxe também solta fragmentos de ambrosium ao quebrar.'
        ''
        'Aperte &eR&r na picareta no JEI para ver o que ela leva.'
        ''
        'Objetivo: fazer a picareta de holystone.'
    ); item = 'aether:holystone_pickaxe' }
    @{ t = 'Ambrosium'; depois = 'Ferramentas do céu'; d = @(
        '{image:aether:textures/item/materials/ambrosium_shard.png width:32 height:32 align:center}'
        'O &eAmbrosium Shard&r vem do &eAmbrosium Ore&r, o minério mais comum do Aether. Quebre com picareta de skyroot para dobrar o que cai.'
        ''
        'É o &acarvão&r do Aether: serve de combustível e de ingrediente. Comido, &acura&r um pouco de vida.'
        ''
        'Objetivo: 8 fragmentos de ambrosium.'
    ); item = 'aether:ambrosium_shard'; q = 8 }
    @{ t = 'Zanite'; depois = 'Ferramentas do céu'; d = @(
        'A &eZanite Gemstone&r é o ferro do Aether: serve para ferramentas, armadura, anéis e pingentes. Ela cai do &eZanite Ore&r, que é mais raro.'
        ''
        'Ferramentas de zanite ficam &amais rápidas&r quanto mais gastas, mas voltam a ficar lentas depois de consertadas.'
        ''
        'Objetivo: 3 gemas de zanite.'
    ); item = 'aether:zanite_gemstone'; q = 3 }
    @{ t = 'Altar'; depois = @('Ambrosium', 'Zanite'); marco = $true; sub = 'Encantar e consertar'; d = @(
        'O &eAltar&r encanta itens e conserta armaduras. Ele funciona com fragmentos de ambrosium como combustível.'
        ''
        'Faça com holystone e uma gema de zanite. Aperte &eR&r no altar no JEI para ver o formato.'
        ''
        'Objetivo: fazer o altar.'
    ); item = 'aether:altar' }
    @{ t = 'Gravitite'; depois = 'Altar'; d = @(
        'O &eGravitite Ore&r é o minério mais raro do Aether e flutua para cima quando não tem nada em cima dele.'
        ''
        'Ponha o minério no altar, com ambrosium de combustível, para fazer o &eEnchanted Gravitite&r. Com ele se faz o set de gravitite, que dá um &apulo extra alto&r quando você veste o set completo.'
        ''
        'Objetivo: 1 gravitite encantada.'
    ); item = 'aether:enchanted_gravitite' }
    @{ t = 'Gelo nos acessórios'; depois = 'Altar'; opcional = $true; d = @(
        'O &eFreezer&r usa &eicestone&r como combustível. Dentro dele, um anel ou pingente de ferro ou de ouro vira um de &egelo&r.'
        ''
        'Quem usa o &eIce Ring&r ou o &eIce Pendant&r congela a água e a lava onde pisa.'
        ''
        'Objetivo: criar um acessório de gelo.'
    ); conquista = 'aether:ice_accessory' }
    @{ t = 'Bichos do céu'; depois = 'Ferramentas do céu'; marco = $true; sub = 'Mansos e perigosos'; d = @(
        'As &emoas&r são aves grandes do Aether. Elas pulam várias vezes no ar e viram &amontaria&r.'
        ''
        'Quanto mais pulos a moa dá, mais rara ela é: a azul dá 3, a branca 4 e a preta 8.'
        ''
        'Objetivo: olhar uma moa.'
    ); olhaBicho = 'aether:moa' }
    @{ t = 'Ovo de moa'; depois = 'Bichos do céu'; d = @(
        'As moas botam &eovos&r. Há ovo azul, branco (sai de baús da masmorra de prata) e preto.'
        ''
        'Ponha o ovo na &eincubadora&r, que usa &eAmbrosium Torch&r de combustível. Demora um pouco. Aperte &eR&r na incubadora no JEI para ver o que ela leva.'
        ''
        'O filhote nasce com fome: dê uma &eAechor Petal&r (a pétala da Aechor Plant). Depois ponha uma &esela&r (saddle) nele para montar.'
        ''
        'Objetivo: chocar uma moa.'
    ); conquista = 'aether:incubate_moa' }
    @{ t = 'Voar de moa preta'; depois = 'Ovo de moa'; opcional = $true; d = @(
        'A &emoa preta&r é a mais rara e a que dá mais pulos no ar (8).'
        ''
        'Você precisa do ovo preto, que é raro. Choque como o ovo comum e monte nela com uma sela.'
        ''
        'Objetivo: montar em uma moa preta.'
    ); conquista = 'aether:black_moa' }
    @{ t = 'Porco voador'; depois = 'Bichos do céu'; opcional = $true; d = @(
        'O &ePhyg&r é um porco com asas. Coloque uma &esela&r (saddle) nele com o botão direito e monte.'
        ''
        'Objetivo: montar em um phyg.'
    ); conquista = 'aether:mount_phyg' }
    @{ t = 'Cockatrice'; depois = 'Bichos do céu'; d = @(
        '&cPerigo:&r a &eCockatrice&r é uma ave hostil do Aether. Olhe de longe, atrás de um bloco, e só chegue perto com escudo e armadura.'
        ''
        'Objetivo: olhar uma cockatrice.'
    ); olhaBicho = 'aether:cockatrice' }
    @{ t = 'Nuvem azul'; depois = 'Bichos do céu'; opcional = $true; d = @(
        'A &eBlue Aercloud&r é uma nuvem azul bem perto do chão. Quem pula nela é lançado para o alto: é o jeito mais rápido de chegar em ilhas altas.'
        ''
        'Objetivo: olhar uma nuvem azul.'
    ); observa = 'aether:blue_aercloud' }
    @{ t = 'Masmorra de bronze'; depois = 'Gravitite'; marco = $true; sub = 'Primeira masmorra'; d = @(
        'A &eBronze Dungeon&r é feita de pedra cinza esculpida (Carved Stone). O chefe é o &eSlider&r.'
        ''
        '&cCuidado:&r as salas têm armadilhas. Leve armadura boa, comida e uma picareta.'
        ''
        'Objetivo: entrar na masmorra de bronze.'
    ); estrutura = 'aether:bronze_dungeon' }
    @{ t = 'Slider'; depois = 'Masmorra de bronze'; forma = 'diamond'; d = @(
        'O &eSlider&r é um bloco gigante que desliza pela sala. Ele só leva dano de &epicareta&r: use a melhor que tiver.'
        ''
        'Saia do caminho quando ele avançar. Ele deixa cair a &eBronze Dungeon Key&r. Use a chave no &eTreasure Chest&r que aparece depois da luta.'
        ''
        'Objetivo: derrotar o Slider.'
    ); mata = 'aether:slider' }
    @{ t = 'Martelo dos deuses'; depois = 'Slider'; opcional = $true; d = @(
        'O &eHammer of Kingbdogz&r pode sair do baú da masmorra de bronze. Ele atira projéteis pesados nos bichos.'
        ''
        'Objetivo: ter o martelo.'
    ); item = 'aether:hammer_of_kingbdogz' }
    @{ t = 'Masmorra de prata'; depois = 'Slider'; marco = $true; sub = 'A Rainha Valquíria'; d = @(
        'A &eSilver Dungeon&r é feita de &eAngelic Stone&r e flutua acima do terreno. Dentro moram as &evalquírias&r.'
        ''
        'Vá com armadura boa e escudo. O desafio é longo: leve comida e poções de cura.'
        ''
        'Objetivo: entrar na masmorra de prata.'
    ); estrutura = 'aether:silver_dungeon' }
    @{ t = 'Rainha Valquíria'; depois = 'Masmorra de prata'; forma = 'diamond'; d = @(
        'No fim do templo espera a &eValkyrie Queen&r. Quando ela cair, o Treasure Chest abre com a chave que ela deixa.'
        ''
        'O baú pode ter a &eRegeneration Stone&r (cura quem usa), armas e outros tesouros.'
        ''
        'Objetivo: derrotar a Rainha Valquíria.'
    ); mata = 'aether:valkyrie_queen' }
    @{ t = 'Masmorra de ouro'; depois = 'Rainha Valquíria'; marco = $true; sub = 'O chefe final do Aether'; d = @(
        'A &eGold Dungeon&r fica em uma ilha. O interior é de &eHellfire Stone&r, que só quebra depois que o chefe morre. O chefe é o &eSun Spirit&r.'
        ''
        '&cCuidado:&r leve armadura boa, comida e poções. Esta é a masmorra mais difícil.'
        ''
        'Objetivo: entrar na masmorra de ouro.'
    ); estrutura = 'aether:gold_dungeon' }
    @{ t = 'Espírito do Sol'; depois = 'Masmorra de ouro'; forma = 'diamond'; d = @(
        'O &eSun Spirit&r é o chefe final do Aether e solta fogo em você. Ele só leva dano quando está &acongelado&r: o jogo avisa na tela quando for a hora de bater.'
        ''
        'No baú do fim ficam a &ePhoenix Armor&r e o &eEnchanted Gravitite&r.'
        ''
        'Objetivo: derrotar o Espírito do Sol.'
    ); mata = 'aether:sun_spirit' }
    @{ t = 'Dormir no céu'; depois = 'Espírito do Sol'; d = @(
        'Faça uma &eSkyroot Bed&r (lã mais tábuas de skyroot; aperte &eR&r no item no JEI). Ela só pula a noite se você dormir de noite.'
        ''
        'De dia, ela só marca o seu ponto de volta no Aether. Não dá para dormir com monstro por perto.'
        ''
        'Objetivo: dormir no Aether.'
    ); conquista = 'aether:aether_sleep' }
    @{ t = 'Armadura de fênix'; depois = 'Espírito do Sol'; opcional = $true; d = @(
        'A &ePhoenix Armor&r vem do baú da masmorra de ouro. Com as 5 peças, você fica &aresistente ao fogo&r e nada na lava.'
        ''
        '&cCuidado:&r em contato com a água, a armadura vira obsidiana.'
        ''
        'Objetivo: conseguir a armadura de fênix.'
    ); conquista = 'aether:phoenix_armor' }
    @{ t = 'Vila do Aether'; depois = 'Ferramentas do céu'; opcional = $true; sub = 'Aether Villages'; d = @(
        'Pelas ilhas do Aether tem uma &ecidadela&r grande, com moradores e baús.'
        ''
        'Objetivo: achar a cidadela do Aether.'
    ); estrutura = 'aether_villages:olympic_citadel' }
    @{ t = 'Armadura de Moa'; depois = 'O que é o Aether'; opcional = $true; sub = 'Protect Your Moa'; d = @(
        'O seu &eMoa&r pode usar armadura. Ela vai de couro até Gravitita.'
        ''
        'Objetivo: fazer 1 armadura de Moa de ferro.'
    ); item = 'aether_protect_your_moa:iron_moa_armor' }
    @{ t = 'Luvas do crepúsculo'; depois = 'Armadura de Moa'; opcional = $true; sub = 'Umbral Skies'; d = @(
        'O &eUmbral Skies&r faz luvas do Aether com materiais da &eTwilight Forest&r.'
        ''
        'Objetivo: fazer 1 par de luvas de Ironwood.'
    ); item = 'umbral_skies:ironwood_gloves' }
) }
