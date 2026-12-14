@{ t = 'Bichos do mundo 1: domar e caçar'; g = 'Começo'; icone = 'crittersandcompanions:koi_fish'; sub = 'Bichos para achar, domar e caçar'; m = @(
    @{ t = 'Safári'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Além do capítulo &eAnimais&r, vários mods colocam bichos pelo mundo: insetos, peixes, dinossauros, monstros do mar e chefes.'
        ''
        'Mire em um bicho para ver o nome e o mod (&eJade&r). Para saber o que ele come ou deixa cair, aperte &eU&r no item no JEI.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Carpa no balde'; marco = $true; depois = 'Safári'; sub = 'Critters and Companions'; d = @(
        'O &eCritters and Companions&r traz bichos pequenos: carpas, lontras, joaninhas, caracóis e pandas-vermelhos.'
        ''
        'A &eCarpa Koi&r vive na água. Com um balde de água na mão, clique com o botão direito nela. Também dá para pescar uma.'
        ''
        'Objetivo: 1 Balde com Carpa Koi.'
    ); item = 'crittersandcompanions:koi_fish_bucket' }
    @{ t = 'Coelho-do-mar'; depois = 'Carpa no balde'; d = @(
        'A &eLebre-do-mar&r é uma lesma marinha pequena. Com um balde de água na mão, clique com o botão direito nela.'
        ''
        'Objetivo: 1 Balde com Lebre-do-mar.'
    ); item = 'crittersandcompanions:sea_bunny_bucket' }
    @{ t = 'Pérola'; depois = 'Coelho-do-mar'; d = @(
        'A &ePérola&r aparece em baús de naufrágios e de ruínas submarinas. Aperte &eU&r no item para ver para que ela serve, como colar de pérolas.'
        ''
        'Objetivo: 1 Pérola.'
    ); item = 'crittersandcompanions:pearl' }
    @{ t = 'Guia de seda'; depois = 'Pérola'; d = @(
        'A &eGuia de Seda&r leva bichos como a corda comum. Aperte &eR&r no item para ver a receita: ela leva seda e uma bola de slime.'
        ''
        '&7A seda vem de casulos de seda. Aperte &eU&r nela no JEI.'
        ''
        'Objetivo: 1 Guia de Seda.'
    ); item = 'crittersandcompanions:silk_lead' }
    @{ t = 'Chapéu de bolota'; depois = 'Guia de seda'; opcional = $true; d = @(
        'O &eChapéu de Bolota&r só enfeita a cabeça. Aperte &eR&r no item para ver a receita: leva bolotas.'
        ''
        'Objetivo: 1 Chapéu de Bolota.'
    ); item = 'crittersandcompanions:acorn_hat' }
    @{ t = 'Quadro de recompensas'; marco = $true; depois = 'Safári'; sub = 'Let''s Do Wilder Nature'; d = @(
        'O &eWilder Nature&r traz bisões, cervos, corujas, guaxinins, pinguins e mais.'
        ''
        'O &eMural de Recompensas&r dá &econtratos&r de caça com prêmio, como caçar javalis ou peixes. Aperte &eR&r no item para ver a receita: leva tábuas e gravetos.'
        ''
        'Clique com o botão direito no mural para pegar um contrato. Termine no mesmo mural em que começou.'
        ''
        'Objetivo: 1 Mural de Recompensas.'
    ); item = 'wildernature:bounty_board' }
    @{ t = 'Carne de cervo'; depois = 'Quadro de recompensas'; d = @(
        'Os cervos do Wilder Nature soltam &eCarne de Cervo&r. Cozinhe na fornalha, no defumador ou na fogueira antes de comer.'
        ''
        'Objetivo: 1 Carne de Cervo.'
    ); item = 'wildernature:venison' }
    @{ t = 'Bacamarte'; depois = 'Carne de cervo'; d = @(
        'O &eBacamarte&r é uma arma de caça. Ele não tem receita: sai como prêmio de alguns contratos do mural. Aperte &eU&r no item para ver mais.'
        ''
        'Objetivo: 1 Bacamarte.'
    ); item = 'wildernature:blunderbuss' }
    @{ t = 'Capa de pele'; depois = 'Bacamarte'; d = @(
        'A &eCapa de Pele&r é uma peça de roupa de caçador. Aperte &eR&r e &eU&r no item no JEI para ver de onde ela vem.'
        ''
        'Objetivo: 1 Capa de Pele.'
    ); item = 'wildernature:fur_cloak' }
    @{ t = 'Trufa'; depois = 'Quadro de recompensas'; opcional = $true; d = @(
        'A &eTrufa&r é prêmio do contrato dos javalis. Junte a trufa com uma comida pronta para deixar ela melhor (+20% de fome e saturação). Aperte &eU&r no item para ver.'
        ''
        'Objetivo: 1 Trufa.'
    ); item = 'wildernature:truffle' }
    @{ t = 'Dinossauros'; marco = $true; depois = 'Safári'; sub = 'Archie''s Dinosaurs'; d = @(
        'Os dinossauros do &eArchies Dinosaurs&r vivem em biomas certos. O &eTherimoss&r mora na selva: ache um.'
        ''
        'Dica: esses bichos comem certas comidas. O Therimoss gosta de frutas, melão e cogumelos.'
        ''
        'Objetivo: achar um Therimoss.'
    ); conquista = 'ec_ad:spot_therimoss' }
    @{ t = 'Lushsaur domado'; depois = 'Dinossauros'; d = @(
        'O &eLushsaur&r vive nas cavernas exuberantes. Ele come &ebagas brilhantes&r (glow berries): ofereça para ganhar a confiança dele.'
        ''
        'Objetivo: domar um Lushsaur.'
    ); conquista = 'ec_ad:tame_lushsaur' }
    @{ t = 'Coralossauro'; depois = 'Lushsaur domado'; d = @(
        'O &eCoralosaur&r vive no oceano morno. Ele come ensopado de coral (&eCoral Stew&r). Aperte &eR&r no item para ver como fazer.'
        ''
        'Objetivo: achar um Coralosaur.'
    ); conquista = 'ec_ad:spot_coralosaur' }
    @{ t = 'Obsidiceratops'; depois = 'Coralossauro'; d = @(
        'O &eObsidiceratops&r vive na floresta carmesim do Nether. Ele come blocos de magma.'
        ''
        '&cLeve armadura e poção de resistência ao fogo: o Nether é perigoso.&r'
        ''
        'Objetivo: achar um Obsidiceratops.'
    ); conquista = 'ec_ad:spot_obsidiceratops' }
    @{ t = 'Sculkraptor'; depois = 'Obsidiceratops'; opcional = $true; d = @(
        'O &eSculkraptor&r vive na escuridão profunda (Deep Dark). Vença um.'
        ''
        '&cLeve armadura e cuidado com o Warden.&r'
        ''
        'Objetivo: derrotar um Sculkraptor.'
    ); conquista = 'ec_ad:kill_sculkraptor' }
    @{ t = 'Beija-flor'; marco = $true; depois = 'Safári'; sub = 'Alex''s Mobs'; d = @(
        'Dois &eBeija-Flores&r procriam quando você dá flores para os dois. Aperte &eU&r no beija-flor no JEI para ver o que ele come.'
        ''
        'Objetivo: criar um filhote de beija-flor.'
    ); conquista = 'alexsmobs:alexsmobs/breed_hummingbird' }
    @{ t = 'Camarão-louva-a-deus'; depois = 'Beija-flor'; d = @(
        'A &eLagosta-Boxeadora&r (camarão-mantis) soca forte. Dê peixes tropicais a ela, várias vezes, para domar.'
        ''
        'Objetivo: domar uma Lagosta-Boxeadora.'
    ); conquista = 'alexsmobs:alexsmobs/tame_mantis_shrimp' }
    @{ t = 'Sapo do Nether'; depois = 'Camarão-louva-a-deus'; d = @(
        'O &eSapo Deformado&r é a defesa perfeita contra insetos grandes. A conquista pede para domar, com larvas.'
        ''
        'Objetivo: domar um Sapo Deformado.'
    ); conquista = 'alexsmobs:alexsmobs/tame_warped_toad' }
    @{ t = 'Armadura de crocodilo'; depois = 'Sapo do Nether'; opcional = $true; d = @(
        'O crocodilo solta &eEscamas de Crocodilo&r. Junte várias na mesa de trabalho para fazer o &ePeitoral de Crocodilo&r. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o Peitoral de Crocodilo.'
    ); conquista = 'alexsmobs:alexsmobs/crocodile_chestplate' }
    @{ t = 'Ovo estranho'; marco = $true; depois = 'Safári'; sub = 'Dragon Mounts'; d = @(
        'Os &eovos de dragão&r (Dragon Mounts) ficam escondidos em estruturas pelo mundo. Ache um e leve com você.'
        ''
        'Objetivo: achar um ovo de dragão.'
    ); conquista = 'dmr:find_egg' }
    @{ t = 'Cinco dragões'; depois = 'Ovo estranho'; opcional = $true; d = @(
        'Para chocar, coloque o ovo no chão e clique com o botão direito nele. O ovo muda de tipo conforme o lugar.'
        ''
        'Objetivo: chocar 5 ovos de dragão.'
    ); conquista = 'dmr:hatch_5_dragon_eggs' }
) }
