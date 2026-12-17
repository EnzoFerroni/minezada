@{ t = 'Troféus de bichos'; g = 'Museu'; era = 5; icone = 'trophymanager:trophy'; sub = 'Uma estátua de cada bicho'; m = @(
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
) }
