@{ t = 'Decorar 3: portas, pontes e gadgets'; g = 'Começo'; icone = 'mcwdoors:oak_cottage_door'; sub = 'Portas, pontes e ferramentas de construção'; m = @(
    @{ t = 'Porta nova'; marco = $true; sub = 'Macaw''s Doors'; d = @(
        'O &eMacaw''s Doors&r tem portas de vários estilos, de várias madeiras. Cada porta usa uma &eestampa&r.'
        ''
        'Faça a &ePorta de Chalé com Estampa&r na &emesa de trabalho&r: &e4 papéis&r em cruz com &e1 porta de abeto&r no meio. Rende 4.'
        ''
        'Depois: &e1 tábua de carvalho&r em cima, &e1 estampa&r no meio e &e1 tábua&r embaixo. Pronto, uma &ePorta de Chalé de Carvalho&r.'
        ''
        'Objetivo: 1 porta de casa de campo.'
    ); item = 'mcwdoors:oak_cottage_door' }
    @{ t = 'Porta de celeiro'; depois = 'Porta nova'; d = @(
        'A &ePorta de Celeiro de Carvalho&r é larga e rústica.'
        ''
        'Na &emesa de trabalho&r: &e2 gravetos&r em cima e &e4 tábuas de carvalho&r embaixo. Rende 2.'
        ''
        'Objetivo: 1 porta de celeiro.'
    ); item = 'mcwdoors:oak_barn_door' }
    @{ t = 'Porta japonesa'; depois = 'Porta nova'; d = @(
        'A &ePorta Shoji de Carvalho&r imita as portas de papel do Japão.'
        ''
        'Na &emesa de trabalho&r: &e4 papéis&r em cima e &e2 tábuas de carvalho&r embaixo. Rende 3.'
        ''
        'Objetivo: 1 porta japonesa.'
    ); item = 'mcwdoors:oak_japanese_door' }
    @{ t = 'Porta moderna'; depois = 'Porta nova'; d = @(
        'A &ePorta Moderna de Carvalho&r tem vidro.'
        ''
        'Na &emesa de trabalho&r: &e4 tábuas de carvalho&r e &e2 vidraças&r. Rende 3. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 porta moderna.'
    ); item = 'mcwdoors:oak_modern_door' }
    @{ t = 'Porta de vidro'; depois = 'Porta de celeiro'; opcional = $true; d = @(
        'A &ePorta de Celeiro Envidraçada de Carvalho&r deixa a luz passar.'
        ''
        'Na &emesa de trabalho&r: &e2 vidraças&r em cima e &e4 tábuas de carvalho&r embaixo. Rende 3.'
        ''
        'Objetivo: 1 porta de vidro.'
    ); item = 'mcwdoors:oak_barn_glass_door' }
    @{ t = 'Porta de praia'; depois = 'Porta nova'; opcional = $true; d = @(
        'A &ePorta de Praia de Carvalho&r é leve, para casa de praia.'
        ''
        'Faça a &ePorta de Praia com Estampa&r como a estampa de chalé, mas com &e1 porta da selva&r no meio de &e4 papéis&r.'
        ''
        'Depois: &e1 tábua&r, &e1 estampa&r e &e1 tábua&r em coluna.'
        ''
        'Objetivo: 1 porta de praia.'
    ); item = 'mcwdoors:oak_beach_door' }
    @{ t = 'Porta de papel'; depois = 'Porta japonesa'; opcional = $true; d = @(
        'A &ePorta de Papel de Carvalho&r é outra porta no estilo japonês.'
        ''
        'Faça a &ePorta de Papel com Estampa&r: &e4 papéis&r em cruz com &e1 porta de bétula&r no meio. Depois: &e1 tábua&r, &e1 estampa&r e &e1 tábua&r em coluna.'
        ''
        'Objetivo: 1 porta de papel.'
    ); item = 'mcwdoors:oak_paper_door' }
    @{ t = 'Porta de quatro painéis'; depois = 'Porta nova'; opcional = $true; d = @(
        'A &ePorta de Quatro Painéis de Carvalho&r é clássica.'
        ''
        'Faça a &ePorta de Quatro Painéis com Estampa&r: &e4 papéis&r em cruz com &e1 porta de carvalho escuro&r no meio. Depois: &e1 tábua&r, &e1 estampa&r e &e1 tábua&r em coluna.'
        ''
        'Objetivo: 1 porta de quatro painéis.'
    ); item = 'mcwdoors:oak_four_panel_door' }
    @{ t = 'Porta escura'; depois = 'Porta moderna'; opcional = $true; d = @(
        'A &ePorta Moderna de Carvalho Escuro&r é a moderna em outra madeira.'
        ''
        'Na &emesa de trabalho&r: &e4 tábuas de carvalho escuro&r e &e2 vidraças&r. Rende 3.'
        ''
        'Objetivo: 1 porta escura.'
    ); item = 'mcwdoors:dark_oak_modern_door' }
    @{ t = 'Ponte'; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Macaw''s Bridges'; d = @(
        'O &eMacaw''s Bridges&r tem pontes de corda, de madeira, de pedra e de ferro. Pontes de corda e de madeira também têm a versão em escada.'
        ''
        'Na &emesa de trabalho&r: &e2 linhas&r nos cantos de cima e &e3 lajes de carvalho&r embaixo. Rende 4 &ePontes de Corda de Carvalho&r.'
        ''
        'Objetivo: 8 pontes de corda.'
    ); item = 'mcwbridges:rope_oak_bridge'; q = 8 }
    @{ t = 'Ponte de tronco'; depois = 'Ponte'; d = @(
        'A &ePonte de Carvalho&r é de madeira, com corrimão de cerca.'
        ''
        'Na &emesa de trabalho&r: &e2 cercas de carvalho&r nos cantos de cima e &e3 lajes de carvalho&r embaixo. Rende 4.'
        ''
        'Objetivo: 1 ponte de tronco.'
    ); item = 'mcwbridges:oak_log_bridge_middle' }
    @{ t = 'Ponte de pedra'; depois = 'Ponte'; d = @(
        'A &ePonte de Tijolos de Pedra&r é mais firme.'
        ''
        'Ponha &e1 tijolo de pedra&r no &ecortador de pedras&r e pegue a ponte. Ou, na mesa de trabalho: &e2 muros de tijolos de pedra&r em cima e &e3 lajes de tijolos de pedra&r embaixo.'
        ''
        'Objetivo: 1 ponte de pedra.'
    ); item = 'mcwbridges:stone_brick_bridge' }
    @{ t = 'Pilar de ponte'; depois = 'Ponte de pedra'; d = @(
        'O &eSuporte de Ponte de Pedra&r segura a ponte por baixo.'
        ''
        'Ponha &e1 tijolo de pedra&r no &ecortador de pedras&r. Ou, na mesa de trabalho: &e1 muro de tijolos de pedra&r no meio, com &e1 tijolo de pedra&r de cada lado.'
        ''
        'Objetivo: 1 pilar de ponte.'
    ); item = 'mcwbridges:stone_bridge_pier' }
    @{ t = 'Escada de ponte'; depois = 'Ponte de pedra'; d = @(
        'As &eEscadas de Ponte de Tijolos de Pedra&r ligam a ponte ao chão.'
        ''
        'Ponha &e1 tijolo de pedra&r no &ecortador de pedras&r. Ou, na mesa de trabalho, faça em forma de escada com &e6 pontes de tijolos de pedra&r.'
        ''
        'Objetivo: 1 escada de ponte.'
    ); item = 'mcwbridges:stone_brick_bridge_stair' }
    @{ t = 'Ponte de ferro'; depois = 'Ponte'; opcional = $true; d = @(
        'A &ePonte de Ferro&r é reforçada.'
        ''
        'Na &emesa de trabalho&r: &e4 pepitas de ferro&r e &e3 lingotes de ferro&r. Rende 1. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 ponte de ferro.'
    ); item = 'mcwbridges:iron_bridge' }
    @{ t = 'Ponte de vidro'; depois = 'Ponte'; opcional = $true; d = @(
        'A &ePonte de Vidro&r deixa ver por baixo.'
        ''
        'Na &emesa de trabalho&r: &e2 vidraças&r nos cantos de cima e &e3 vidros&r embaixo. Rende 4.'
        ''
        'Objetivo: 1 ponte de vidro.'
    ); item = 'mcwbridges:glass_bridge' }
    @{ t = 'Ponte de trilho'; depois = 'Ponte'; opcional = $true; d = @(
        'A &ePonte de Corrimão de Carvalho&r tem corrimão dos dois lados.'
        ''
        'Na &emesa de trabalho&r: &e4 cercas de carvalho&r e &e1 laje de carvalho&r. Rende 4. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 ponte de trilho.'
    ); item = 'mcwbridges:oak_rail_bridge' }
    @{ t = 'Ponte de tijolos'; depois = 'Ponte de pedra'; opcional = $true; d = @(
        'A &ePonte de Tijolos&r usa tijolos comuns.'
        ''
        'Na &emesa de trabalho&r: &e2 muros de tijolos&r nos cantos de cima e &e3 lajes de tijolos&r embaixo. Rende 4.'
        ''
        'Objetivo: 1 ponte de tijolos.'
    ); item = 'mcwbridges:brick_bridge' }
    @{ t = 'Gadget de construção'; marco = $true; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Building Gadgets'; d = @(
        'O &eDispositivo de Construção&r coloca vários blocos de uma vez. Ele precisa de &eenergia (FE)&r: o tooltip mostra &eEnergia: x/y&r.'
        ''
        'Na &emesa de trabalho&r: &e4 lingotes de ferro&r, &e2 diamantes&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Para usar: carregue com uma máquina de energia, &eShift + botão direito&r em um bloco para escolher o que construir, e botão direito para colocar. O jogo avisa &eGadget sem energia!&r se faltar. Segure &eShift + Y&r para abrir as configurações.'
        ''
        'Objetivo: 1 gadget de construção.'
    ); item = 'buildinggadgets2:gadget_building' }
    @{ t = 'Livro dos gadgets'; depois = 'Gadget de construção'; opcional = $true; sub = 'Tutorial do Building Gadgets'; d = @(
        'O livro tem os capítulos &eGadgets&r, &eModos&r, &eMecânicas&r e &eModelos&r.'
        ''
        'Pegue o livro como prêmio desta missão e clique nele com o botão direito para abrir.'
        ''
        'Clique em &aConcluir&r e pegue o livro de prêmio.'
    ); p = 'patchouli:guide_book'; livro = 'buildinggadgets2:buildinggadgets2book' }
    @{ t = 'Copiar e colar'; depois = 'Gadget de construção'; d = @(
        'O &eDispositivo de Copiar e Colar&r copia uma construção e cola em outro lugar.'
        ''
        'Na &emesa de trabalho&r: &e4 lingotes de ferro&r, &e2 esmeraldas&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r.'
        ''
        'Para usar, no modo &eCopiar&r: botão direito em um canto da construção e &eShift + botão direito&r no canto oposto. Troque para o modo &eColar&r, veja a prévia e clique com o botão direito. Os itens saem do seu inventário.'
        ''
        'Objetivo: 1 gadget de copiar e colar.'
    ); item = 'buildinggadgets2:gadget_copy_paste' }
    @{ t = 'Gadget de destruição'; depois = 'Gadget de construção'; opcional = $true; d = @(
        'O &eDispositivo de Destruição&r apaga uma área de blocos de uma vez, sem devolver itens.'
        ''
        'Na &emesa de trabalho&r: &e4 lingotes de ferro&r, &e2 pérolas de Ender&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r.'
        ''
        'Abra as configurações (&eShift + Y&r) para ajustar a área, depois botão direito em um bloco. Dá para desfazer.'
        ''
        'Objetivo: 1 gadget de destruição.'
    ); item = 'buildinggadgets2:gadget_destruction' }
    @{ t = 'Alçapão de vidro'; depois = 'Porta nova'; d = @(
        'O &eAlçapão de Vidro de Carvalho&r deixa a luz passar mesmo fechado.'
        ''
        'Aperte &eR&r no item no JEI para ver como fazer na &emesa de trabalho&r.'
        ''
        'Objetivo: fazer 1 alçapão de vidro de carvalho.'
    ); item = 'mcwtrpdoors:oak_glass_trapdoor' }
    @{ t = 'Alçapão de celeiro'; depois = 'Alçapão de vidro'; marco = $true; sub = 'Macaw''s Trapdoors'; d = @(
        'Alçapões novos em todas as madeiras. Servem de tampa, janela ou enfeite.'
        ''
        'O &eAlçapão de Celeiro de Carvalho&r usa um &ealçapão de vidro&r na receita. Aperte &eR&r no item no JEI para ver como fazer.'
        ''
        'Objetivo: fazer 1 alçapão de celeiro de carvalho.'
    ); item = 'mcwtrpdoors:oak_barn_trapdoor' }
    @{ t = 'Escada compacta'; depois = 'Porta nova'; marco = $true; sub = 'Macaw''s Stairs'; d = @(
        'Escadas de construção que ocupam menos espaço, com &ecorrimão&r e &esacada&r combinando.'
        ''
        'Aperte &eR&r no item no JEI para ver como fazer na &emesa de trabalho&r.'
        ''
        'Objetivo: fazer 1 escada compacta de carvalho.'
    ); item = 'mcwstairs:oak_compact_stairs' }
    @{ t = 'Corrimão'; depois = 'Escada compacta'; d = @(
        'O &ecorrimão&r vai nas laterais da escada, e você pode usar uma &etesoura&r para mudar o estilo.'
        ''
        'Ele é feito a partir da &eSacada de Carvalho&r. Aperte &eR&r nos itens no JEI para ver as receitas na &emesa de trabalho&r.'
        ''
        'Objetivo: fazer 1 corrimão de carvalho.'
    ); item = 'mcwstairs:oak_railing' }
) }
