@{ t = 'Netherite e forja'; g = 'Era do Nether'; era = 4; icone = 'tconstruct:manyullyn_ingot'; sub = 'Da netherite às ligas, forjas e equipamentos avançados'; m = @(
    @{ t = 'Netherite'; id = 'Colecionador > Netherite'; marco = $true; item = 'minecraft:netherite_ingot'; depois = ''; sub = 'O metal mais forte'; d = @(
        'No fundo do &cNether&r, cave na altura da &clava&r atrás de &erestos antigos&r e derreta na fornalha para obter &esucata de netherite&r.'
        ''
        'Na mesa de trabalho, junte 4 sucatas com 4 &elingotes de ouro&r. Aperte &eR&r no lingote para ver a receita.'
        ''
        'Objetivo: ter 1 &elingote de netherite&r.'
    ) }
    @{ t = 'Netherite melhor'; id = 'Utilidades 1: mineração e ajudas > Netherite melhor'; marco = $true; depois = 'Netherite'; sub = 'Advanced Netherite'; d = @(
        'O &eAdvanced Netherite&r traz lingotes de netherita melhorados, cada um com ferramentas e armaduras próprias.'
        ''
        'Os degraus seguem uma ordem: netherita, ferro, ouro, esmeralda e diamante. Aperte &eR&r no lingote para ver a receita e &eU&r para ver o uso.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 4 }
    @{ t = 'Lingote com ferro'; id = 'Utilidades 1: mineração e ajudas > Lingote de netherita com ferro'; item = 'advancednetherite:netherite_iron_ingot'; depois = 'Netherite melhor'; d = @(
        'O primeiro degrau é feito sem forma na bancada de trabalho: junte 1 &elingote de netherita&r e 4 &elingotes de ferro&r. Aperte &eR&r no lingote para conferir.'
        ''
        'Os próximos degraus (ouro, esmeralda e diamante) seguem a mesma lógica, usando o lingote anterior com 4 itens do novo material.'
        ''
        'Objetivo: fazer 1 &eLingote de Netherita-Ferro&r.'
    ); p = 'minecraft:diamond'; n = 4 }
    @{ t = 'Fundição fantástica'; id = 'Tinkers 2: Nether e slime > Fundição fantástica'; marco = $true; conquista = 'tconstruct:foundry/fantastic_foundry'; depois = ''; sub = 'Comece por aqui'; d = @(
        'A &eFundição do Nether&r usa &etijolos chamuscados&r e dobra o metal obtido de cada minério derretido.'
        ''
        'O livro &eFundição Fantástica&r explica como montar e usar essa estrutura no jogo.'
        ''
        'Objetivo: fazer o livro &eFundição Fantástica&r.'
    ) }
    @{ t = 'Aparelhos do Tinker'; id = 'Tinkers 2: Nether e slime > Aparelhos do Tinker'; marco = $true; conquista = 'tconstruct:world/tinkers_gadgetry'; depois = 'Fundição fantástica'; sub = 'Explorar'; d = @(
        'O livro &eAparelhos do Tinker&r mostra os itens feitos com slime disponíveis para criar.'
        ''
        'Ele também explica sobre as ilhas de slime que aparecem pelo mundo e servem de ponto de exploração.'
        ''
        'Objetivo: fazer o livro &eAparelhos do Tinker&r.'
    ) }
    @{ t = 'Ilhas de slime'; id = 'Tinkers 2: Nether e slime > Ilha de slime do céu'; conquista = 'tconstruct:world/sky_island'; depois = 'Aparelhos do Tinker'; d = @(
        'As ilhas de slime azul flutuam no céu do mundo normal, enquanto ilhas de slime verde boiam no oceano.'
        ''
        'No &cNether&r, ilhas de sangue ficam no oceano de &clava&r, e nas ilhas de fora do End há ilhas de slime roxo.'
        ''
        'Objetivo: achar uma &eilha de slime do céu&r.'
    ) }
    @{ t = 'Fundidor de liga'; id = 'Tinkers 2: Nether e slime > Fundidor de liga'; conquista = 'tconstruct:foundry/alloyer'; depois = 'Fundição fantástica'; d = @(
        'O &efundidor de liga&r permite misturar metais derretidos para criar ligas sem precisar montar a fundição grande.'
        ''
        'Para funcionar, ele usa um tanque de combustível ligado a tanques contendo os metais que serão combinados.'
        ''
        'Objetivo: montar o &efundidor de liga&r.'
    ) }
    @{ t = 'Controlador de Fundição'; id = 'Tinkers 2: Nether e slime > Controlador de Fundição'; marco = $true; conquista = 'tconstruct:foundry/structure'; depois = 'Fundição fantástica'; d = @(
        'Para criar o &eControlador de Fundição&r do Nether, despeje metal derretido sobre &eobsidiana&r.'
        ''
        'Com o controlador pronto, monte a estrutura da fundição e abra a tela dela para usar.'
        ''
        'Objetivo: montar a &efundição do Nether&r.'
    ) }
    @{ t = 'Sangue de blaze'; id = 'Tinkers 2: Nether e slime > Sangue de Blaze'; conquista = 'tconstruct:foundry/blaze'; depois = 'Controlador de Fundição'; d = @(
        'Para alimentar a fundição, você pode usar o &esangue de blaze&r como combustível no lugar da &clava&r.'
        ''
        'Ele é um combustível mais quente que a &clava&r e pode ser guardado em um tanque.'
        ''
        'Objetivo: encher um tanque com &esangue de blaze&r.'
    ) }
    @{ t = 'Manyullyn'; id = 'Tinkers 2: Nether e slime > Manyullyn'; item = 'tconstruct:manyullyn_ingot'; depois = 'Controlador de Fundição'; d = @(
        'O &eManyullyn&r é uma liga feita com &eCobalto&r e está entre os melhores materiais para fabricar ferramentas.'
        ''
        'Para descobrir quais metais misturar na fundição, aperte &eR&r sobre o lingote e confira a receita.'
        ''
        'Objetivo: ter 1 &eLingote de Manyullyn&r.'
    ) }
    @{ t = 'Traje de slime'; id = 'Tinkers 2: Nether e slime > Traje de slime'; opcional = $true; conquista = 'tconstruct:world/slimesuit'; depois = 'Ilhas de slime'; d = @(
        'Depois de explorar as ilhas de slime, você pode usar os materiais coletados lá para criar o &etraje de slime&r.'
        ''
        'Esse conjunto é feito com os recursos especiais dessas ilhas.'
        ''
        'Objetivo: fazer o &etraje de slime&r completo.'
    ) }
    @{ t = 'Armadura de placa'; id = 'Tinkers 2: Nether e slime > Armadura de placa'; conquista = 'tconstruct:foundry/plate_armor'; depois = 'Controlador de Fundição'; d = @(
        'A &earmadura de placa&r é a armadura mais forte do Tinkers e pode ser personalizada com modificadores.'
        ''
        'Prepare todas as peças para montar o conjunto inteiro.'
        ''
        'Objetivo: fazer o conjunto completo de &earmadura de placa&r.'
    ) }
    @{ t = 'Portal Gun'; id = 'Utilidades 2: trocas, vilas e música > Portal gun'; opcional = $true; item = 'aperture_innovations:portal_gun'; depois = 'Netherite'; sub = 'Aperture Innovations'; d = @(
        'A &ePortal Gun&r atira dois portais para você atravessar de um para o outro, e a dica mostra &eEnergy&r porque ela usa energia.'
        ''
        'A receita usa &eestrela do Nether&r, &elingote de netherita&r, &eolho do Ender&r, &efragmentos de ametista&r e &elingotes de ferro&r. Aperte &eR&r para ver.'
        ''
        'Objetivo: fazer a &ePortal Gun&r.'
    ) }
    @{ t = 'Botas de queda'; id = 'Utilidades 2: trocas, vilas e música > Botas de queda longa'; item = 'aperture_innovations:long_fall_boots'; depois = 'Portal Gun'; d = @(
        'As &eBotas de Queda Longa&r combinam com a Portal Gun, evitam dano de &cqueda&r e também usam energia.'
        ''
        'A receita leva &ebotas de netherita&r, 2 &eblocos de ferro&r, 2 &elingotes de ferro&r e 2 &elãs pretas&r. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer as &eBotas de Queda Longa&r.'
    ) }
    @{ t = 'Picareta melhorada'; id = 'Utilidades 1: mineração e ajudas > Picareta de netherita com diamante'; opcional = $true; item = 'advancednetherite:netherite_diamond_pickaxe'; sacola = 'epica'; depois = 'Lingote com ferro'; d = @(
        'Projeto para o fim do jogo, essa é uma das picaretas mais fortes disponíveis. Aperte &eR&r na picareta para ver.'
        ''
        'Faça na &eBancada de Ferraria&r usando o &emolde de netherita&r, a picareta do degrau anterior (esmeralda) e o &eLingote de Netherita-Diamante&r.'
        ''
        'Objetivo: fazer a &ePicareta de Netherita-Diamante&r.'
    ) }
    @{ t = 'Arma de um golpe'; id = 'Tinkers 2: Nether e slime > Um tiro'; opcional = $true; conquista = 'tconstruct:tools/one_shot'; depois = 'Manyullyn'; d = @(
        'Para testar o poder das suas ferramentas na prática, o desafio aqui é montar uma arma muito forte.'
        ''
        'Ela precisa derrotar um monstro comum em um único ataque, sem depender de acerto crítico.'
        ''
        'Objetivo: fazer a &earma de um golpe&r.'
    ) }
) }
