@{ t = 'Tinkers 2: Nether e slime'; g = 'Tecnologia'; icone = 'tconstruct:manyullyn_ingot'; sub = 'Neo Tinkers'': fundição do Nether e aparelhos'; m = @(
    @{ t = 'Fundição fantástica'; marco = $true; sub = 'Comece por aqui'; d = @(
        'A &eFundição do Nether&r usa tijolos chamuscados e dobra o metal de cada minério. O livro &eFundição Fantástica&r ensina a montar.'
        ''
        'Objetivo: fazer o livro Fundição Fantástica.'
    ); conquista = 'tconstruct:foundry/fantastic_foundry' }
    @{ t = '> Tinkers 1'; link = 'Tinkers 1: ferramentas > Controlador da Fundição'; depois = 'Fundição fantástica' }
    @{ t = 'Fundidor de liga'; depois = 'Fundição fantástica'; d = @(
        'O fundidor de liga mistura metais derretidos sem precisar da fundição grande. Ele usa um tanque de combustível e tanques com os metais.'
        ''
        'Objetivo: montar o fundidor de liga.'
    ); conquista = 'tconstruct:foundry/alloyer' }
    @{ t = 'Controlador de Fundição'; marco = $true; depois = 'Fundição fantástica'; d = @(
        'O &eControlador de Fundição&r do Nether é feito despejando metal em &eobsidiana&r. Monte a estrutura e abra a tela.'
        ''
        'Objetivo: montar a fundição do Nether.'
    ); conquista = 'tconstruct:foundry/structure' }
    @{ t = 'Sangue de Blaze'; depois = 'Controlador de Fundição'; d = @(
        'O &bsangue de blaze&r é um combustível mais quente que a lava.'
        ''
        'Objetivo: encher um tanque com sangue de blaze.'
    ); conquista = 'tconstruct:foundry/blaze' }
    @{ t = 'Armadura de placa'; depois = 'Controlador de Fundição'; d = @(
        'A &earmadura de placa&r é a armadura mais forte do Tinkers e aceita modificadores.'
        ''
        'Objetivo: fazer o conjunto completo de armadura de placa.'
    ); conquista = 'tconstruct:foundry/plate_armor' }
    @{ t = 'Manyullyn'; depois = 'Controlador de Fundição'; d = @(
        'O &eManyullyn&r é uma liga de &eCobalto&r, um dos melhores materiais de ferramenta. Aperte &eR&r no lingote para ver a mistura.'
        ''
        'Objetivo: ter 1 &eLingote de Manyullyn&r.'
    ); item = 'tconstruct:manyullyn_ingot' }
    @{ t = 'Um tiro'; depois = 'Manyullyn'; opcional = $true; d = @(
        'Monte uma arma que mate um monstro comum em um golpe só, sem crítico.'
        ''
        'Objetivo: fazer a arma de um golpe.'
    ); conquista = 'tconstruct:tools/one_shot' }
    @{ t = 'Aparelhos do Tinker'; marco = $true; sub = 'Explorar'; depois = 'Fundição fantástica'; d = @(
        'O livro &eAparelhos do Tinker&r mostra os itens de slime e as ilhas de slime do mundo.'
        ''
        'Objetivo: fazer o livro Aparelhos do Tinker.'
    ); conquista = 'tconstruct:world/tinkers_gadgetry' }
    @{ t = 'Ilha de slime da terra'; depois = 'Aparelhos do Tinker'; d = @(
        'Ilhas de slime verde boiam no oceano.'
        ''
        'Objetivo: achar uma ilha de slime da terra.'
    ); conquista = 'tconstruct:world/earth_island' }
    @{ t = 'Ilha de slime do céu'; depois = 'Aparelhos do Tinker'; d = @(
        'Ilhas de slime azul flutuam no céu do mundo normal.'
        ''
        'Objetivo: achar uma ilha de slime do céu.'
    ); conquista = 'tconstruct:world/sky_island' }
    @{ t = 'Ilha de sangue'; depois = 'Aparelhos do Tinker'; d = @(
        'No &cNether&r, ilhas de sangue ficam no oceano de lava.'
        ''
        'Objetivo: achar uma ilha de sangue.'
    ); conquista = 'tconstruct:world/blood_island' }
    @{ t = 'Ilha de slime do End'; depois = 'Aparelhos do Tinker'; opcional = $true; d = @(
        'Nas ilhas de fora do End há ilhas de slime roxo.'
        ''
        'Objetivo: achar uma ilha de slime do End.'
    ); conquista = 'tconstruct:world/ender_island' }
    @{ t = 'Mochila de porco'; depois = 'Aparelhos do Tinker'; opcional = $true; d = @(
        'Com a &eMochila de Porco&r na mão, clique com o direito em um porco para carregá-lo nas costas.'
        ''
        'Objetivo: pegar um porco com a mochila.'
    ); conquista = 'tconstruct:world/piggybackpack' }
    @{ t = 'Traje de slime'; depois = 'Ilha de slime do céu'; opcional = $true; d = @(
        'O traje de slime é feito com materiais das ilhas de slime.'
        ''
        'Objetivo: fazer o traje de slime completo.'
    ); conquista = 'tconstruct:world/slimesuit' }
) }
