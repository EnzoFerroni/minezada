@{ t = 'Bichos do mundo 1: domar e caçar'; g = 'Começo'; icone = 'crittersandcompanions:koi_fish'; sub = 'Bichos para achar, domar e caçar'; m = @(
    @{ t = 'Safári'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Além do capítulo &eAnimais&r, vários mods colocam bichos pelo mundo: bichos pequenos, caça, dinossauros e dragões.'
        ''
        'Mire em um bicho para ver o nome e o mod (&eJade&r). Para saber de onde vem um item dele, aperte &eU&r no item, no JEI.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'minecraft:bucket'; n = 1 }
    @{ t = 'Carpa no balde'; marco = $true; depois = 'Safári'; sub = 'Critters and Companions'; d = @(
        'O &eCritters and Companions&r traz bichos pequenos: carpas, lontras, joaninhas, caracóis e pandas-vermelhos.'
        ''
        'A &eCarpa Koi&r vive na água. Com um &eBalde&r de água na mão, clique com o botão direito nela.'
        ''
        'Objetivo: 1 Balde com Carpa Koi.'
    ); item = 'crittersandcompanions:koi_fish_bucket'; p = 'minecraft:bucket'; n = 1 }
    @{ t = 'Coelho-do-mar'; depois = 'Carpa no balde'; d = @(
        'A &eLebre-do-mar&r é um bichinho aquático. Com um &eBalde&r de água na mão, clique com o botão direito nela.'
        ''
        'Objetivo: 1 Balde com Lebre-do-mar.'
    ); item = 'crittersandcompanions:sea_bunny_bucket' }
    @{ t = 'Pérola'; depois = 'Coelho-do-mar'; d = @(
        'A &ePérola&r é um item do Critters and Companions. Ela serve para fazer colares de pérolas.'
        ''
        'Não achou? Aperte &eU&r na pérola, no JEI, para ver de onde ela vem.'
        ''
        'Objetivo: 1 Pérola.'
    ); item = 'crittersandcompanions:pearl' }
    @{ t = 'Guia de seda'; depois = 'Pérola'; d = @(
        'A &eGuia de Seda&r leva um bicho domesticado pela coleira, como uma guia comum.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Guia de Seda.'
    ); item = 'crittersandcompanions:silk_lead' }
    @{ t = 'Chapéu de bolota'; depois = 'Guia de seda'; opcional = $true; d = @(
        'O &eChapéu de Bolota&r só enfeita a cabeça. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Chapéu de Bolota.'
    ); item = 'crittersandcompanions:acorn_hat' }
    @{ t = 'Quadro de recompensas'; marco = $true; depois = 'Safári'; sub = 'Let''s Do Wilder Nature'; d = @(
        'O &eWilder Nature&r traz bisões, cervos, corujas, guaxinins, pinguins e mais.'
        ''
        'O &eMural de Recompensas&r dá &econtratos&r de caça com prêmio, como caçar javalis. Aperte &eR&r no item para ver a receita.'
        ''
        'Clique com o botão direito no mural para pegar um contrato. Termine no mesmo mural em que começou.'
        ''
        'Objetivo: 1 Mural de Recompensas.'
    ); item = 'wildernature:bounty_board'; p = 'minecraft:bow'; n = 1 }
    @{ t = 'Carne de cervo'; depois = 'Quadro de recompensas'; d = @(
        'Os &eCervos&r do Wilder Nature soltam &eCarne de Cervo&r.'
        ''
        'Cace um cervo. Um arco ajuda a atirar de longe.'
        ''
        'Objetivo: 1 Carne de Cervo.'
    ); item = 'wildernature:venison' }
    @{ t = 'Bacamarte'; depois = 'Carne de cervo'; d = @(
        'O &eBacamarte&r é a arma de fogo do Wilder Nature. Vários contratos do mural pedem para usar ele.'
        ''
        'Aperte &eU&r e &eR&r no item, no JEI, para ver de onde ele vem.'
        ''
        'Objetivo: 1 Bacamarte.'
    ); item = 'wildernature:blunderbuss' }
    @{ t = 'Capa de pele'; depois = 'Bacamarte'; d = @(
        'A &eCapa de Pele&r é um item do Wilder Nature.'
        ''
        'Aperte &eR&r e &eU&r no item, no JEI, para ver de onde ela vem.'
        ''
        'Objetivo: 1 Capa de Pele.'
    ); item = 'wildernature:fur_cloak' }
    @{ t = 'Trufa'; depois = 'Quadro de recompensas'; opcional = $true; d = @(
        'A &eTrufa&r tem relação com os &eJavalis&r: o contrato Caçador de Trufas pede para caçar 6 javalis.'
        ''
        'Aperte &eU&r na trufa, no JEI, para ver de onde ela vem.'
        ''
        'Objetivo: 1 Trufa.'
    ); item = 'wildernature:truffle' }
    @{ t = 'Dinossauros'; marco = $true; depois = 'Safári'; sub = 'Archie''s Dinosaurs'; d = @(
        'Os dinossauros do &eArchie''s Dinosaurs&r vivem em biomas certos. O &eTherimoss&r aparece na &eSelva&r.'
        ''
        'O &eGuia do Archie&r mostra cada espécie. Se ainda não tem, ele é prêmio no capítulo Animais.'
        ''
        'Objetivo: achar um Therimoss.'
    ); conquista = 'ec_ad:spot_therimoss'; p = 'ec_ad:guidebook'; n = 1 }
    @{ t = 'Lushsaur domado'; depois = 'Dinossauros'; d = @(
        'O &eLushsaur&r vive nas &eCavernas verdejantes&r. Para domar, ofereça comida até ele confiar em você. O Guia do Archie diz o que ele come.'
        ''
        'Objetivo: domar um Lushsaur.'
    ); conquista = 'ec_ad:tame_lushsaur' }
    @{ t = 'Coralossauro'; depois = 'Lushsaur domado'; d = @(
        'O &eCoralosaur&r vive no &eOceano quente&r. Vá de barco ou nade até achar um.'
        ''
        'Objetivo: achar um Coralosaur.'
    ); conquista = 'ec_ad:spot_coralosaur' }
    @{ t = 'Obsidiceratops'; depois = 'Coralossauro'; d = @(
        'O &eObsidiceratops&r vive na &eFloresta carmesim&r do Nether.'
        ''
        '&cLeve armadura e poção de resistência ao fogo: o Nether é perigoso.&r'
        ''
        'Objetivo: achar um Obsidiceratops.'
    ); conquista = 'ec_ad:spot_obsidiceratops' }
    @{ t = 'Sculkraptor'; depois = 'Obsidiceratops'; opcional = $true; sacola = 'epica'; d = @(
        'O &eSculkraptor&r vive nas &eProfundezas sombrias&r (Deep Dark). Vença um em combate.'
        ''
        '&cLeve armadura e cuidado com o Warden.&r'
        ''
        'Objetivo: derrotar um Sculkraptor.'
    ); conquista = 'ec_ad:kill_sculkraptor' }
    @{ t = 'Beija-flor'; marco = $true; depois = 'Safári'; sub = 'Alex''s Mobs'; d = @(
        'Dois &eBeija-Flores&r procriam quando você dá flores para os dois.'
        ''
        'Objetivo: criar um filhote de beija-flor.'
    ); conquista = 'alexsmobs:alexsmobs/breed_hummingbird'; p = 'minecraft:tropical_fish'; n = 8 }
    @{ t = 'Camarão-louva-a-deus'; depois = 'Beija-flor'; d = @(
        'O &eCamarão-Louva-a-Deus&r é domado com &ePeixes Tropicais&r, em várias alimentações.'
        ''
        'Objetivo: domar um Camarão-Louva-a-Deus.'
    ); conquista = 'alexsmobs:alexsmobs/tame_mantis_shrimp' }
    @{ t = 'Sapo do Nether'; depois = 'Camarão-louva-a-deus'; d = @(
        'O &eSapo Distorcido&r é domado com larvas. Segundo o mod, é a defesa perfeita contra insetos gigantes.'
        ''
        'Objetivo: domar um Sapo Distorcido.'
    ); conquista = 'alexsmobs:alexsmobs/tame_warped_toad' }
    @{ t = 'Armadura de crocodilo'; depois = 'Sapo do Nether'; opcional = $true; d = @(
        'O &eCrocodilo&r solta &eEscamas de Crocodilo&r. Com muitas escamas, faça o &ePeitoral de Crocodilo&r na &eBancada de Trabalho&r.'
        ''
        'Objetivo: fazer o Peitoral de Crocodilo.'
    ); conquista = 'alexsmobs:alexsmobs/crocodile_chestplate' }
    @{ t = 'Ovo estranho'; marco = $true; depois = 'Safári'; sub = 'Dragon Mounts'; d = @(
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
