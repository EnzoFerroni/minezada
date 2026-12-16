@{ t = 'Blocos e enfeites'; g = 'Era da Madeira'; era = 1; icone = 'minecraft:bricks'; sub = 'Novos blocos, ferramentas e enfeites para construir e decorar a casa'; m = @(
    @{ t = 'Graveto'; id = 'Construir 2: enfeites e blocos > Graveto'; marco = $true; item = 'twigs:twig'; depois = ''; sub = 'Twigs'; d = @(
        'O &eTwigs&r traz pedras e blocos novos e deixa &egravetos&r e &epedrinhas&r espalhados pelo mundo.'
        'Pegue um &egraveto&r do chão. A &epedrinha&r também fica pelo chão e pode ser pega com o botão direito.'
        ''
        'Objetivo: 1 graveto.'
    ); p = 'minecraft:bamboo'; n = 8 }
    @{ t = 'Palha de bambu'; id = 'Construir 2: enfeites e blocos > Palha de bambu'; item = 'twigs:bamboo_thatch'; q = 8; depois = 'Graveto'; d = @(
        'A &epalha de bambu&r é um bloco que serve para fazer telhado de cabana.'
        'A receita usa 4 folhas de bambu colocadas em quadrado e rende 2 palhas de cada vez.'
        ''
        'Objetivo: 8 palhas de bambu.'
    ) }
    @{ t = 'Xisto'; id = 'Construir 2: enfeites e blocos > Xisto'; item = 'twigs:schist'; q = 8; depois = 'Graveto'; d = @(
        'O &existo&r é uma pedra nova que aparece no subsolo, em veios como um minério.'
        'Ele surge até a altura 128, em certos biomas, então cave e procure até juntar a quantidade pedida.'
        ''
        'Objetivo: 8 xistos.'
    ) }
    @{ t = 'Lâmpada do Twigs'; id = 'Construir 2: enfeites e blocos > Lâmpada do Twigs'; item = 'twigs:lamp'; depois = 'Graveto'; d = @(
        'Para fazer a &elâmpada do Twigs&r, coloque 1 tocha no meio, 1 carvão embaixo dela e 7 barras de ferro em volta.'
        'Para conferir o desenho da receita antes de montar o item, aperte &eR&r.'
        ''
        'Objetivo: 1 lâmpada do Twigs.'
    ) }
    @{ t = 'Tapete embaixo de tudo'; id = 'Construir 2: enfeites e blocos > Tapete embaixo de tudo'; opcional = $true; mod = @('underlay'); depois = ''; sub = 'Underlay'; d = @(
        'O &eUnderlay&r deixa você pôr tapete, e outros blocos, embaixo de coisas como baús e camas.'
        'Experimente com o tapete na mão e aperte &eR&r e &eU&r no JEI para ver o que aceita.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Cinzel'; id = 'Construir 2: enfeites e blocos > Cinzel'; marco = $true; mod = @('rechiseled'); depois = ''; sub = 'Rechiseled'; d = @(
        'O &eRechiseled&r transforma blocos comuns em várias opções de desenho usando o &ecinzel&r, feito na mesa de trabalho com 1 barra de ferro e 1 graveto.'
        'Segure o &ecinzel&r, clique com o botão direito para escolher o desenho na tela e ligue ou desligue as texturas conectadas.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:stone'; n = 16 }
    @{ t = 'Ladrilho de pedra'; id = 'Construir 2: enfeites e blocos > Ladrilho de pedra'; item = 'rechiseled:stone_big_tiles_slab'; q = 4; depois = 'Cinzel'; d = @(
        'Com o &ecinzel&r, escolha o desenho de ladrilhos grandes de pedra e faça a laje.'
        'Aperte &eR&r na laje para ver exatamente como ela se obtém.'
        ''
        'Objetivo: 4 lajes de ladrilhos grandes de pedra.'
    ) }
    @{ t = 'Luminária'; id = 'Decorar 1: móveis e interior > Luminária'; marco = $true; item = 'beautify:lamp_jar'; depois = ''; sub = 'Beautify'; d = @(
        'O &eBeautify&r tem enfeites para a casa, como luminárias, vasos, molduras e livros.'
        'Para fazer a &eLâmpada de Essência de Glowstone&r, junte &e1 pó de pedra-luminosa&r e &e1 frasco de vidro&r na &emesa de trabalho&r, sem forma.'
        ''
        'Objetivo: 1 luminária de pote.'
    ) }
    @{ t = 'Vaso pendurado'; id = 'Decorar 1: móveis e interior > Vaso pendurado'; item = 'beautify:hanging_pot'; depois = 'Luminária'; d = @(
        'O &eVaso Pendurado&r fica preso ao teto por uma corda para enfeitar o ambiente.'
        'Faça a &ecorda&r na &emesa de trabalho&r com &e3 linhas&r em coluna, depois ponha ela em cima de &e1 vaso de flor&r.'
        ''
        'Objetivo: 1 vaso pendurado.'
    ) }
    @{ t = 'Quadro'; id = 'Decorar 1: móveis e interior > Quadro'; item = 'beautify:oak_picture_frame'; depois = 'Luminária'; d = @(
        'A &eMoldura de Carvalho&r é o quadro de parede feito na &emesa de trabalho&r com &e2 lajes de carvalho&r, &e1 lã branca&r e &e1 graveto&r (aperte &eR&r no JEI).'
        'Para enfeitar estantes e mesas, a &ePilha de Livros&r junta &e3 livros&r na &emesa de trabalho&r, sem forma.'
        ''
        'Objetivo: 1 moldura de quadro.'
    ) }
    @{ t = 'Pote'; id = 'Construir 2: enfeites e blocos > Pote'; marco = $true; item = 'supplementaries:jar'; depois = ''; sub = 'Supplementaries'; d = @(
        'O &epote&r guarda tigelas, garrafas, baldes, biscoitos e bichos pequenos, clicando no bicho com o pote vazio.'
        'Na mesa de trabalho, coloque 1 laje de madeira no meio da fileira de cima e 7 vidros em volta.'
        ''
        'Objetivo: 1 pote.'
    ); p = 'minecraft:string'; n = 4 }
    @{ t = 'Corda'; id = 'Construir 2: enfeites e blocos > Corda'; item = 'supplementaries:rope'; q = 16; depois = 'Pote'; d = @(
        'A &ecorda&r do Supplementaries serve para subir e descer em buracos fundos, usando a própria corda.'
        'Ela sai de 3 linhas de linho (flax), uma em cima da outra, e rende 3 cordas por receita.'
        ''
        'Objetivo: 16 cordas.'
    ) }
    @{ t = 'Estilingue'; id = 'Construir 2: enfeites e blocos > Estilingue'; opcional = $true; item = 'supplementaries:slingshot'; depois = 'Pote'; sub = 'Supplementaries'; d = @(
        'O &eestilingue&r atira itens e usa 2 fios, 1 pele de coelho, 1 bola de gosma e 3 gravetos na receita.'
        'Aperte &eR&r para ver o desenho e passe o mouse sobre o &eestilingue&r para ler as dicas dele.'
        ''
        'Objetivo: 1 estilingue.'
    ) }
    @{ t = 'Aljava'; id = 'Construir 2: enfeites e blocos > Aljava'; opcional = $true; item = 'supplementaries:quiver'; depois = 'Pote'; sub = 'Supplementaries'; d = @(
        'A &ealjava&r guarda vários tipos de flecha e usa a tecla &eAlt + V&r.'
        'Ela não tem receita, então ache em baús de masmorra e de mansão, ou com pilhagens (pillagers).'
        ''
        'Objetivo: 1 aljava.'
    ) }
) }
