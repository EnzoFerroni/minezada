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
    ); mata = 'minecraft:elder_guardian'; p = 'minecraft:sponge'; n = 4 }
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
        'O &eFerrous Wroughtnaut&r guarda uma câmara de ferro (&ecâmara forjada&r) em um bioma do mundo normal. Desvie do machado e bata nele logo depois que ele errar o golpe.'
        ''
        'Objetivo: matar o Ferrous Wroughtnaut.'
    ); mata = 'mowziesmobs:ferrous_wroughtnaut' }
    @{ t = 'Frostmaw'; depois = 'Cavaleiro de ferro'; forma = 'diamond'; sub = 'Mowzie''s Mobs'; d = @(
        'Um gigante de gelo que &edorme&r em um local de gelo (&eFrostmaw&r) no mundo normal.'
        ''
        'Objetivo: matar o Frostmaw.'
    ); mata = 'mowziesmobs:frostmaw' }
    @{ t = 'Umvuthi'; depois = 'Frostmaw'; forma = 'diamond'; sub = 'Mowzie''s Mobs'; d = @(
        'O líder dos &eumvuthana&r, o povo da máscara de sol. Procure um &abosque dos umvuthana&r no mundo normal.'
        ''
        'Objetivo: matar o Umvuthi.'
    ); mata = 'mowziesmobs:umvuthi' }
    @{ t = 'Escultor'; depois = 'Umvuthi'; forma = 'diamond'; sub = 'Mowzie''s Mobs'; opcional = $true; d = @(
        'O &eEscultor&r espera em um &emosteiro&r do Mowzie''s Mobs, em uma montanha.'
        ''
        'Objetivo: matar o Escultor.'
    ); mata = 'mowziesmobs:sculptor' }
    @{ t = 'Capitã Cornélia'; depois = 'Armado até os dentes'; marco = $true; forma = 'diamond'; sub = 'Aquamirae'; d = @(
        'O fantasma da capitã mora em &enavios piratas&r do mod Aquamirae, no &aoceano congelado profundo&r.'
        ''
        'Objetivo: matar a Capitã Cornélia.'
    ); mata = 'aquamirae:captain_cornelia' }
    @{ t = 'Maw'; depois = 'Capitã Cornélia'; forma = 'diamond'; sub = 'Aquamirae'; opcional = $true; d = @(
        'Um monstro do Aquamirae. Leve armadura boa e prepare-se: ele luta no mar gelado.'
        ''
        'Objetivo: matar o Maw.'
    ); mata = 'aquamirae:maw' }
    @{ t = 'Chefes das estruturas'; depois = 'Armado até os dentes'; sub = 'Dungeons and Taverns'; d = @(
        'Várias estruturas do Dungeons and Taverns têm um &eminichefe&r. Vença cada um uma vez. O jogo conta sozinho.'
        ''
        'Objetivo: matar todos os minichefes.'
    ); conquista = 'nova_structures:adventure/kill_all_minibosses' }
) }
