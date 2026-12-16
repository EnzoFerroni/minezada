@{ t = 'Construção'; id = 'Casa e móveis'; g = 'Dia a dia'; era = 1; icone = 'constructionstick:diamond_stick'; sub = 'Varinhas e gadgets para construir rápido'; m = @(
    @{ t = 'Varinha de construção'; id = 'Construir > Varinha de construção'; marco = $true; item = 'constructionstick:wooden_stick'; depois = ''; sub = 'Construction Sticks'; d = @(
        'A &evarinha de construção&r coloca vários blocos de uma vez com o botão direito, usando blocos do inventário ou da outra mão.'
        ''
        'Faça a de madeira com &e3 gravetos&r em diagonal na &emesa de trabalho&r (aperte &eR&r para ver). As teclas ficam em &eControles&r, em &eConstruction Sticks&r.'
        ''
        'Objetivo: 1 varinha de madeira.'
    ); p = 'minecraft:iron_ingot'; n = 2 }
    @{ t = 'Varinhas melhores'; id = 'Construir > Varinha de diamante'; opcional = $true; item = 'constructionstick:diamond_stick'; depois = 'Varinha de construção'; sub = 'Mais blocos de uma vez'; d = @(
        'Materiais melhores colocam mais blocos e duram mais: madeira, cobre, ferro, diamante e netherita.'
        ''
        'Troque um graveto da ponta, em diagonal, por &e1 barra de ferro&r ou &e1 diamante&r (aperte &eR&r para ver). A tecla &eAlternar restrição&r muda o travamento de direção.'
        ''
        'Objetivo: 1 varinha de diamante.'
    ) }
    @{ t = 'Melhorias da varinha'; id = 'Construir > Melhorias da varinha'; opcional = $true; item = 'constructionstick:template_angel'; depois = 'Varinhas melhores'; sub = 'Mesa de ferraria'; d = @(
        'Junte um molde à varinha e ao item pedido na &emesa de ferraria&r (aperte &eR&r no molde para ver).'
        ''
        'O &emolde de anjo&r (&e4 vidros&r, &e2 barras de ouro&r e &e1 pena&r) deixa colocar blocos no ar. Troque melhorias com &eAlternar melhoria&r em &eControles&r.'
        ''
        'Objetivo: 1 molde de melhoria de anjo.'
    ) }
    @{ t = 'Gadget de construção'; id = 'Decorar 3: portas, pontes e gadgets > Gadget de construção'; marco = $true; item = 'buildinggadgets2:gadget_building'; depois = 'Varinha de construção'; sub = 'Building Gadgets'; d = @(
        'O &eDispositivo de Construção&r coloca vários blocos de uma vez com &eenergia (FE)&r. Receita: &e4 lingotes de ferro&r, &e2 diamantes&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r.'
        ''
        'Carregue em máquina de energia; use &eShift + botão direito&r para escolher o bloco, botão direito para colocar e &eShift + Y&r para configurar. O livro de prêmio explica &eGadgets&r e &eModos&r.'
        ''
        'Objetivo: 1 gadget de construção.'
    ); p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Copiar e colar'; id = 'Decorar 3: portas, pontes e gadgets > Copiar e colar'; item = 'buildinggadgets2:gadget_copy_paste'; depois = 'Gadget de construção'; d = @(
        'Copia e cola construções usando itens do seu inventário. Faça com &e4 lingotes de ferro&r, &e2 esmeraldas&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r.'
        ''
        'No modo &eCopiar&r, clique com o botão direito em um canto e &eShift + botão direito&r no oposto. No modo &eColar&r, confira a prévia e clique com o botão direito.'
        ''
        'Objetivo: 1 gadget de copiar e colar.'
    ) }
    @{ t = 'Gadget de destruição'; id = 'Decorar 3: portas, pontes e gadgets > Gadget de destruição'; opcional = $true; item = 'buildinggadgets2:gadget_destruction'; depois = 'Gadget de construção'; d = @(
        'Apaga uma área de blocos de uma vez, &csem devolver os itens&r. Receita: &e4 lingotes de ferro&r, &e2 pérolas de Ender&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r.'
        ''
        'Abra as configurações com &eShift + Y&r para ajustar a área e clique com o botão direito em um bloco. Dá para desfazer.'
        ''
        'Objetivo: 1 gadget de destruição.'
    ) }
    @{ t = 'Varinha de cobre'; item = 'constructionstick:copper_stick'; depois = 'Varinha de construção'; d = @(
        'A &eVara de Cobre&r coloca mais blocos de uma vez e dura mais do que a &eVara Pegajosa&r.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Vara de Cobre.'
    ) }
    @{ t = 'Varinha de ferro'; item = 'constructionstick:iron_stick'; depois = 'Varinha de cobre'; d = @(
        'A &eVara de Ferro&r coloca mais blocos de uma vez e dura mais do que a &eVara de Cobre&r.'
        ''
        'Depois dela vem a de diamante. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Vara de Ferro.'
    ) }
    @{ t = 'Varinha de netherita'; opcional = $true; item = 'constructionstick:netherite_stick'; depois = 'Varinhas melhores'; d = @(
        'A &eVara de Netherita&r é a versão mais resistente e com maior capacidade entre as varinhas de construção.'
        ''
        'É um projeto opcional para grandes obras quando você já tiver netherita. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Vara de Netherita.'
    ) }
) }
