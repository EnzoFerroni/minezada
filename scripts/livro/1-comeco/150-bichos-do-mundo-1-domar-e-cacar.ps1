@{ t = 'Bichos do mundo 1: domar e caçar'; g = 'Começo'; icone = 'crittersandcompanions:koi_fish'; sub = 'Bichos para achar, domar e caçar'; m = @(
    @{ t = 'Sapo do Nether'; depois = 'Caça e safári > Camarão-louva-a-deus'; d = @(
        'O &eSapo Distorcido&r é domado com larvas. Segundo o mod, é a defesa perfeita contra insetos gigantes.'
        ''
        'Objetivo: domar um Sapo Distorcido.'
    ); conquista = 'alexsmobs:alexsmobs/tame_warped_toad' }
    @{ t = 'Ovo estranho'; marco = $true; depois = 'Caça e safári > Quadro de recompensas'; sub = 'Dragon Mounts'; d = @(
        'Os &eovos de dragão&r (Dragon Mounts) aparecem em várias estruturas pelo mundo.'
        ''
        'Ache um e leve com você.'
        ''
        'Objetivo: achar um ovo de dragão.'
    ); conquista = 'dmr:find_egg'; p = 'minecraft:cod'; n = 8 }
    @{ t = 'Cinco dragões'; depois = 'Ovo estranho'; opcional = $true; sacola = 'epica'; d = @(
        'Para chocar, coloque o ovo no chão, clique com o botão direito nele e espere.'
        ''
        'Objetivo: chocar 5 ovos de dragão.'
    ); conquista = 'dmr:hatch_5_dragon_eggs' }
) }
