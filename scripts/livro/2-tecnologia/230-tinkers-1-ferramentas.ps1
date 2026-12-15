@{ t = 'Tinkers 1: ferramentas'; g = 'Tecnologia'; icone = 'tconstruct:pickaxe'; sub = 'Neo Tinkers'': ferramentas montadas por partes'; m = @(
    @{ t = 'O que é o Tinkers'; marco = $true; sub = 'Comece por aqui'; d = @(
        'No &eTinkers&r você monta ferramentas e armas por partes: cabeça, cabo e amarração. Cada parte pode ser de um material, e cada material dá um efeito.'
        ''
        'A ferramenta não quebra de vez: quando a durabilidade acaba, ela para de funcionar e você conserta.'
        ''
        'Objetivo: fazer o livro &eMateriais e Você&r. Aperte &eR&r nele para ver a receita.'
    ); conquista = 'tconstruct:tools/materials_and_you'; p = 'tconstruct:pattern'; n = 8 }
    @{ t = 'Montador de peças'; depois = 'O que é o Tinkers'; d = @(
        'O &eMontador de Peças&r transforma um &ePadrão&r e um material (madeira, pedra, osso) em uma peça de ferramenta.'
        ''
        'Objetivo: fazer o Montador de Peças.'
    ); conquista = 'tconstruct:tools/part_builder' }
    @{ t = 'Primeira peça'; depois = 'Montador de peças'; d = @(
        'Coloque um &ePadrão&r e o material no Montador de Peças e escolha a peça na lista do lado.'
        ''
        'Passe o mouse sobre o material para ver os números de cada um.'
        ''
        'Objetivo: fazer uma peça de ferramenta.'
    ); conquista = 'tconstruct:tools/make_part' }
    @{ t = 'Estação do Tinker'; depois = 'Primeira peça'; d = @(
        'A &eEstação do Tinker&r junta as peças em uma ferramenta pronta. Escolha a ferramenta na lista e coloque as peças nos espaços.'
        ''
        'Objetivo: fazer a Estação do Tinker.'
    ); conquista = 'tconstruct:tools/tinker_station' }
    @{ t = 'Primeira ferramenta'; marco = $true; depois = 'Estação do Tinker'; d = @(
        'Monte uma &ePicareta&r, uma &eespada&r ou outra ferramenta pequena na Estação do Tinker.'
        ''
        'Para consertar, coloque a ferramenta e o mesmo material da cabeça na Estação.'
        ''
        'Objetivo: fazer uma ferramenta do Tinkers.'
    ); conquista = 'tconstruct:tools/tinker_tool'; p = 'tconstruct:repair_kit' }
    @{ t = 'Modificador'; depois = 'Primeira ferramenta'; d = @(
        'Modificadores dão poderes a uma ferramenta: mais velocidade, mais dano, mais alcance. Cada ferramenta tem espaços de melhoria limitados.'
        ''
        'Coloque a ferramenta e o item do modificador na Estação. Segure &eShift&r sobre a ferramenta para ver os espaços livres.'
        ''
        'Objetivo: aplicar um modificador.'
    ); conquista = 'tconstruct:tools/modified' }
    @{ t = 'Todas as pequenas'; depois = 'Primeira ferramenta'; opcional = $true; d = @(
        'Faça uma de cada ferramenta pequena do Tinkers. Veja a lista na Estação do Tinker.'
        ''
        'Objetivo: fazer uma de cada ferramenta pequena.'
    ); conquista = 'tconstruct:tools/tool_smith' }
    @{ t = 'Fundição frágil'; marco = $true; depois = 'Primeira ferramenta'; sub = 'Metal derretido'; d = @(
        'Para usar metais nas peças, é preciso derretê-los. O livro &eFundições Frágeis&r ensina o primeiro passo.'
        ''
        'Os blocos carbonizados saem da &eArgamassa&r queimada na fornalha.'
        ''
        'Objetivo: fazer o livro Fundições Frágeis.'
    ); conquista = 'tconstruct:smeltery/puny_smelting'; p = 'tconstruct:grout'; n = 16 }
    @{ t = 'Derretedor'; depois = 'Fundição frágil'; d = @(
        'Monte o &eFundidor Carbonizado&r em cima de um &eAquecedor Carbonizado&r com combustível, uma &eTorneira Carbonizada&r do lado e uma &eMesa de Fundição Carbonizada&r embaixo da torneira.'
        ''
        'Coloque metal no fundidor e clique com o direito na torneira para despejar.'
        ''
        'Objetivo: montar o derretedor completo.'
    ); conquista = 'tconstruct:smeltery/melter' }
    @{ t = 'Molde de areia'; depois = 'Derretedor'; d = @(
        'Um molde de areia dá forma ao metal, mas some depois de um uso.'
        ''
        'Objetivo: fazer um molde de areia.'
    ); conquista = 'tconstruct:smeltery/sand_casting' }
    @{ t = 'Molde de ouro'; depois = 'Molde de areia'; d = @(
        'O molde de ouro nunca gasta. Faça uma peça sobre a mesa e despeje ouro derretido em cima.'
        ''
        'Objetivo: fazer um molde de ouro.'
    ); conquista = 'tconstruct:smeltery/gold_casting' }
    @{ t = 'Todos os moldes'; depois = 'Molde de ouro'; opcional = $true; d = @(
        'Junte um molde de ouro de cada tipo.'
        ''
        'Objetivo: ter um de cada molde de ouro.'
    ); conquista = 'tconstruct:smeltery/cast_collector' }
    @{ t = 'Fundição poderosa'; marco = $true; depois = 'Derretedor'; sub = 'A fundição grande'; d = @(
        'A &eFundição&r grande derrete vários metais ao mesmo tempo e mistura ligas. O livro &eFundições Poderosas&r mostra como montar.'
        ''
        'Objetivo: fazer o livro Fundições Poderosas.'
    ); conquista = 'tconstruct:smeltery/mighty_smelting' }
    @{ t = 'Controlador da Fundição'; depois = 'Fundição poderosa'; d = @(
        'O &eControlador da Fundição&r é feito despejando &ecobre derretido&r. Monte a estrutura com tijolos carbonizados, um &eDreno Carbonizado&r e um &eTanque de Combustível Carbonizado&r com lava.'
        ''
        'Veja o desenho no livro Fundições Poderosas.'
        ''
        'Objetivo: montar a fundição e abrir a tela dela.'
    ); conquista = 'tconstruct:smeltery/structure' }
    @{ t = 'Bigorna do Tinker'; depois = 'Controlador da Fundição'; d = @(
        'A &eBigorna do Tinker&r faz as ferramentas grandes, como o martelo e o cutelo. Ela pede uma liga feita na fundição.'
        ''
        'Objetivo: fazer a Bigorna do Tinker.'
    ); conquista = 'tconstruct:smeltery/tinkers_anvil' }
    @{ t = 'Ferramentas grandes'; depois = 'Bigorna do Tinker'; opcional = $true; d = @(
        'Forje uma de cada ferramenta grande na bigorna.'
        ''
        'Objetivo: fazer uma de cada ferramenta grande.'
    ); conquista = 'tconstruct:smeltery/tool_forge' }
    @{ t = 'Nível netherita'; marco = $true; depois = 'Controlador da Fundição'; d = @(
        'Algumas peças minam até blocos de nível netherita. Passe o mouse no material da cabeça para ver o nível.'
        ''
        'Objetivo: fazer uma ferramenta com nível de mineração netherita.'
    ); conquista = 'tconstruct:tools/netherite_tier' }
    @{ t = 'Equipamento de viajante'; depois = 'Primeira ferramenta'; opcional = $true; d = @(
        'O equipamento de viajante é uma armadura do Tinkers que aceita modificadores, igual às ferramentas.'
        ''
        'Objetivo: fazer o conjunto completo de viajante.'
    ); conquista = 'tconstruct:tools/travelers_gear' }
) }
