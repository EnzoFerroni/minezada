@{ t = 'Caçador de chefes'; g = 'Aventura'; icone = 'minecraft:wither_skeleton_skull'; sub = 'Os monstros mais fortes do pack'; m = @(
    @{ t = 'Armado até os dentes'; marco = $true; sub = 'Antes da luta'; d = @(
        'Chefes batem forte. Antes de ir: &earmadura de diamante&r ou melhor, comida boa, poções e um &etotem&r se tiver.'
        ''
        'Os chefes do Aether, da Twilight e do Undergarden estão nos capítulos de &eDimensões&r.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Guardião ancião'; depois = 'Armado até os dentes'; forma = 'diamond'; d = @(
        'Mora no &emonumento do oceano&r, no fundo do mar. Ele deixa você com &efadiga de mineração&r (os braços ficam lentos): beba &eleite&r para tirar. Leve poção de respirar na água.'
        ''
        'Objetivo: matar um guardião ancião.'
    ); mata = 'minecraft:elder_guardian'; p = 'minecraft:soul_sand'; n = 4 }
    @{ t = 'Wither'; depois = 'Guardião ancião'; marco = $true; forma = 'diamond'; sub = 'Chefe do Nether'; d = @(
        'Monte um T de &eareia das almas&r (4 blocos) e ponha 3 &ecrânios de esqueleto wither&r em cima. Faça &elonge de casa&r: ele explode blocos. Aperte &eR&r no crânio para ver de onde vem.'
        ''
        'Objetivo: matar o Wither.'
    ); mata = 'minecraft:wither'; p = 'minecraft:diamond'; n = 8 }
    @{ t = 'Warden'; depois = 'Wither'; opcional = $true; forma = 'diamond'; d = @(
        'Mora nas &ecidades antigas&r, no fundo das cavernas. Ele é cego e acha você pelo barulho. Ande agachado (&eShift&r) e, se puder, fuja em vez de lutar.'
        ''
        'Objetivo: matar o Warden.'
    ); mata = 'minecraft:warden'; p = 'minecraft:diamond'; n = 8 }
    @{ t = 'Cavaleiro de ferro'; depois = 'Armado até os dentes'; marco = $true; forma = 'diamond'; sub = 'Mowzie''s Mobs'; d = @(
        'O &eForjonauta Férreo&r (Ferrous Wroughtnaut) guarda uma câmara de ferro em qualquer bioma do mundo normal. Ele ataca com um machado grande: &ecuidado com os golpes&r e lute com vida cheia.'
        ''
        'Objetivo: matar o Ferrous Wroughtnaut.'
    ); mata = 'mowziesmobs:ferrous_wroughtnaut' }
    @{ t = 'Frostmaw'; depois = 'Cavaleiro de ferro'; forma = 'diamond'; sub = 'Mowzie''s Mobs'; d = @(
        'O &eGeada&r (Frostmaw) é um chefe do Mowzie''s Mobs que aparece em um local próprio no mundo normal. Leve armadura boa e comida.'
        ''
        'Objetivo: matar o Frostmaw.'
    ); mata = 'mowziesmobs:frostmaw' }
    @{ t = 'Umvuthi'; depois = 'Frostmaw'; forma = 'diamond'; sub = 'Mowzie''s Mobs'; d = @(
        '&eUmvuthi, o Pássaro do Sol&r, é o líder dos &eumvuthana&r. Procure um &abosque dos umvuthana&r no mundo normal.'
        ''
        'Objetivo: matar o Umvuthi.'
    ); mata = 'mowziesmobs:umvuthi' }
    @{ t = 'Escultor'; depois = 'Umvuthi'; forma = 'diamond'; sub = 'Mowzie''s Mobs'; opcional = $true; d = @(
        '&eTongbi, o Escultor&r espera em um &emosteiro&r do Mowzie''s Mobs, no mundo normal. Ele não é uma luta: é um &eteste de percurso&r.'
        ''
        'Clique em &eComeçar Teste&r, chegue ao topo do percurso e clique com o botão direito no Escultor. Colocar ou quebrar blocos, teletransportar e voar não são permitidos, e cair do percurso mata.'
        ''
        'Objetivo: completar o desafio do Escultor.'
    ); conquista = 'mowziesmobs:sculptor_challenge' }
    @{ t = 'Labirinto de gelo'; depois = 'Armado até os dentes'; sub = 'Aquamirae'; d = @(
        'O &eAquamirae&r cobre o &aOceano Congelado Profundo&r com um &elabirinto de gelo&r, cheio de navios piratas e monstros. Vá de barco e com armadura boa.'
        ''
        'Objetivo: entrar no Labirinto de Gelo.'
    ); conquista = 'aquamirae:adventure/find_ice_maze' }
    @{ t = 'Capitã Cornélia'; depois = 'Labirinto de gelo'; marco = $true; forma = 'diamond'; sub = 'Aquamirae'; d = @(
        'O &eFantasma da Capitã Cornelia&r mora nos &enavios piratas&r do Aquamirae, no labirinto de gelo do &aOceano Congelado Profundo&r.'
        ''
        'Objetivo: matar a Capitã Cornélia.'
    ); mata = 'aquamirae:captain_cornelia' }
    @{ t = 'Maw'; depois = 'Capitã Cornélia'; forma = 'diamond'; sub = 'Aquamirae'; opcional = $true; d = @(
        'A &eMandíbula&r (Maw) é um monstro do Aquamirae. Leve armadura boa e prepare-se.'
        ''
        'Objetivo: matar o Maw.'
    ); mata = 'aquamirae:maw' }
    @{ t = 'Chefes das estruturas'; depois = 'Armado até os dentes'; sub = 'Dungeons and Taverns'; d = @(
        'Várias estruturas do &eDungeons and Taverns&r têm um &eminichefe&r. Vença cada um uma vez. O jogo conta sozinho.'
        ''
        'Objetivo: matar todos os minichefes.'
    ); conquista = 'nova_structures:adventure/kill_all_minibosses' }
) }
