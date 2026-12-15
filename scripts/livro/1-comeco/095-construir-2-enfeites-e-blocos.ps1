@{ t = 'Construir 2: enfeites e blocos'; g = 'Começo'; icone = 'supplementaries:jar'; sub = 'Potes, cinzel, gravetos, alçapões e escadas'; m = @(
    @{ t = 'Pote'; marco = $true; sub = 'Supplementaries'; d = @(
        'O &epote&r guarda tigelas, garrafas, baldes, biscoitos e &abichos pequenos&r. Clique no bicho com o pote vazio.'
        'Receita: 7 vidros e 1 laje de madeira, na mesa de trabalho. A laje fica no meio da fileira de cima e os vidros em volta.'
        ''
        'Objetivo: 1 pote.'
    ); item = 'supplementaries:jar'; p = 'minecraft:string'; n = 4 }
    @{ t = 'Placa de direção'; depois = 'Pote'; sub = 'Supplementaries'; d = @(
        'A &eplaca de direção&r (Way Sign) sai de 1 placa comum na mesa de trabalho: uma placa de carvalho vira 2 placas de direção.'
        'Coloque em um poste ou em um bloco. Aperte &eU&r no item no JEI para ver o que dá para fazer com ela.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Corda'; depois = 'Pote'; d = @(
        'A &ecorda&r do Supplementaries sai de 3 linhas de linho (flax), uma em cima da outra, e rende 3 cordas.'
        'Ela serve para subir e descer em buracos fundos: dá para subir e descer pela corda.'
        ''
        'Objetivo: 16 cordas.'
    ); item = 'supplementaries:rope'; q = 16 }
    @{ t = 'Estilingue'; depois = 'Pote'; opcional = $true; sub = 'Supplementaries'; d = @(
        'O &eestilingue&r atira itens: 2 fios, 1 pele de coelho, 1 bola de gosma e 3 gravetos (aperte &eR&r para ver o desenho).'
        'Passe o mouse sobre o estilingue para ler as dicas dele.'
        ''
        'Objetivo: 1 estilingue.'
    ); item = 'supplementaries:slingshot' }
    @{ t = 'Aljava'; depois = 'Pote'; opcional = $true; sub = 'Supplementaries'; d = @(
        'A &ealjava&r guarda vários tipos de flecha. Ela não tem receita: ache em baús de masmorra e de mansão, ou com pilhagens (pillagers).'
        'A tecla da aljava é &eAlt + V&r.'
        ''
        'Objetivo: 1 aljava.'
    ); item = 'supplementaries:quiver' }
    @{ t = 'Globo e enfeites'; depois = 'Pote'; opcional = $true; sub = 'Supplementaries'; d = @(
        'O &eglobo&r é vendido pelo viajante errante. O Supplementaries tem dezenas de blocos: veja com &e@supplementaries&r no JEI.'
        ''
        'Objetivo: 1 globo.'
    ); item = 'supplementaries:globe' }
    @{ t = 'Tapete embaixo de tudo'; mod = @('underlay'); opcional = $true; sub = 'Underlay'; d = @(
        'O &eUnderlay&r deixa você pôr tapete, e outros blocos, embaixo de coisas como baús e camas.'
        'Experimente com o tapete na mão: aperte &eR&r e &eU&r no JEI para ver o que aceita.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Cinzel'; marco = $true; mod = @('rechiseled'); sub = 'Rechiseled'; d = @(
        'O &eRechiseled&r transforma blocos comuns em muitas variações de desenho. A ferramenta é o &ecinzel&r: 1 barra de ferro e 1 graveto, na mesa de trabalho.'
        'Segure o cinzel, clique com o botão direito e escolha o desenho na tela dele. Há uma opção de texturas conectadas que liga ou desliga.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:stone'; n = 16 }
    @{ t = 'Ladrilho de pedra'; depois = 'Cinzel'; d = @(
        'Com o cinzel, escolha o desenho de ladrilhos grandes de pedra e faça a laje.'
        'Aperte &eR&r na laje para ver como se obtém.'
        ''
        'Objetivo: 4 lajes de ladrilhos grandes de pedra.'
    ); item = 'rechiseled:stone_big_tiles_slab'; q = 4 }
    @{ t = 'Graveto'; marco = $true; sub = 'Twigs'; d = @(
        'O &eTwigs&r espalha gravetos e pedrinhas pelo chão e traz pedras e blocos novos.'
        'Pegue um graveto do chão. Os gravetos e pedrinhas aparecem espalhados pelo mundo.'
        ''
        'Objetivo: 1 graveto.'
    ); item = 'twigs:twig'; p = 'minecraft:bamboo'; n = 8 }
    @{ t = 'Pedrinha'; depois = 'Graveto'; d = @(
        'A &epedrinha&r também fica pelo chão. Pegue com o botão direito.'
        ''
        'Objetivo: 1 pedrinha.'
    ); item = 'twigs:pebble' }
    @{ t = 'Palha de bambu'; depois = 'Graveto'; d = @(
        'A &epalha de bambu&r sai de 4 folhas de bambu em quadrado e rende 2 palhas. Serve para telhado de cabana.'
        ''
        'Objetivo: 8 palhas de bambu.'
    ); item = 'twigs:bamboo_thatch'; q = 8 }
    @{ t = 'Lâmpada do Twigs'; depois = 'Graveto'; d = @(
        'Receita: 1 tocha no meio, 1 carvão embaixo dela e 7 barras de ferro em volta. Aperte &eR&r para ver.'
        ''
        'Objetivo: 1 lâmpada do Twigs.'
    ); item = 'twigs:lamp' }
    @{ t = 'Xisto'; depois = 'Graveto'; d = @(
        'O &existo&r é uma pedra nova que aparece no subsolo, em veios como um minério (até a altura 128, em certos biomas). Cave e procure.'
        ''
        'Objetivo: 8 xistos.'
    ); item = 'twigs:schist'; q = 8 }
    @{ t = 'Alçapão de vidro'; d = @(
        'O &eAlçapão de Vidro de Carvalho&r deixa a luz passar mesmo fechado.'
        ''
        'Aperte &eR&r no item no JEI para ver como fazer na &emesa de trabalho&r.'
        ''
        'Objetivo: fazer 1 alçapão de vidro de carvalho.'
    ); item = 'mcwtrpdoors:oak_glass_trapdoor' }
    @{ t = 'Alçapão de celeiro'; depois = 'Alçapão de vidro'; marco = $true; sub = 'Macaw''s Trapdoors'; d = @(
        'Alçapões novos em todas as madeiras. Servem de tampa, janela ou enfeite.'
        ''
        'O &eAlçapão de Celeiro de Carvalho&r usa um &ealçapão de vidro&r na receita. Aperte &eR&r no item no JEI para ver como fazer.'
        ''
        'Objetivo: fazer 1 alçapão de celeiro de carvalho.'
    ); item = 'mcwtrpdoors:oak_barn_trapdoor'; p = 'minecraft:glass'; n = 4 }
    @{ t = 'Escada compacta'; marco = $true; sub = 'Macaw''s Stairs'; d = @(
        'Escadas de construção que ocupam menos espaço, com &ecorrimão&r e &esacada&r combinando.'
        ''
        'Aperte &eR&r no item no JEI para ver como fazer na &emesa de trabalho&r.'
        ''
        'Objetivo: fazer 1 escada compacta de carvalho.'
    ); item = 'mcwstairs:oak_compact_stairs'; p = 'minecraft:stick'; n = 8 }
    @{ t = 'Corrimão'; depois = 'Escada compacta'; d = @(
        'O &ecorrimão&r vai nas laterais da escada, e você pode usar uma &etesoura&r para mudar o estilo.'
        ''
        'Ele é feito a partir da &eSacada de Carvalho&r. Aperte &eR&r nos itens no JEI para ver as receitas na &emesa de trabalho&r.'
        ''
        'Objetivo: fazer 1 corrimão de carvalho.'
    ); item = 'mcwstairs:oak_railing' }
) }
