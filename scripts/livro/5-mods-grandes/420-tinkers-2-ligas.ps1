@{ t = 'Tinkers 2: ligas'; id = 'Netherite e forja'; g = 'Outros mods grandes'; era = 4; icone = 'tconstruct:manyullyn_ingot'; sub = 'Fundição grande, ligas e equipamentos avançados'; m = @(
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
    @{ t = 'Arma de um golpe'; id = 'Tinkers 2: Nether e slime > Um tiro'; opcional = $true; conquista = 'tconstruct:tools/one_shot'; depois = 'Manyullyn'; d = @(
        'Para testar o poder das suas ferramentas na prática, o desafio aqui é montar uma arma muito forte.'
        ''
        'Ela precisa derrotar um monstro comum em um único ataque, sem depender de acerto crítico.'
        ''
        'Objetivo: fazer a &earma de um golpe&r.'
    ) }
) }
