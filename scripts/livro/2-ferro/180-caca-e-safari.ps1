@{ t = 'Caça e safári'; g = 'Era do Ferro'; era = 2; icone = 'minecraft:crossbow'; sub = 'Criaturas, domas e caçadas pelo mundo'; m = @(
    @{ t = 'Quadro de recompensas'; id = 'Bichos do mundo 1: domar e caçar > Quadro de recompensas'; marco = $true; item = 'wildernature:bounty_board'; depois = ''; sub = 'Comece por aqui'; d = @(
        'Mire em um bicho para ver o nome e o mod (&eJade&r). No JEI, aperte &eU&r para ver a origem de um item e &eR&r para ver a receita.'
        ''
        'O &eMural de Recompensas&r dá &econtratos&r de caça com prêmio. Clique com o botão direito para pegar um contrato e termine no mesmo mural.'
        ''
        'Objetivo: 1 Mural de Recompensas.'
    ); p = 'minecraft:bow'; n = 1 }
    @{ t = 'Carne de cervo'; id = 'Bichos do mundo 1: domar e caçar > Carne de cervo'; item = 'wildernature:venison'; depois = 'Quadro de recompensas'; d = @(
        'Os &eCervos&r do Wilder Nature soltam &eCarne de Cervo&r.'
        ''
        'Saia para caçar um cervo. Usar um arco ajuda bastante a atirar de longe.'
        ''
        'Objetivo: 1 Carne de Cervo.'
    ) }
    @{ t = 'Troféu de bicho'; id = 'Utilidades 2: trocas, vilas e música > Troféu de bicho'; item = 'trophymanager:trophy'; depois = 'Quadro de recompensas'; sub = 'Jonn''s Trophies'; d = @(
        'O &eJonn''s Trophies&r tem troféus de bichos e de itens. Aperte &eR&r no troféu no JEI para ver como fazer um troféu de item.'
        ''
        'Eles são blocos: coloque no chão e clique com o botão direito para abrir a tela com controle de rotação.'
        ''
        'Objetivo: pegar um troféu.'
    ) }
    @{ t = 'Bacamarte'; id = 'Bichos do mundo 1: domar e caçar > Bacamarte'; item = 'wildernature:blunderbuss'; depois = 'Carne de cervo'; d = @(
        'O &eBacamarte&r é a arma de fogo do Wilder Nature. Vários contratos do mural pedem para usar ele.'
        ''
        'Aperte &eU&r e &eR&r no item, no JEI, para ver de onde ele vem.'
        ''
        'Objetivo: 1 Bacamarte.'
    ) }
    @{ t = 'Capa de pele'; id = 'Bichos do mundo 1: domar e caçar > Capa de pele'; marco = $true; item = 'wildernature:fur_cloak'; depois = 'Bacamarte'; d = @(
        'A &eCapa de Pele&r é um item do Wilder Nature.'
        ''
        'Aperte &eR&r e &eU&r no item, no JEI, para ver de onde ela vem.'
        ''
        'Objetivo: 1 Capa de Pele.'
    ) }
    @{ t = 'Camarão-louva-a-deus'; id = 'Bichos do mundo 1: domar e caçar > Camarão-louva-a-deus'; conquista = 'alexsmobs:alexsmobs/tame_mantis_shrimp'; depois = 'Quadro de recompensas'; d = @(
        'O &eCamarão-Louva-a-Deus&r pode ser domado com &ePeixes Tropicais&r. Continue oferecendo o alimento em várias alimentações até completar a doma.'
        ''
        'Objetivo: domar um Camarão-Louva-a-Deus.'
    ) }
    @{ t = 'Armadura de crocodilo'; id = 'Bichos do mundo 1: domar e caçar > Armadura de crocodilo'; opcional = $true; conquista = 'alexsmobs:alexsmobs/crocodile_chestplate'; depois = 'Camarão-louva-a-deus'; d = @(
        'O &eCrocodilo&r solta &eEscamas de Crocodilo&r. Junte muitas escamas e faça o &ePeitoral de Crocodilo&r na &eBancada de Trabalho&r.'
        ''
        'Objetivo: fazer o Peitoral de Crocodilo.'
    ) }
    @{ t = 'Dinossauros'; id = 'Bichos do mundo 1: domar e caçar > Dinossauros'; marco = $true; conquista = 'ec_ad:spot_therimoss'; depois = 'Quadro de recompensas'; sub = 'Archie''s Dinosaurs'; d = @(
        'Os dinossauros do &eArchie''s Dinosaurs&r vivem em biomas certos: o &eTherimoss&r aparece na &eSelva&r e o &eCoralosaur&r no &eOceano quente&r, onde você pode ir de barco ou nadando.'
        ''
        'O &eGuia do Archie&r mostra cada espécie e vem como prêmio no capítulo &aAnimais e pets&r.'
        ''
        'Objetivo: achar um Therimoss.'
    ); p = 'ec_ad:guidebook'; n = 1 }
    @{ t = 'Lushsaur domado'; id = 'Bichos do mundo 1: domar e caçar > Lushsaur domado'; conquista = 'ec_ad:tame_lushsaur'; depois = 'Dinossauros'; d = @(
        'O &eLushsaur&r vive nas &eCavernas verdejantes&r. Para domar, ofereça comida até ele confiar em você.'
        ''
        'Consulte o &eGuia do Archie&r para ver o que ele come.'
        ''
        'Objetivo: domar um Lushsaur.'
    ) }
    @{ t = 'Troféu de caça'; id = 'Animais > Troféu de caça'; opcional = $true; item = 'wildernature:deer_trophy'; sacola = 'epica'; depois = 'Carne de cervo'; sub = 'Let''s Do Wilder Nature'; d = @(
        'O &eTroféu de Cervo&r é um bloco de enfeite que sai como prêmio de um contrato do &eMural de Recompensas&r.'
        ''
        'O contrato de nível 3 chamado Mestre Arqueiro pede para caçar 50 cervos com arco. É um desafio longo.'
        ''
        'Objetivo: ter 1 Troféu de Cervo.'
    ) }
    @{ t = 'Obsidiceratops'; id = 'Bichos do mundo 1: domar e caçar > Obsidiceratops'; marco = $true; opcional = $true; conquista = 'ec_ad:spot_obsidiceratops'; depois = 'Lushsaur domado'; d = @(
        'O &eObsidiceratops&r vive na &eFloresta carmesim&r do Nether.'
        ''
        '&cLeve armadura e poção de resistência ao fogo: o Nether é perigoso.&r'
        ''
        'Objetivo: achar um Obsidiceratops.'
    ) }
    @{ t = 'Sculkraptor'; id = 'Bichos do mundo 1: domar e caçar > Sculkraptor'; opcional = $true; conquista = 'ec_ad:kill_sculkraptor'; sacola = 'epica'; depois = 'Obsidiceratops'; d = @(
        'O &eSculkraptor&r vive nas &eProfundezas sombrias&r (Deep Dark) e precisa ser vencido em combate.'
        ''
        '&cLeve armadura e cuidado com o Warden.&r'
        ''
        'Objetivo: derrotar um Sculkraptor.'
    ) }
) }
