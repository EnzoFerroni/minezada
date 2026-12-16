@{ t = 'Animais'; g = 'Começo'; icone = 'alexsmobs:banana'; sub = 'Bichos novos, pets e dragões'; m = @(
    @{ t = 'Troféu de caça'; depois = 'Animais e pets > Dicionário animal'; opcional = $true; sacola = 'epica'; sub = 'Let''s Do Wilder Nature'; d = @(
        'O &eTroféu de Cervo&r é um bloco de enfeite. Ele sai de prêmio de um contrato do &eMural de Recompensas&r.'
        ''
        'O contrato de nível 3 chamado Mestre Arqueiro pede para caçar 50 cervos com arco. É um desafio longo.'
        ''
        'Objetivo: ter 1 Troféu de Cervo.'
    ); item = 'wildernature:deer_trophy' }
    @{ t = 'Ovo de dragão'; depois = 'Animais e pets > Dicionário animal'; marco = $true; sub = 'Dragon Mounts'; d = @(
        'O Dragon Mounts Remaster tem dragões de tipos como fogo, gelo, água e Nether.'
        ''
        'Para chocar, coloque o &eOvo de Dragão&r no chão e clique com o botão direito nele. Aperte &eU&r no ovo, no JEI, para ver de onde ele vem.'
        ''
        'Objetivo: chocar um ovo de dragão.'
    ); conquista = 'dmr:hatch_1_dragon_egg'; p = 'minecraft:cod'; n = 8 }
    @{ t = 'Domar um dragão'; depois = 'Ovo de dragão'; marco = $true; sacola = 'epica'; sub = 'Dragon Mounts'; d = @(
        'Dragão se doma dando &ePeixe&r. Depois de domado, dá para montar e voar.'
        ''
        'O &eApito de Dragão&r serve para chamar o dragão de longe. As teclas (Chamar Dragão, Descer, Atacar com Dragão) estão em &eControles&r, na categoria Dragon Mounts Remaster.'
        ''
        'Objetivo: domar um dragão.'
    ); conquista = 'dmr:tame_dragon' }
) }
