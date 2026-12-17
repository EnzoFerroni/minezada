@{ t = 'Troféus e cartas'; g = 'Museu'; era = 5; icone = 'trophymanager:trophy'; sub = 'Uma estátua e uma carta de cada bicho'; m = @(
    @{ t = 'Como conseguir troféus'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'Todo bicho que &evocê&r mata pode soltar um &etroféu&r: uma estátua dele para enfeitar a base.'
        ''
        'A chance é de &e2 em 100&r nos bichos comuns e de &e20 em 100&r nos chefes. O &eDragão do Ender&r sempre solta. O encantamento &ePilhagem&r aumenta a chance.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Primeiro troféu'; item = 'trophymanager:trophy'; depois = 'Como conseguir troféus'; d = @(
        'Uma farm de bichos em que você dá o golpe final junta troféus bem mais rápido.'
        ''
        'Objetivo: ter 1 troféu de qualquer bicho.'
    ) }
    @{ t = 'Troféu de item'; opcional = $true; depois = 'Primeiro troféu'; d = @(
        'Também dá para fazer o troféu de um &eitem&r, para expor algo raro sem guardar em baú.'
        ''
        'Aperte &eU&r no troféu dentro do JEI para ver a receita. Leva pepitas de ferro, pó de redstone e o item que você quer mostrar.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Cartas de bicho'; marco = $true; conquista = 'easy_mob_farm:mob_catcher/first_capture_card'; depois = ''; sub = 'Easy Mob Farm'; d = @(
        'Todo bicho que &evocê&r mata tem &e10 em 100&r de chance de soltar o &eCartão de Captura&r dele. Na pescaria, a chance é de &e15 em 100&r.'
        ''
        'Poucos cartões vêm &ebrilhantes&r: 1 em 100. Esses valem guardar.'
        ''
        'Objetivo: conseguir seu primeiro cartão.'
    ) }
    @{ t = 'Fichário de cartas'; item = 'easy_mob_farm:card_binder'; depois = 'Cartas de bicho'; d = @(
        'O &eFichário de cartas&r guarda a coleção em um item só. Leva &ecouro&r, &elinha&r e um &elivro&r; aperte &eR&r nele no JEI para ver a receita.'
        ''
        'Também existem o fichário do &eNether&r, com pó de blaze, e o do &eEnd&r, com pérola do ender.'
        ''
        'Objetivo: fazer o Fichário de cartas.'
    ) }
) }
