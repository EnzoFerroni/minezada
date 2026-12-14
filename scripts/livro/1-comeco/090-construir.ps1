@{ t = 'Construir'; g = 'Começo'; icone = 'mcwroofs:oak_roof'; sub = 'Casas bonitas com móveis de verdade'; m = @(
    @{ t = 'Varinha de construção'; marco = $true; sub = 'Construction Sticks'; d = @(
        'A &evarinha de construção&r coloca vários blocos de uma vez, no lado do prédio que você está olhando. Ela pega os blocos do seu inventário.'
        'Segure a varinha, mire em um bloco e clique com o botão direito. Se você segurar um bloco na outra mão, a varinha usa esse bloco.'
        ''
        'Receita da de madeira: 3 gravetos em diagonal na mesa de trabalho. Aperte &eR&r no item para ver.'
        'As teclas da varinha (desfazer, trocar direção, abrir opções) ficam em &eControles&r, na categoria &eConstruction Sticks&r.'
        ''
        'Objetivo: 1 varinha de madeira.'
    ); item = 'constructionstick:wooden_stick' }
    @{ t = 'Varinha de ferro'; depois = 'Varinha de construção'; sub = 'Mais blocos de uma vez'; d = @(
        'Cada material coloca mais blocos de uma vez e dura mais: madeira, cobre, ferro, diamante e netherita.'
        'A de ferro é igual à de madeira, mas com 1 barra de ferro no lugar de um graveto da ponta, em diagonal (aperte &eR&r para ver).'
        'A tecla &eAlternar restrição&r muda o travamento: horizontal, vertical, norte/sul, leste/oeste ou sem trava.'
        ''
        'Objetivo: 1 varinha de ferro.'
    ); item = 'constructionstick:iron_stick' }
    @{ t = 'Varinha de diamante'; depois = 'Varinha de ferro'; opcional = $true; d = @(
        'A de diamante é a mesma receita, com 1 diamante. Ela coloca ainda mais blocos de uma vez.'
        ''
        'Objetivo: 1 varinha de diamante.'
    ); item = 'constructionstick:diamond_stick' }
    @{ t = 'Melhorias da varinha'; depois = 'Varinha de ferro'; opcional = $true; sub = 'Mesa de ferraria'; d = @(
        'Melhoria é um molde que você junta à varinha na &emesa de ferraria&r. Coloque o molde, a varinha e o item pedido (aperte &eR&r no molde para ver).'
        'O molde de anjo (4 vidros, 2 barras de ouro e 1 pena) deixa colocar blocos no ar. Há também bateria, destruição, troca e inquebrável.'
        'Para alternar entre as melhorias, use a tecla &eAlternar melhoria&r em Controles.'
        ''
        'Objetivo: 1 molde de melhoria de anjo.'
    ); item = 'constructionstick:template_angel' }
    @{ t = 'Telhado de verdade'; marco = $true; depois = 'Varinha de construção'; sub = 'Macaw''s Roofs'; d = @(
        'O &eMacaw''s Roofs&r tem telhados com inclinação, cumeeira e beiral em todas as madeiras e pedras.'
        'Receita do telhado de carvalho: 2 troncos e 1 graveto na mesa de trabalho. No JEI, procure &e@mcwroofs&r para ver todos.'
        'Para mudar o formato de um telhado já colocado, use o martelo do mod: clique com o botão direito no topo do telhado.'
        ''
        'Objetivo: 8 telhados de carvalho.'
    ); item = 'mcwroofs:oak_roof'; q = 8 }
    @{ t = 'Janela'; depois = 'Varinha de construção'; sub = 'Macaw''s Windows'; d = @(
        'Janelas de verdade, venezianas e &ecortinas&r em muitas cores.'
        'A cortina vem de 2 lãs da mesma cor, uma sobre a outra. O varão da cortina se faz com 2 gravetos nas pontas e 1 tronco no meio, em uma fileira.'
        'Aperte &eR&r no item para ver a receita da janela. O martelo de janela muda o formato com clique direito.'
        ''
        'Objetivo: 4 janelas de carvalho.'
    ); item = 'mcwwindows:oak_window'; q = 4 }
    @{ t = 'Porta diferente'; depois = 'Varinha de construção'; sub = 'Macaw''s Doors'; d = @(
        'Portas de celeiro, de vidro, de garagem, de metal e muitas outras.'
        'Cuidado com duas: a porta de garagem rola pelo teto quando abre (coloque só uma no teto) e a porta de metal só abre com redstone.'
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 porta de celeiro.'
    ); item = 'mcwdoors:oak_barn_door' }
    @{ t = 'Cerca bonita'; depois = 'Varinha de construção'; opcional = $true; sub = 'Macaw''s Fences and Walls'; d = @(
        'Cercas de estaca e outros tipos, e muros no mesmo estilo. Algumas cercas dá para empilhar para ficarem mais altas.'
        'Procure &e@mcwfences&r no JEI para ver todas. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 8 cercas de estacas.'
    ); item = 'mcwfences:oak_picket_fence'; q = 8 }
    @{ t = 'Ponte'; depois = 'Varinha de construção'; opcional = $true; sub = 'Macaw''s Bridges'; d = @(
        'Pontes de corda, de tronco e outras. Em pontes com 2 blocos de largura ou mais, clique com um alicate para abrir uma entrada.'
        'Procure &e@mcwbridges&r no JEI para ver todas.'
        ''
        'Objetivo: 8 pontes de corda.'
    ); item = 'mcwbridges:rope_oak_bridge'; q = 8 }
    @{ t = 'Primeiros móveis'; marco = $true; depois = 'Varinha de construção'; sub = 'Macaw''s Furniture'; d = @(
        'O &eMacaw''s Furniture&r tem mesas, cadeiras, gavetas, guarda-roupas e armários de cozinha em todas as madeiras.'
        'Clique com o botão direito em uma cadeira para sentar. Gavetas e guarda-roupas guardam itens, como um baú.'
        'Aperte &eR&r no móvel para ver a receita. Procure &e@mcwfurnitures&r no JEI.'
        ''
        'Objetivo: 1 cadeira de carvalho.'
    ); item = 'mcwfurnitures:oak_chair' }
    @{ t = 'Casa aconchegante'; depois = 'Primeiros móveis'; sub = 'Handcrafted'; d = @(
        'O &eHandcrafted&r tem sofás, camas bonitas, balcões, prateleiras e almofadas no estilo do Minecraft.'
        'O sofá usa 3 tábuas, 2 lãs e 1 almofada na mesa de trabalho. O martelo (ferro e gravetos) muda a aparência de blocos: clique com ele no bloco.'
        'Aperte &eR&r no sofá para ver a receita.'
        ''
        'Objetivo: 1 sofá de carvalho.'
    ); item = 'handcrafted:oak_couch'; p = 'handcrafted:hammer' }
    @{ t = 'Troféu'; depois = 'Casa aconchegante'; opcional = $true; sub = 'Handcrafted'; d = @(
        'O troféu fica na parede e leva a cabeça de um bicho ou monstro. O de creeper usa 1 cabeça de creeper e 5 pedras.'
        'A cabeça de creeper só cai quando um creeper é morto pela explosão de um creeper carregado.'
        ''
        'Objetivo: 1 troféu de creeper.'
    ); item = 'handcrafted:creeper_trophy' }
    @{ t = 'Móveis que funcionam'; depois = 'Primeiros móveis'; marco = $true; sub = 'Furniture Refurbished'; d = @(
        'O &eFurniture Refurbished&r tem móveis que fazem coisas: geladeira, fogão, pia, TV, computador e caixa de correio.'
        'Primeiro faça a &ebancada&r do mod (pedra de corte, bloco de redstone, tábuas e barra de ferro: aperte &eR&r para ver). Os móveis saem dela.'
        'A geladeira leva 9 barras de ferro, 3 de cobre e 4 de redstone. Aparelhos que pedem energia mostram a mensagem &eRequer energia&r: o mod tem um gerador de eletricidade.'
        ''
        'Objetivo: 1 geladeira.'
    ); item = 'refurbished_furniture:light_fridge' }
    @{ t = 'Correio'; depois = 'Móveis que funcionam'; opcional = $true; sub = 'Furniture Refurbished'; d = @(
        'A caixa de correio leva 8 tábuas e sai da bancada do mod. Coloque, abra e dê um nome a ela.'
        'Para mandar itens, use a &ecaixa postal&r (Post Box) do mod: escolha a caixa de correio de destino pela lista (ou o nome de um jogador com @), coloque os itens e clique em enviar.'
        ''
        'Objetivo: 1 caixa de correio.'
    ); item = 'refurbished_furniture:oak_mail_box' }
    @{ t = 'Pote'; marco = $true; depois = 'Varinha de construção'; sub = 'Supplementaries'; d = @(
        'O &epote&r guarda tigelas, garrafas, baldes, biscoitos e &abichos pequenos&r. Clique no bicho com o pote vazio.'
        'Receita: 7 vidros e 1 laje de madeira, na mesa de trabalho. A laje fica no meio da fileira de cima e os vidros em volta.'
        ''
        'Objetivo: 1 pote.'
    ); item = 'supplementaries:jar' }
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
    @{ t = 'Decoração'; depois = 'Varinha de construção'; sub = 'Beautify'; d = @(
        'O &eBeautify&r tem molduras de quadro, vasos pendurados e muitas plantas decorativas.'
        'A moldura de carvalho usa 2 lajes de carvalho, 1 lã branca e 1 graveto (aperte &eR&r para ver).'
        ''
        'Objetivo: 1 moldura de quadro de carvalho.'
    ); item = 'beautify:oak_picture_frame' }
    @{ t = 'Vaso pendurado'; depois = 'Decoração'; opcional = $true; sub = 'Beautify'; d = @(
        'Faça com 1 corda do Beautify e 1 vaso de flor, um em cima do outro. Pendure no teto, em corda ou no chão, e coloque uma flor dentro.'
        ''
        'Objetivo: 1 vaso pendurado.'
    ); item = 'beautify:hanging_pot' }
    @{ t = 'Móveis do Create'; depois = 'Primeiros móveis'; opcional = $true; sub = 'Create: Interiors'; d = @(
        'Cadeiras e bancos no estilo do Create. Clique com o botão direito para sentar e aperte &eShift esquerdo&r para levantar.'
        'A cadeira de alga usa alga seca, 1 laje de madeira e 1 tábua (aperte &eR&r para ver).'
        ''
        'Objetivo: 1 cadeira de alga.'
    ); item = 'interiors:kelp_chair' }
    @{ t = 'Tapete embaixo de tudo'; mod = @('underlay'); depois = 'Varinha de construção'; opcional = $true; sub = 'Underlay'; d = @(
        'O &eUnderlay&r deixa você pôr tapete, e outros blocos, embaixo de coisas como baús e camas.'
        'Experimente com o tapete na mão: aperte &eR&r e &eU&r no JEI para ver o que aceita.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Cinzel'; marco = $true; depois = 'Varinha de construção'; mod = @('rechiseled'); sub = 'Rechiseled'; d = @(
        'O &eRechiseled&r transforma blocos comuns em muitas variações de desenho. A ferramenta é o &ecinzel&r: 1 barra de ferro e 1 graveto, na mesa de trabalho.'
        'Segure o cinzel, clique com o botão direito e escolha o desenho na tela dele. Há uma opção de texturas conectadas que liga ou desliga.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Ladrilho de pedra'; depois = 'Cinzel'; d = @(
        'Com o cinzel, escolha o desenho de ladrilhos grandes de pedra e faça a laje.'
        'Aperte &eR&r na laje para ver como se obtém.'
        ''
        'Objetivo: 4 lajes de ladrilhos grandes de pedra.'
    ); item = 'rechiseled:stone_big_tiles_slab'; q = 4 }
    @{ t = 'Graveto'; marco = $true; depois = 'Varinha de construção'; sub = 'Twigs'; d = @(
        'O &eTwigs&r espalha gravetos e pedrinhas pelo chão e traz pedras e blocos novos.'
        'Pegue um graveto do chão. Os gravetos e pedrinhas aparecem espalhados pelo mundo.'
        ''
        'Objetivo: 1 graveto.'
    ); item = 'twigs:twig' }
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
) }
