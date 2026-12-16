@{ t = 'Decorar 3: portas, pontes e gadgets'; g = 'Começo'; icone = 'mcwdoors:oak_cottage_door'; sub = 'Portas, pontes e ferramentas de construção'; m = @(
    @{ t = 'Gadget de construção'; marco = $true; depois = 'Casa e móveis > Decorando a casa'; sub = 'Building Gadgets'; d = @(
        'O &eDispositivo de Construção&r coloca vários blocos de uma vez. Ele precisa de &eenergia (FE)&r: o tooltip mostra &eEnergia: x/y&r.'
        ''
        'Na &emesa de trabalho&r: &e4 lingotes de ferro&r, &e2 diamantes&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Para usar: carregue com uma máquina de energia, &eShift + botão direito&r em um bloco para escolher o que construir, e botão direito para colocar. O jogo avisa &eGadget sem energia!&r se faltar. Segure &eShift + Y&r para abrir as configurações.'
        ''
        'Objetivo: 1 gadget de construção.'
    ); item = 'buildinggadgets2:gadget_building'; p = 'minecraft:redstone'; n = 8 }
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
) }
